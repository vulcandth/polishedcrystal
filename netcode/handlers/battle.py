"""Handlers related to battles and battles' turn exchange."""

from __future__ import annotations

import logging

from .. import constants
from ..models import LinkType
from . import link
from .base import CommandContext


def handle_battle_user(ctx: CommandContext, data: bytearray) -> bytes:
    ctx.log(logging.DEBUG, "battle invite requested", command=constants.Command.BATTLEUSER)
    return link.matchmaking_request(ctx, data, link_type=LinkType.BATTLE)


def handle_battle_turn(ctx: CommandContext, data: bytearray) -> bytes:
    return link.exchange_turn(ctx, data, LinkType.BATTLE)
