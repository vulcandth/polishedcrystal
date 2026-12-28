"""Wire-level constants shared by the Game Boy link protocol and the server."""

from __future__ import annotations

from enum import IntEnum, unique

DEFAULT_HOST = "0.0.0.0"
DEFAULT_PORT = 57409

MON_NAME_LENGTH = 11
NAME_LENGTH = 11
PARTY_LENGTH = 6
NUM_PLAYER_GENDERS = 4
BATTLEACTION_NEWRANDOM = 0x0C
BOXMON_STRUCT_LENGTH = 0x20
PARTYMON_STRUCT_LENGTH = 0x30
MAIL_STRUCT_LENGTH = 0x2F
RNG_LENGTH = 15
CODE_LENGTH = 8
CODE_TIMEOUT = 60
SERIALIZED_USER = 4 + NAME_LENGTH + (
    PARTYMON_STRUCT_LENGTH + NAME_LENGTH + MON_NAME_LENGTH + MAIL_STRUCT_LENGTH
) * PARTY_LENGTH

# Session capacity is independent of the number of cards in one response.
MAX_USERS = 128
TRAINER_CARD_SIZE = 3 + NAME_LENGTH
LEGACY_ROSTER_SIZE = (0xFF - 2) // TRAINER_CARD_SIZE  # includes the viewer
ROSTER_PAGE_SIZE = 4  # one screen, excluding the viewer


@unique
class Command(IntEnum):
    DISCONNECT = 0x00
    STATUS = 0x01
    WONDERTRADE = 0x02
    SETINFO = 0x03
    GETINFO = 0x04
    LISTUSERS = 0x05
    BATTLEUSER = 0x06
    TRADEUSER = 0x07
    GETBATTLE = 0x08
    BATTLETURN = 0x09
    TRADETURN = 0x0A
    SETREPLY = 0x0B
    GETINFO_VER = 0x0C
    MENU = 0x0D
    JOIN = 0x0E
    FINDPARTNER = 0x0F
    CORNER = 0x10
    SECURE = 0x11
    LISTFIRST = 0x12
    LISTPAGE = 0x13


@unique
class Lobby(IntEnum):
    """JOIN destinations. A Link Code's activity is part of the match."""

    MENU = 0
    PUBLIC = 1
    ROOM = 3
    BATTLE = Command.BATTLEUSER
    TRADE = Command.TRADEUSER

    @property
    def direct(self) -> bool:
        return self in (Lobby.BATTLE, Lobby.TRADE)


@unique
class Signal(IntEnum):
    ERROR = 0x81
    ASKBATTLE = 0x86
    ASKTRADE = 0x87


@unique
class Reply(IntEnum):
    ACCEPT = 0x00
    REJECT = 0x01
    WAIT = 0x02


@unique
class Error(IntEnum):
    OK = 0x00
    UNKNOWN_COMMAND = 0x01
    UNKNOWN_USER = 0x02
    BAD_INFO = 0x03
    INCOMPATIBLE = 0x04
    UNAUTHORIZED = 0x05
    BUSY = 0x06
    REJECTED = 0x07
    DESYNCED = 0x08
    TIMEOUT = 0x09
    WRONG_SAVE = 0x10
    STALE_TICKET = 0x11
    UNTRADEABLE = 0x12
    OFFER_GONE = 0x13
    NO_SPACE = 0x14
    SERVICE_UNAVAILABLE = 0x15
    SLOW_DOWN = 0x17
