"""Invitation, cancellation and turn handling shared by battles and trades."""

from __future__ import annotations

import logging
from time import monotonic

from ..constants import Command, Error, Reply, Signal
from ..io import ResponseBuilder
from ..models import Battle, LinkType, User
from .base import CommandContext
from .common import UserLookupError, error_response, lock_users, matchmaking_status

_INVITE_COMMAND = {LinkType.BATTLE: Command.BATTLEUSER, LinkType.TRADE: Command.TRADEUSER}
_PENDING_SIGNAL = {LinkType.BATTLE: Signal.ASKBATTLE, LinkType.TRADE: Signal.ASKTRADE}


def _pair_response(command: Command, battle: Battle | None) -> bytes:
    builder = ResponseBuilder(command)
    if battle is not None and battle.accepted:
        builder.append_byte(battle.host_id)
        builder.append_byte(battle.client_id)
    else:
        builder.append_byte(0)
    return builder.build()


def _current_link(ctx: CommandContext, user: User) -> Battle | None:
    battle = ctx.state.get_battle(user.battle_id)
    if battle is None or user.user_id not in (battle.host_id, battle.client_id):
        user.battle_id = 0
        return None
    return battle


def matchmaking_request(ctx: CommandContext, data: bytearray, *, link_type: LinkType) -> bytes:
    ctx.require(data, 2)
    command = _INVITE_COMMAND[link_type]
    uid, target_id = ctx.current_user().user_id, data[1]
    try:
        with ctx.state.users_lock, lock_users(ctx.state, uid, target_id) as (requester, target):
            if not requester.ready or not target.ready:
                return error_response(Error.UNKNOWN_USER)
            page = ctx.session.last_page
            if page is not None and page.get(target_id) is not target.roster_token:
                return error_response(Error.UNKNOWN_USER)
            status = matchmaking_status(ctx.state, requester, target)
            if status != Error.OK:
                ctx.log(logging.INFO, "invite rejected", command=command, target=target_id, error=status.name)
                return error_response(status)

            battle = _current_link(ctx, requester)
            if battle is None:
                battle = ctx.state.pair_users(requester, target, link_type)
            elif battle.link_type != link_type:
                return error_response(Error.BUSY)

            # Sending the same invitation in the opposite direction also
            # accepts it, for compatibility with clients predating SETREPLY.
            requester.pending_error = Error.OK
            battle.accept(uid)
            ctx.log(logging.INFO, "invite updated", command=command, target=target_id, accepted=battle.accepted)
            return _pair_response(command, battle)
    except UserLookupError:
        return error_response(Error.UNKNOWN_USER)


def handle_set_reply(ctx: CommandContext, data: bytearray) -> bytes:
    ctx.require(data, 2)
    with ctx.state.users_lock:
        ctx.state.expire_searches(monotonic())
        user = ctx.current_user()
        error = user.take_error()
        if error != Error.OK:
            return error_response(error)
        battle = _current_link(ctx, user)
        if battle is None:
            return error_response(Error.UNAUTHORIZED)
        try:
            reply = Reply(data[1])
        except ValueError:
            return error_response(Error.UNAUTHORIZED)

        if reply == Reply.REJECT:
            ctx.state.end_link(user, Error.REJECTED)
            return _pair_response(Command.SETREPLY, None)
        if reply == Reply.ACCEPT:
            battle.accept(user.user_id)
            if battle.accepted and user.code_deadline is not None:
                user.code_deadline = None
                peer = ctx.state.get_user(battle.other_user_id(user.user_id))
                if peer is not None and peer.battle_id == battle.battle_id:
                    peer.code_deadline = None
        return _pair_response(Command.SETREPLY, battle)


def maybe_pending_signal(ctx: CommandContext, command: Command, data: bytearray) -> bytes | None:
    # Consume the entire request even when a signal replaces its response.
    if command in _INVITE_COMMAND.values():
        ctx.require(data, 2)
    elif command == Command.LISTPAGE:
        ctx.require(data, 3)
    elif command not in (Command.LISTUSERS, Command.LISTFIRST):
        return None

    with ctx.state.users_lock:
        user = ctx.current_user()
        if user.lobby.direct:
            return None  # Code matches have their own symmetric trainer card.
        battle = _current_link(ctx, user)
        if battle is None or user.user_id != battle.client_id or battle.client_accepted:
            return None
        if command == _INVITE_COMMAND[battle.link_type] and data[1] == battle.host_id:
            return None  # Let matchmaking_request handle a mirrored invite.

        user.pending_error = Error.OK
        builder = ResponseBuilder(_PENDING_SIGNAL[battle.link_type])
        builder.append_byte(battle.host_id)
        return builder.build()


def exchange_turn(ctx: CommandContext, data: bytearray, link_type: LinkType) -> bytes:
    ctx.require(data, 2)
    with ctx.state.users_lock:
        user = ctx.current_user()
        battle = _current_link(ctx, user)
        if battle is None or not battle.accepted:
            return error_response(user.take_error() or Error.UNAUTHORIZED)
        if battle.link_type != link_type:
            return error_response(Error.UNAUTHORIZED)

        with battle.lock:
            battle.set_action(user.user_id, data[1])
            if not battle.in_sync():
                ctx.state.end_link(user, Error.DESYNCED)
                return error_response(Error.DESYNCED)
            payload = battle.pending_input(user.user_id)

        if payload != b"\xff":
            record = ctx.state.record_trade_event if battle.is_trade else ctx.state.record_battle_event
            record(battle.battle_id, payload)
        peer = ctx.state.get_user(battle.other_user_id(user.user_id))
        if peer is None or peer.battle_id != battle.battle_id:
            # The peer returned to the lobby before we collected its last turn.
            ctx.state.end_link(user)

    builder = ResponseBuilder(data[0])
    builder.append_bytes(payload)
    return builder.build()
