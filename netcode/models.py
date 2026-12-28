"""Trainer profiles and the shared state of a two-player link."""

from __future__ import annotations

import secrets
from dataclasses import dataclass, field
from enum import Enum
from threading import RLock
from typing import TYPE_CHECKING

from . import constants, serialization

if TYPE_CHECKING:
    import socket

    from .handlers.corner import Visit


class LinkType(Enum):
    """Different link session flavours supported by the protocol."""

    BATTLE = "battle"
    TRADE = "trade"


@dataclass(slots=True)
class User:
    """Server-side representation of a connected cartridge."""

    user_id: int
    name: bytearray = field(default_factory=lambda: bytearray(constants.NAME_LENGTH))
    mons: bytearray = field(
        default_factory=lambda: bytearray(constants.PARTYMON_STRUCT_LENGTH * constants.PARTY_LENGTH)
    )
    ot_names: bytearray = field(default_factory=lambda: bytearray(constants.NAME_LENGTH * constants.PARTY_LENGTH))
    nicknames: bytearray = field(default_factory=lambda: bytearray(constants.MON_NAME_LENGTH * constants.PARTY_LENGTH))
    mail: bytearray = field(default_factory=lambda: bytearray(constants.MAIL_STRUCT_LENGTH * constants.PARTY_LENGTH))
    lock: RLock = field(default_factory=RLock, repr=False)
    party_count: int = 0
    gender: int = 0
    otid: int = 0
    connected: bool = True
    battle_id: int = 0
    info_version: int = 0
    uploaded_chunks: int = 0
    pending_error: constants.Error = constants.Error.OK

    # Older clients join the public roster as soon as they upload. New
    # clients send MENU before uploading. Codes never enter profile data.
    lobby: constants.Lobby = constants.Lobby.PUBLIC
    lobby_code: bytes | None = field(default=None, repr=False)
    code_deadline: float | None = None

    # A byte ID can be reused. Give each roster membership an opaque local
    # identity so an old page cannot invite the next occupant of that ID.
    roster_token: object = field(default_factory=object, repr=False, compare=False)

    def leave_lobby(self) -> None:
        self.roster_token = object()
        self.lobby = constants.Lobby.MENU
        self.lobby_code = None
        self.code_deadline = None

    def shares_roster(self, other: User) -> bool:
        if self.lobby != other.lobby:
            return False
        if self.lobby == constants.Lobby.ROOM:
            return self.lobby_code is not None and self.lobby_code == other.lobby_code
        return self.lobby == constants.Lobby.PUBLIC

    @property
    def ready(self) -> bool:
        """Only advertise complete profiles, including both mail chunks."""
        return self.connected and self.uploaded_chunks == serialization.ALL_CHUNKS

    def serialize_full(self) -> bytes:
        """The persisted profile is the four packets in wire order."""
        return b"".join(self.serialize_chunk(i) for i in range(len(serialization.USER_CHUNKS)))

    def serialize_chunk(self, chunk_id: int) -> bytes:
        packet = serialization.user_chunk(chunk_id)
        if chunk_id == 0:
            return packet.pack(
                self.otid, self.party_count, self.gender, self.name, self.mons[:serialization.MON_SPLIT]
            )
        if chunk_id == 1:
            return packet.pack(self.mons[serialization.MON_SPLIT:], self.ot_names, self.nicknames)
        if chunk_id == 2:
            return packet.pack(self.mail[:serialization.MAIL_SPLIT])
        return packet.pack(self.mail[serialization.MAIL_SPLIT:])

    def apply_chunk(self, chunk_id: int, payload: bytes | bytearray | memoryview) -> None:
        """Validate before changing a profile or advancing its version."""
        packet = serialization.user_chunk(chunk_id)
        if len(payload) != packet.size:
            raise ValueError(f"chunk {chunk_id} requires {packet.size} bytes (got {len(payload)})")

        if chunk_id == 0:
            otid, count, gender, name, mons = packet.unpack(payload)
            if not 1 <= count <= constants.PARTY_LENGTH:
                raise ValueError("party count outside legal bounds")
            if gender >= constants.NUM_PLAYER_GENDERS:
                raise ValueError("unknown player gender")
            self.uploaded_chunks = 0
            if self.otid != otid or self.name != name:
                self.roster_token = object()
            self.otid, self.party_count, self.gender = otid, count, gender
            self.name[:] = name
            self.mons[:serialization.MON_SPLIT] = mons
        elif chunk_id == 1:
            self.mons[serialization.MON_SPLIT:], self.ot_names[:], self.nicknames[:] = packet.unpack(payload)
        elif chunk_id == 2:
            self.mail[:serialization.MAIL_SPLIT] = payload
        else:
            self.mail[serialization.MAIL_SPLIT:] = payload

        self.uploaded_chunks |= 1 << chunk_id
        self.info_version += 1

    def take_error(self) -> constants.Error:
        """A cancellation or dropped peer is reported once, at the next poll."""
        error, self.pending_error = self.pending_error, constants.Error.OK
        return error


