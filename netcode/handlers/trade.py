"""Trade invite and turn handlers."""

from __future__ import annotations

import logging
import secrets

from .. import constants
from ..io import ResponseBuilder
from ..models import LinkType
from . import link
from .base import CommandContext


def handle_trade_user(ctx: CommandContext, data: bytearray) -> bytes:
    ctx.log(logging.DEBUG, "trade invite requested", command=constants.Command.TRADEUSER)
    return link.matchmaking_request(ctx, data, link_type=LinkType.TRADE)


def handle_trade_turn(ctx: CommandContext, data: bytearray) -> bytes:
    return link.exchange_turn(ctx, data, LinkType.TRADE)


def handle_wonder_trade(ctx: CommandContext, data: bytearray) -> bytes:
    blob = secrets.token_bytes(32)
    ctx.state.enqueue_wonder_trade(blob)
    builder = ResponseBuilder(constants.Command.WONDERTRADE)
    builder.append_bytes(blob)
    ctx.log(logging.INFO, "wonder trade enqueued", command=constants.Command.WONDERTRADE)
    return builder.build()
