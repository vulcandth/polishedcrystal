"""Trade Corner uses an isolated, authenticated profile, never guest SETINFO."""

from __future__ import annotations

import logging
import secrets
import sqlite3
from dataclasses import dataclass
from struct import Struct

from .. import accounts
from ..constants import Command, Error, Lobby
from ..exchange import BROWSE, COLLECT, DEPOSIT, RECEIPT, SEARCH, Exchange, bind_save
from ..io import ResponseBuilder
from ..pokemon import RECORD_SIZE, TradeError, TradeProfile
from ..secure import MAX_SEALED, PREFIX, REPLY, Action, Keys
from .base import CommandContext
from .common import error_response

LOGIN = Struct(">8sH8s")
WELCOME = Struct(">H8s16s")


@dataclass(repr=False)
class Visit:
    keys: Keys
    counter: int
    account: accounts.Account
    tag: bytes
    user: TradeProfile
    sequence: int = 1
    receipt: bytes | None = None

    def run(self, service: Exchange, action: Action, body: bytes) -> bytes:
        if action == Action.RECEIPT and len(body) > RECEIPT.size:
            phase, ticket = RECEIPT.unpack_from(body)
            self.receipt = None
            self.user = self.user.snapshot(body[RECEIPT.size:])
            result = service.sync(self.account, self.tag, self.user, phase, ticket)
            if result[0] == 0:
                self.receipt = ticket
            return result
        args = self.account, self.tag, self.user
        if not self.user.slots:
            raise TradeError(Error.BAD_INFO)
        if action == Action.DEPOSIT and len(body) == DEPOSIT.size + RECORD_SIZE:
            slot, wanted, preference, target = DEPOSIT.unpack_from(body)
            result = service.prepare(
                *args, self.receipt, slot, wanted, preference, target, body[DEPOSIT.size:]
            )
            self.receipt = None
            return result
        if action == Action.SEARCH and len(body) == SEARCH.size:
            return service.search(*args, *SEARCH.unpack(body))
        if action == Action.BROWSE and len(body) == BROWSE.size:
            return service.browse(*args, *BROWSE.unpack(body))
        if action == Action.COLLECT and len(body) == COLLECT.size:
            return service.collect(*args, *COLLECT.unpack(body))
        raise TradeError(Error.BAD_INFO)


def handle_corner(ctx: CommandContext, data: bytearray) -> bytes:
    """One-byte capability probe. No account lookup or trainer upload."""
    user = ctx.current_user()
    if ctx.state.exchange is None or user.lobby != Lobby.MENU or user.battle_id:
        return error_response(Error.UNAUTHORIZED)
    ctx.session.visit = None
    ctx.session.challenge = secrets.token_bytes(16)
    builder = ResponseBuilder(Command.CORNER)
    builder.append_bytes(ctx.session.challenge)
    return builder.build()


def _login(service: Exchange, credential: accounts.Credential, action: Action,
           counter: int, body: bytes) -> tuple[Visit, bytes]:
    if action != (Action.PAIR if credential.pairing else Action.SIGNIN) or len(body) != LOGIN.size:
        raise PermissionError("expected sign in")
    tag, otid, name = LOGIN.unpack(body)
    user = TradeProfile.login(otid, name)
    with service.database.transaction() as db:
        tag = bind_save(db, credential.account, user, tag)
        account, secret = credential.activate(service.database, db, counter)
    keys = Keys.derive(secret) if credential.pairing else credential.keys
    return Visit(keys, counter, account, tag, user), WELCOME.pack(account.number, tag, secret)


def _process(ctx: CommandContext, service: Exchange, challenge: bytes, record: bytes) -> bytes:
    visit = ctx.session.visit
    if visit is None:
        credential = accounts.identify(service.database, record[:8], ctx.session.peer_ip)
        keys, sequence = credential.keys, 0
    else:
        keys, sequence = visit.keys, visit.sequence
    if sequence > 65535:
        raise PermissionError("visit ended")
    counter, action, body = keys.open(record, challenge, sequence)
    try:
        if visit is None:
            ctx.session.visit, result = _login(service, credential, action, counter, body)
        else:
            if visit.counter != counter:
                raise PermissionError("unexpected connection counter")
            visit.sequence += 1
            result = visit.run(service, action, body)
        payload = bytes([Error.OK]) + result
    except TradeError as exc:
        payload = bytes([exc.code])
        ctx.session.visit = ctx.session.challenge = None
    builder = ResponseBuilder(Command.SECURE)
    builder.append_bytes(keys.seal(challenge, counter, sequence, REPLY | action, payload))
    return builder.build()


def handle_secure(ctx: CommandContext, data: bytearray) -> bytes:
    ctx.require(data, 1 + PREFIX.size)
    length = data[PREFIX.size]
    ctx.require(data, 1 + PREFIX.size + length)
    service = ctx.state.exchange
    challenge = ctx.session.challenge
    user = ctx.current_user()
    try:
        if (service is None or challenge is None or length > MAX_SEALED
                or user.lobby != Lobby.MENU or user.battle_id):
            raise PermissionError("no open challenge")
        return _process(ctx, service, challenge, bytes(data[1:]))
    except PermissionError:
        # A generic outer error can only abort an exchange, never authorize a save.
        error = Error.UNAUTHORIZED
    except (sqlite3.Error, OSError, ValueError):
        ctx.log(logging.ERROR, "Trade Corner unavailable", command=Command.SECURE)
        error = Error.SERVICE_UNAVAILABLE
    ctx.session.visit = ctx.session.challenge = None
    return error_response(error)
