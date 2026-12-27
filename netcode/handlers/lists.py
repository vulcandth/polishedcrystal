"""Handlers that return list-style responses (users, battles, etc.)."""

from __future__ import annotations

import logging

from .. import constants
from ..io import ResponseBuilder
from ..models import User
from .base import CommandContext


def append_trainer(builder: ResponseBuilder, user: User) -> None:
    """The same fixed-size trainer card is used in rosters and code matches."""
    builder.append_byte(user.user_id)
    builder.append_byte(user.otid >> 8)
    builder.append_byte(user.otid)
    builder.append_bytes(user.name)


def handle_list_users(ctx: CommandContext, data: bytearray) -> bytes:
    ctx.log(logging.DEBUG, "list users", command=constants.Command.LISTUSERS)
    builder = ResponseBuilder(constants.Command.LISTUSERS)
    builder.append_byte(0)
    count = 0
    with ctx.state.users_lock:
        viewer = ctx.current_user()
        for user in ctx.state.iter_users(connected_only=True):
            if not viewer.shares_roster(user):
                continue
            with user.lock:
                if not user.ready:
                    continue
                count += 1
                append_trainer(builder, user)
    builder.buffer[2] = count & 0xFF
    ctx.log(logging.DEBUG, "list users count", command=constants.Command.LISTUSERS, count=str(count))
    return builder.build()
