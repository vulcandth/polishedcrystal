"""List the current public lobby or private room, in connection order."""

from __future__ import annotations

from ..constants import LEGACY_ROSTER_SIZE, ROSTER_PAGE_SIZE, Command
from ..io import ResponseBuilder
from ..models import User
from .base import CommandContext


def append_trainer(builder: ResponseBuilder, user: User) -> None:
    """The same fixed-size trainer card is used in rosters and code matches."""
    builder.append_byte(user.user_id)
    builder.append_byte(user.otid >> 8)
    builder.append_byte(user.otid)
    builder.append_bytes(user.name)


def _roster(ctx: CommandContext, viewer: User, *, include_self: bool = False) -> list[User]:
    # Hold users_lock through selection and serialization. SETINFO, JOIN,
    # MENU and disconnect take the same lock. No socket I/O inside it.
    return [
        user for user in ctx.state.iter_users()
        if (include_self or user is not viewer) and user.ready and viewer.shares_roster(user)
    ]


def handle_list_users(ctx: CommandContext, data: bytearray) -> bytes:
    """Old ROMs expect their own card and can only store one bounded list."""
    builder = ResponseBuilder(Command.LISTUSERS)
    with ctx.state.users_lock:
        viewer = ctx.current_user()
        members = _roster(ctx, viewer, include_self=True)
        cards = members[:LEGACY_ROSTER_SIZE]
        if viewer in members[LEGACY_ROSTER_SIZE:]:
            cards[-1] = viewer
        ctx.session.last_page = None
        builder.append_byte(len(cards))
        for user in cards:
            append_trainer(builder, user)
    return builder.build()


def handle_list_first(ctx: CommandContext, data: bytearray) -> bytes:
    """A one-byte first request doubles as a probe for old servers."""
    return _page(ctx, Command.LISTFIRST, 0, 0)


def handle_list_page(ctx: CommandContext, data: bytearray) -> bytes:
    ctx.require(data, 3)
    return _page(ctx, Command.LISTPAGE, data[1], data[2])


def _page(ctx: CommandContext, command: Command, cursor: int, anchor: int) -> bytes:
    """Return the page containing the absolute cursor or still-selected peer."""
    builder = ResponseBuilder(command)
    with ctx.state.users_lock:
        viewer = ctx.current_user()
        peers = _roster(ctx, viewer)
        cursor = min(cursor, max(0, len(peers) - 1))
        # A zero anchor means deliberate movement. On refresh, follow the
        # previous selection even across page boundaries. If it disappeared,
        # report zero so a queued A press cannot select its replacement.
        retained = 0
        if anchor and ctx.session.last_page:
            token = ctx.session.last_page.get(anchor)
            for i, user in enumerate(peers):
                if user.user_id == anchor and user.roster_token is token:
                    cursor, retained = i, anchor
                    break
        start = cursor - cursor % ROSTER_PAGE_SIZE
        cards = peers[start:start + ROSTER_PAGE_SIZE]
        builder.append_byte(len(peers))
        builder.append_byte(cursor)
        builder.append_byte(retained)
        ctx.session.last_page = {u.user_id: u.roster_token for u in cards}
        for user in cards:
            append_trainer(builder, user)
    return builder.build()
