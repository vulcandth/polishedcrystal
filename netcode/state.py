"""Holds global-ish state so we can drop module-level globals."""

from __future__ import annotations

from dataclasses import dataclass, field
from threading import RLock
from typing import Callable, Dict, Iterable, Optional

from .constants import CODE_TIMEOUT, MAX_USERS, Error, Lobby
from .models import Battle, LinkType, Session, User
from .storage import BattleRepository, TradeRepository, UserRepository, WonderTradeQueue

UserFactory = Callable[[int], User]
BattleFactory = Callable[[int, int, int, LinkType], Battle]


class LobbyFull(Exception):
    """Every slot that fits in a single LISTUSERS response is taken."""


@dataclass
class ServerState:
    """Owns users, battles, sessions, and helper locks."""

    users: Dict[int, User] = field(default_factory=dict)
    battles: Dict[int, Battle] = field(default_factory=dict)
    sessions: Dict[int, Session] = field(default_factory=dict)
    _next_user_id: int = 1
    _next_battle_id: int = 1
    users_lock: RLock = field(default_factory=RLock, repr=False)
    battles_lock: RLock = field(default_factory=RLock, repr=False)
    user_factory: Optional[UserFactory] = None
    battle_factory: Optional[BattleFactory] = None
    user_repository: Optional[UserRepository] = None
    battle_repository: Optional[BattleRepository] = None
    trade_repository: Optional[TradeRepository] = None
    wonder_trade_queue: Optional[WonderTradeQueue] = None

    def add_user(self, *, factory: Optional[UserFactory] = None) -> User:
        creator = factory or self.user_factory or (lambda user_id: User(user_id))
        with self.users_lock:
            if len(self.users) >= MAX_USERS:
                raise LobbyFull
            # Zero means "closed". Don't assign the same ID to successive
            # connections, even if the previous occupant has already left.
            while self._next_user_id in self.users:
                self._next_user_id = self._next_user_id % 255 + 1
            user_id = self._next_user_id
            self._next_user_id = user_id % 255 + 1
            user = creator(user_id)
            self.users[user_id] = user
        self._persist_user(user)
        return user

    def register_user(self, user: User) -> None:
        with self.users_lock:
            if not 1 <= user.user_id <= 255:
                raise ValueError("user ID must be a nonzero byte")
            if user.user_id not in self.users and len(self.users) >= MAX_USERS:
                raise LobbyFull
            self.users[user.user_id] = user

    def remove_user(self, user_id: int) -> None:
        self.handle_disconnect(user_id)
        if self.user_repository is not None:
            self.user_repository.delete(user_id)

    def get_user(self, user_id: int) -> Optional[User]:
        return self.users.get(user_id)

    def iter_users(self, *, connected_only: bool = False) -> Iterable[User]:
        for user in self.users.values():
            if connected_only and not getattr(user, "connected", False):
                continue
            yield user

    def add_battle(
        self,
        host_id: int,
        client_id: int,
        *,
        link_type: LinkType = LinkType.BATTLE,
        factory: Optional[BattleFactory] = None,
    ) -> Battle:
        creator = factory or self.battle_factory or (lambda bid, h, c, link_type=LinkType.BATTLE: Battle(bid, h, c, link_type=link_type))
        with self.battles_lock:
            battle_id = self._next_battle_id
            self._next_battle_id += 1
            battle = creator(battle_id, host_id, client_id, link_type)
            self.battles[battle_id] = battle
        if self.battle_repository is not None:
            self.battle_repository.save(battle)
        return battle

    def pair_users(self, host: User, client: User, link_type: LinkType) -> Battle:
        """Reserve two available users under users_lock, before either accepts."""
        battle = self.add_battle(host.user_id, client.user_id, link_type=link_type)
        host.battle_id = client.battle_id = battle.battle_id
        return battle

    def can_read_profile(self, viewer: User, target: User) -> bool:
        """A code match reveals only a trainer card until both players agree."""
        if viewer.shares_roster(target):
            return True
        if not viewer.lobby.direct or not viewer.battle_id or viewer.battle_id != target.battle_id:
            return False
        battle = self.get_battle(viewer.battle_id)
        return battle is not None and battle.accepted and battle.other_user_id(viewer.user_id) == target.user_id

    def join_lobby(self, user: User, lobby: Lobby, code: bytes, now: float) -> None:
        """Called under users_lock. Rooms exist only through their members."""
        user.lobby = lobby
        user.pending_error = Error.OK
        user.lobby_code = None if lobby == Lobby.PUBLIC else code
        if not lobby.direct:
            return

        # At most 18 users. Keeping the queue on the users themselves makes
        # cancellation and disconnect atomic without a second index to clean.
        user.code_deadline = now + CODE_TIMEOUT
        for other in self.iter_users(connected_only=True):
            if other is user or other.lobby != lobby or other.lobby_code != code:
                continue
            with other.lock:
                if other.battle_id or not other.ready:
                    continue
                link_type = LinkType.BATTLE if lobby == Lobby.BATTLE else LinkType.TRADE
                self.pair_users(other, user, link_type)
            # Consume the search. A third player starts a new pair even if
            # this one is still at the confirmation prompt.
            user.lobby_code = other.lobby_code = None
            other.code_deadline = user.code_deadline
            break

    def expire_searches(self, now: float) -> None:
        """Retire paused searches and unanswered code matches under users_lock."""
        for user in self.users.values():
            if user.code_deadline is not None and user.code_deadline <= now:
                self.end_link(user, Error.TIMEOUT)
                user.pending_error = Error.TIMEOUT

    def get_battle(self, battle_id: int) -> Optional[Battle]:
        return self.battles.get(battle_id)

    def cleanup_battle(self, battle_id: int) -> None:
        with self.battles_lock:
            self.battles.pop(battle_id, None)
        if self.battle_repository is not None:
            self.battle_repository.delete(battle_id)

    def attach_session(self, session: Session) -> None:
        if session.user_id is None:
            raise ValueError("session must have a user id before registration")
        with self.users_lock:
            self.sessions[session.user_id] = session

    def get_session(self, user_id: int) -> Optional[Session]:
        return self.sessions.get(user_id)

    def detach_session(self, user_id: int) -> None:
        with self.users_lock:
            self.sessions.pop(user_id, None)

    def purge_stale_sessions(self) -> None:
        with self.users_lock:
            stale = [uid for uid, session in self.sessions.items() if session.sock is None or uid not in self.users]
            for user_id in stale:
                self.sessions.pop(user_id, None)

    def handle_disconnect(self, user_id: int) -> None:
        with self.users_lock:
            user = self.users.pop(user_id, None)
            if user is not None:
                with user.lock:
                    user.connected = False
                    self.end_link(user, Error.UNKNOWN_USER)
                    user.leave_lobby()
                    user.battle_id = -1
            self.detach_session(user_id)

    def end_link(self, user: User, error: Error = Error.OK) -> None:
        """Release a pairing without clearing a newer invite for either peer."""
        with self.users_lock:
            battle = self.get_battle(user.battle_id)
            if user.lobby.direct:
                user.leave_lobby()
            user.battle_id = 0
            if battle is None:
                return
            opponent = self.get_user(battle.other_user_id(user.user_id))
            if opponent is not None and opponent.battle_id == battle.battle_id:
                # A console can finish before its partner has collected the
                # last turn. Keep that one replay available until it catches up.
                if error == Error.OK and battle.get_offset(opponent.user_id) < battle.get_offset(user.user_id):
                    return
                opponent.battle_id = 0
                if opponent.lobby.direct:
                    opponent.leave_lobby()
                opponent.pending_error = error
            self.cleanup_battle(battle.battle_id)

    def persist_user(self, user: User) -> None:
        self._persist_user(user)

    def record_battle_event(self, battle_id: int, payload: bytes) -> None:
        if self.battle_repository is not None:
            self.battle_repository.log_event(battle_id, payload)

    def record_trade_event(self, battle_id: int, payload: bytes) -> None:
        if self.trade_repository is not None:
            self.trade_repository.log_trade(battle_id, payload)

    def enqueue_wonder_trade(self, blob: bytes) -> None:
        if self.wonder_trade_queue is not None:
            self.wonder_trade_queue.enqueue(blob)

    def _persist_user(self, user: User) -> None:
        if self.user_repository is not None:
            self.user_repository.save(user)
