"""Fixed-width profile packets, in the order sent by the cartridge."""

from __future__ import annotations

from struct import Struct

from . import constants as c

# A packet must fit in the adapter's one-byte length field. Split the
# party after four records and mail after five. The ID is big-endian.
MON_SPLIT = 4 * c.PARTYMON_STRUCT_LENGTH
MAIL_SPLIT = (c.PARTY_LENGTH - 1) * c.MAIL_STRUCT_LENGTH
USER_CHUNKS = (
    Struct(f">HBB{c.NAME_LENGTH}s{MON_SPLIT}s"),
    Struct(
        f">{c.PARTY_LENGTH * c.PARTYMON_STRUCT_LENGTH - MON_SPLIT}s"
        f"{c.PARTY_LENGTH * c.NAME_LENGTH}s{c.PARTY_LENGTH * c.MON_NAME_LENGTH}s"
    ),
    Struct(f">{MAIL_SPLIT}s"),
    Struct(f">{c.MAIL_STRUCT_LENGTH}s"),
)
ALL_CHUNKS = (1 << len(USER_CHUNKS)) - 1


def user_chunk(chunk_id: int) -> Struct:
    if not 0 <= chunk_id < len(USER_CHUNKS):
        raise ValueError(f"unknown user chunk id {chunk_id}")
    return USER_CHUNKS[chunk_id]


def user_chunk_size(chunk_id: int) -> int:
    return user_chunk(chunk_id).size
