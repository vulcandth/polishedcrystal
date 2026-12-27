"""Trade invite and turn handlers."""

from __future__ import annotations

import logging

from .. import constants
from ..models import LinkType
from . import link
from .base import CommandContext


def handle_trade_user(ctx: CommandContext, data: bytearray) -> bytes:
    ctx.log(logging.DEBUG, "trade invite requested", command=constants.Command.TRADEUSER)
    return link.matchmaking_request(ctx, data, link_type=LinkType.TRADE)


def handle_trade_turn(ctx: CommandContext, data: bytearray) -> bytes:
    return link.exchange_turn(ctx, data, LinkType.TRADE)
