"""Select a public roster, a private room or a one-to-one code match."""

from __future__ import annotations

from time import monotonic

from ..constants import CODE_LENGTH, Command, Error, Lobby
from ..io import ResponseBuilder
from .base import CommandContext
from .common import error_response
from .lists import append_trainer


def handle_menu(ctx: CommandContext, data: bytearray) -> bytes:
    # The one-byte request doubles as a capability check for older servers.
    # Never send a multi-byte JOIN until MENU has been acknowledged.
    with ctx.state.users_lock:
        user = ctx.current_user()
        battle = ctx.state.get_battle(user.battle_id)
        if battle and battle.accepted:
            return error_response(Error.BUSY)
        ctx.state.end_link(user, Error.REJECTED)
        user.leave_lobby()
        ctx.session.last_page = None
        ctx.session.challenge = ctx.session.visit = None
        user.pending_error = Error.OK
    return ResponseBuilder(Command.MENU).build()


def handle_join(ctx: CommandContext, data: bytearray) -> bytes:
    ctx.require(data, 2 + CODE_LENGTH)
    try:
        lobby = Lobby(data[1])
    except ValueError:
        return error_response(Error.BAD_INFO)
    digits = bytes(data[2 : 2 + CODE_LENGTH])
    if lobby == Lobby.MENU or any(digit > 9 for digit in digits):
        return error_response(Error.BAD_INFO)
    if lobby == Lobby.PUBLIC and any(digits):
        return error_response(Error.BAD_INFO)

    with ctx.state.users_lock:
        now = monotonic()
        ctx.state.expire_searches(now)
        user = ctx.current_user()
        if user.lobby != Lobby.MENU or user.battle_id:
            return error_response(Error.BUSY)
        if not user.ready:
            return error_response(Error.BAD_INFO)
        ctx.session.challenge = ctx.session.visit = None
        ctx.state.join_lobby(user, lobby, digits, now)
    return ResponseBuilder(Command.JOIN).build()


def handle_find_partner(ctx: CommandContext, data: bytearray) -> bytes:
    builder = ResponseBuilder(Command.FINDPARTNER)
    with ctx.state.users_lock:
        ctx.state.expire_searches(monotonic())
        user = ctx.current_user()
        if not user.lobby.direct:
            return error_response(user.take_error() or Error.UNAUTHORIZED)
        battle = ctx.state.get_battle(user.battle_id)
        if battle is None:
            builder.append_byte(0)
        else:
            peer = ctx.state.get_user(battle.other_user_id(user.user_id))
            if peer is None or peer.battle_id != user.battle_id:
                return error_response(Error.UNKNOWN_USER)
            with peer.lock:
                append_trainer(builder, peer)
    return builder.build()
