"""Short-lived game activity shared with the portal, including across processes."""

from __future__ import annotations

import json
import os
import tempfile
import time
from collections.abc import Callable
from dataclasses import asdict, dataclass
from pathlib import Path
from threading import Lock
from typing import TYPE_CHECKING, TypeVar

from .constants import MAX_USERS, NAME_LENGTH, Lobby

if TYPE_CHECKING:
    from .database import Database
    from .state import ServerState

HEARTBEAT = 8
MAX_AGE = 20
# json.dumps escapes non-ASCII name glyphs as six bytes each. Allow a
# full server of maximum-length names plus array and header punctuation.
MAX_SAMPLE_BYTES = 256 + MAX_USERS * (6 * NAME_LENGTH + 4)

# Only printable name glyphs from constants/charmap.asm, never text commands.
_GLYPHS = {
    start + i: char
    for start, chars in (
        (0x7F, " ABCDEFGHIJKLMNOPQRSTUVWXYZ"),
        (0x9C, ".,?!"),
        (0xA0, "abcdefghijklmnopqrstuvwxyz“”-:♂♀'"),
        (0xC8, "éÉá"),
        (0xCC, "íó¿¡"),
        (0xD8, "&♪♥×/"),
        (0xE0, "0123456789"),
    )
    for i, char in enumerate(chars)
}


def _trainer_name(raw: bytearray) -> str:
    text = raw[:NAME_LENGTH - 1].partition(b"\x53")[0]
    return "".join(_GLYPHS.get(c, "?") for c in text).strip() or "Trainer"


@dataclass(frozen=True)
class Activity:
    online: int
    battles: int
    trades: int
    available: tuple[str, ...]


def snapshot(state: ServerState) -> Activity:
    """Count complete sessions, and name only available public lobby players."""
    online = battles = trades = 0
    available = []
    with state.users_lock:
        for user in state.iter_users(connected_only=True):
            session = state.get_session(user.user_id)
            if session is not None and session.visit is not None:
                online += 1
                continue
            with user.lock:
                if not user.ready:
                    continue
                online += 1
                if not user.battle_id and user.lobby == Lobby.PUBLIC:
                    available.append(_trainer_name(user.name))
                battle = state.get_battle(user.battle_id)
                if not battle or not battle.accepted or user.user_id != battle.host_id:
                    continue
                # A final replay can outlive the actual link.
                peer = state.get_user(battle.client_id)
                if not peer or not peer.ready or peer.battle_id != battle.battle_id:
                    continue
                if battle.is_trade:
                    trades += 1
                else:
                    battles += 1
    return Activity(online, battles, trades, tuple(sorted(available, key=str.casefold)))


def _path(database: Database) -> Path:
    return database.path.with_name(database.path.name + ".po-activity")


_T = TypeVar("_T")
_sample_lock = Lock()


def _access(operation: Callable[[], _T]) -> _T:
    # Windows can briefly deny either open or replace. Keep concurrent
    # readers from holding the file open continuously in the web process.
    # The game server may be a separate process, so both sides also retry.
    # Keep other readers queued during a sharing violation, giving the
    # writer a chance to finish. The delays total at most 254 ms.
    with _sample_lock:
        for attempt in range(7):
            try:
                return operation()
            except PermissionError:
                time.sleep(0.002 * 2**attempt)
        return operation()


def publish(database: Database, current: Activity | None) -> None:
    """Replace the private file atomically, outside the game locks and SQLite."""
    path = _path(database)
    if current is None:
        _access(lambda: path.unlink(missing_ok=True))
        return
    temp = None
    try:
        with tempfile.NamedTemporaryFile(dir=path.parent, suffix=".po-activity", delete=False) as out:
            temp = Path(out.name)
            out.write(json.dumps(asdict(current)).encode("ascii"))
        _access(lambda: temp.replace(path))
    except OSError:
        if temp:
            temp.unlink(missing_ok=True)
        raise


def _read_sample(path: Path) -> bytes:
    with path.open("rb") as stream:
        age = time.time() - os.fstat(stream.fileno()).st_mtime
        if not 0 <= age <= MAX_AGE:
            return b""
        return stream.read(MAX_SAMPLE_BYTES + 1)


def read(database: Database) -> Activity | None:
    """An absent, stale or incomplete sample means unknown, never zero players."""
    try:
        raw = _access(lambda: _read_sample(_path(database)))
        if not raw or len(raw) > MAX_SAMPLE_BYTES:
            return None
        data = json.loads(raw)
        counts = [data[k] for k in ("online", "battles", "trades")]
        names = data["available"]
        if (not all(type(n) is int and 0 <= n <= MAX_USERS for n in counts)
                or not isinstance(names, list) or len(names) > counts[0]
                or not all(isinstance(s, str) and 0 < len(s) < NAME_LENGTH for s in names)):
            return None
        return Activity(counts[0], counts[1], counts[2], tuple(names))
    except (OSError, ValueError, KeyError, TypeError):
        return None