@dataclass(slots=True)
class Battle:
    """In-memory battle/trade session."""

    battle_id: int
    host_id: int
    client_id: int
    link_type: LinkType = LinkType.BATTLE
    host_accepted: bool = False
    client_accepted: bool = False
    host_action: int = 0xFF
    client_action: int = 0xFF
    host_offset: int = 0
    client_offset: int = 0
    rng: bytearray = field(default_factory=lambda: bytearray(constants.RNG_LENGTH))
    log: bytearray = field(default_factory=bytearray)
    lock: RLock = field(default_factory=RLock, repr=False)

    @property
    def accepted(self) -> bool:
        return self.host_accepted and self.client_accepted

    def accept(self, user_id: int) -> None:
        if self.is_host(user_id):
            self.host_accepted = True
        else:
            self.client_accepted = True

    def other_user_id(self, user_id: int) -> int:
        self._ensure_participant(user_id)
        return self.client_id if user_id == self.host_id else self.host_id

    def is_host(self, user_id: int) -> bool:
        self._ensure_participant(user_id)
        return user_id == self.host_id

    def get_action(self, user_id: int) -> int:
        return self.host_action if self.is_host(user_id) else self.client_action

    def set_action(self, user_id: int, action: int) -> bool:
        """Record the player's intent; returns False if we're still replaying."""

        if not 0 <= action <= 0xFF:
            raise ValueError("actions must be single bytes")
        opp_id = self.other_user_id(user_id)
        if self.get_offset(user_id) < self.get_offset(opp_id):
            return False
        if not self.is_trade and self.get_offset(user_id) == 0:
            action &= 0x0F
        if self.is_host(user_id):
            self.host_action = action
        else:
            self.client_action = action
        return True

    def get_offset(self, user_id: int) -> int:
        self._ensure_participant(user_id)
        return self.host_offset if self.is_host(user_id) else self.client_offset

    def set_offset(self, user_id: int, offset: int) -> None:
        if not 0 <= offset <= 0xFFFF:
            raise ValueError("offset must fit in 16 bits")
        if self.is_host(user_id):
            self.host_offset = offset
        else:
            self.client_offset = offset

    def add_offset(self, user_id: int, delta: int) -> None:
        self.set_offset(user_id, self.get_offset(user_id) + delta)

    def in_sync(self) -> bool:
        """Compare only actions submitted for the same battle turn."""
        if self.is_trade or self.host_offset != self.client_offset:
            return True
        if 0xFF in (self.host_action, self.client_action):
            return True

        # A refill is a synchronization point. Equal counts alone are
        # insufficient if one console has moved on to its next action.
        def rng_state(action: int) -> tuple[int, bool]:
            return action >> 4, (action & 0x0F) == constants.BATTLEACTION_NEWRANDOM

        return rng_state(self.host_action) == rng_state(self.client_action)

    def pending_input(self, user_id: int) -> bytes:
        """Deliver one turn to a participant or FF while the peer is deciding.

        The second submitter advances first and leaves a reply in the log
        for the other console. A retry must read that reply before advancing.
        """
        peer_id = self.other_user_id(user_id)
        offset = self.get_offset(user_id)
        peer_offset = self.get_offset(peer_id)
        action, peer = self.get_action(user_id), self.get_action(peer_id)
        consumed = 0 if self.is_trade else action >> 4

        if offset < peer_offset:
            reply = self.log[offset + consumed]
        elif offset > peer_offset or 0xFF in (action, peer):
            return b"\xff"
        elif self.is_trade:
            # Each console receives the opposite player's entire byte.
            self.log.append(action)
            reply = peer
        else:
            # Both consoles see the same packed actions and fresh RNG stream.
            reply = (self.host_action & 0x0F) << 4 | (self.client_action & 0x0F)
            self.log.extend(self.rng[:consumed])
            self.log.append(reply)
            self.rng[:] = secrets.token_bytes(constants.RNG_LENGTH)

        self.add_offset(user_id, consumed + 1)
        self._reset_action(user_id)
        return bytes([reply]) if self.is_trade else bytes([reply]) + self.rng

    def _reset_action(self, user_id: int) -> None:
        if self.is_host(user_id):
            self.host_action = 0xFF
        else:
            self.client_action = 0xFF

    def _ensure_participant(self, user_id: int) -> None:
        if user_id not in (self.host_id, self.client_id):
            raise ValueError(f"user {user_id} is not part of battle {self.battle_id}")

    @property
    def is_trade(self) -> bool:
        return self.link_type is LinkType.TRADE


@dataclass(slots=True)
class Session:
    """Wraps the transport socket plus bookkeeping for a single client."""

    sock: socket.socket | None
    user_id: int | None = None
    recv_buffer: bytearray = field(default_factory=bytearray)
    send_buffer: bytearray = field(default_factory=bytearray)
    peer_ip: str = ""
    challenge: bytes | None = field(default=None, repr=False)
    visit: Visit | None = field(default=None, repr=False)
    # Only the IDs and tokens of the last screen, never other players' parties.
    last_page: dict[int, object] | None = field(default=None, repr=False)
