"""Account and device pairing. Website passwords never enter the game protocol."""

from __future__ import annotations

import argparse
import hmac
import os
import secrets
import sqlite3
import time
from collections.abc import Sequence
from dataclasses import dataclass, field

from .constants import Error
from .database import Database
from .pokemon import TradeError
from .secure import Keys

KEY_BYTES = 32
PAIR_SECONDS = 600


@dataclass(frozen=True)
class Account:
    number: int
    revision: int

    def require(self, db: sqlite3.Connection) -> sqlite3.Row:
        row = db.execute(
            "SELECT * FROM accounts WHERE id=? AND revision=? AND enabled=1",
            (self.number, self.revision),
        ).fetchone()
        if row is None:
            raise PermissionError("login expired")
        return row


def _pairing_key(database: Database, db: sqlite3.Connection) -> bytes:
    # Both processes create this under BEGIN IMMEDIATE. Keep it private and
    # back it up separately. Never silently replace a lost master key.
    path = database.path.with_name(database.path.name + ".pairing.key")
    if not path.exists():
        if (db.execute("SELECT 1 FROM devices LIMIT 1").fetchone()
                or db.execute("SELECT 1 FROM pairing_codes LIMIT 1").fetchone()):
            raise ValueError("missing pairing master key")
        fd = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
        with os.fdopen(fd, "wb") as stream:
            stream.write(secrets.token_bytes(KEY_BYTES))
            stream.flush()
            os.fsync(stream.fileno())
    key = path.read_bytes()
    if len(key) != KEY_BYTES:
        raise ValueError("invalid pairing key")
    return key


def _limit(db: sqlite3.Connection, key: bytes, bucket: str, now: int, limit: int, period: int) -> bool:
    digest = hmac.digest(key, b"limit/" + bucket.encode(), "sha256")
    db.execute("DELETE FROM attempts WHERE expires<=?", (now,))
    db.execute(
        """INSERT INTO attempts VALUES (?,?,1) ON CONFLICT(bucket) DO UPDATE SET count=count+1""",
        (digest, now + period),
    )
    count = db.execute("SELECT count FROM attempts WHERE bucket=?", (digest,)).fetchone()[0]
    return count <= limit


def allowed(database: Database, bucket: str, limit: int, period: int) -> bool:
    with database.transaction() as db:
        return _limit(db, _pairing_key(database, db), bucket, int(time.time()), limit, period)


def _device_key(master: bytes, seed: bytes, pairing: bool) -> bytes:
    domain = b"pair/" if pairing else b"device/"
    return hmac.digest(master, domain + seed, "sha256")[:16]


def issue_code(database: Database, number: int, *, now: int | None = None) -> str:
    """Give the signed-in browser a temporary key. Only a random seed goes in SQLite."""
    now = int(time.time()) if now is None else now
    with database.transaction() as db:
        key = _pairing_key(database, db)
        if not db.execute("SELECT 1 FROM accounts WHERE id=? AND enabled=1", (number,)).fetchone():
            raise PermissionError("account unavailable")
        if not _limit(db, key, f"issue/{number}", now, 5, 60):
            raise TradeError(Error.SLOW_DOWN)
        db.execute("DELETE FROM pairing_codes WHERE expires<=?", (now,))
        seed = secrets.token_bytes(16)
        secret = _device_key(key, seed, True)
        handle = Keys.derive(secret).handle
        db.execute("""INSERT INTO pairing_codes VALUES (?,?,?,?)
                      ON CONFLICT(account) DO UPDATE SET handle=excluded.handle,
                      seed=excluded.seed, expires=excluded.expires""",
                   (number, handle, seed, now + PAIR_SECONDS))
    return secret.hex().upper()


@dataclass(frozen=True)
class Credential:
    account: Account
    pairing: bool
    keys: Keys = field(repr=False)

    def activate(self, database: Database, db: sqlite3.Connection, counter: int, *,
                 now: int | None = None) -> tuple[Account, bytes]:
        """Commit a verified opening, save binding and key rotation in one transaction."""
        now = int(time.time()) if now is None else now
        number = self.account.number
        self.account.require(db)
        if self.pairing:
            if counter or not db.execute(
                "DELETE FROM pairing_codes WHERE account=? AND handle=? AND expires>?",
                (number, self.keys.handle, now),
            ).rowcount:
                raise PermissionError("pairing expired")
            seed = secrets.token_bytes(16)
            secret = _device_key(_pairing_key(database, db), seed, False)
            handle = Keys.derive(secret).handle
            db.execute("""INSERT INTO devices VALUES (?,?,?,0,?)
                          ON CONFLICT(account) DO UPDATE SET handle=excluded.handle,
                          seed=excluded.seed, counter=0, linked=excluded.linked""",
                       (number, handle, seed, now))
        else:
            if not db.execute("""UPDATE devices SET counter=?
                                 WHERE account=? AND handle=? AND counter<?""",
                              (counter, number, self.keys.handle, counter)).rowcount:
                raise PermissionError("stale login")
            secret = bytes(16)
        # Also invalidates a previous live socket if the network silently went away.
        db.execute("UPDATE accounts SET revision=revision+1 WHERE id=?", (number,))
        return Account(number, self.account.revision + 1), secret


def identify(database: Database, handle: bytes, peer: str, *, now: int | None = None) -> Credential:
    """Identify a possible key. Only an authenticated request may activate it."""
    now = int(time.time()) if now is None else now
    with database.transaction() as db:
        master = _pairing_key(database, db)
        if not _limit(db, master, f"open/ip/{peer}", now, 60, 60):
            row = None
        else:
            row = db.execute(
                """SELECT a.id, a.revision, d.seed, 0 AS pairing
                   FROM devices d JOIN accounts a ON d.account=a.id
                   WHERE a.enabled=1 AND d.handle=?
                   UNION ALL
                   SELECT a.id, a.revision, c.seed, 1
                   FROM pairing_codes c JOIN accounts a ON c.account=a.id
                   WHERE a.enabled=1 AND c.handle=? AND c.expires>?""",
                (handle, handle, now),
            ).fetchone()
    if row is None:
        raise PermissionError("unknown key")
    pairing = bool(row["pairing"])
    secret = _device_key(master, row["seed"], pairing)
    return Credential(Account(row["id"], row["revision"]), pairing, Keys.derive(secret))


def revoke(database: Database, number: int, *, disable: bool = False) -> None:
    with database.transaction() as db:
        result = db.execute(
            """UPDATE accounts SET revision=revision+1, web_revision=web_revision+?,
               enabled=CASE WHEN ? THEN 0 ELSE enabled END WHERE id=?""", (disable, disable, number),
        )
        if not result.rowcount:
            raise ValueError("unknown account")
        db.execute("DELETE FROM devices WHERE account=?", (number,))
        db.execute("DELETE FROM pairing_codes WHERE account=?", (number,))


def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Manage Polished Online accounts on the server")
    parser.add_argument("--database", required=True)
    commands = parser.add_subparsers(dest="action", required=True)
    commands.add_parser("init", help="Initialize or migrate the database")
    for action in ("revoke", "disable", "enable"):
        commands.add_parser(action).add_argument("number", type=int)
    args = parser.parse_args(argv)
    database = Database(args.database)
    if args.action == "init":
        print("Database ready.")
    elif args.action == "enable":
        with database.transaction() as db:
            if not db.execute("UPDATE accounts SET enabled=1 WHERE id=?", (args.number,)).rowcount:
                parser.error("unknown account")
    else:
        revoke(database, args.number, disable=args.action == "disable")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
