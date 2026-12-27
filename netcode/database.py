"""Durable Trade Corner storage. Each transaction owns its SQLite connection."""

from __future__ import annotations

import sqlite3
from collections.abc import Iterator
from contextlib import contextmanager
from pathlib import Path

# Migrations run in order. Never edit a migration that has shipped.
APPLICATION_ID = 0x504F5443  # POTC
MIGRATIONS = (
    (
        """CREATE TABLE accounts (
            id INTEGER PRIMARY KEY CHECK(id BETWEEN 1 AND 65535),
            username TEXT NOT NULL UNIQUE COLLATE NOCASE,
            password_hash TEXT NOT NULL,
            web_revision INTEGER NOT NULL DEFAULT 1,
            revision INTEGER NOT NULL DEFAULT 1,
            enabled INTEGER NOT NULL DEFAULT 1 CHECK(enabled IN (0,1)),
            trainer BLOB,
            save_tag BLOB UNIQUE CHECK(length(save_tag) = 8),
            last_ticket BLOB NOT NULL DEFAULT X'0000000000000000' CHECK(length(last_ticket) = 8),
            CHECK((trainer IS NULL) = (save_tag IS NULL))
        )""",
    ),
    (
        """CREATE TABLE offers (
            account INTEGER PRIMARY KEY REFERENCES accounts(id),
            ticket BLOB NOT NULL UNIQUE CHECK(length(ticket) = 8 AND ticket != zeroblob(8)),
            state TEXT NOT NULL CHECK(state IN ('staged','waiting','matched','returned')),
            created INTEGER NOT NULL,
            pokemon BLOB NOT NULL CHECK(length(pokemon) = 70),
            species INTEGER NOT NULL,
            gender INTEGER NOT NULL,
            wanted INTEGER NOT NULL,
            preference INTEGER NOT NULL,
            target BLOB CHECK(length(target) = 8),
            delivery BLOB CHECK(length(delivery) = 70),
            fetched INTEGER NOT NULL DEFAULT 0 CHECK(fetched IN (0,1)),
            CHECK((state IN ('matched','returned')) = (delivery IS NOT NULL)),
            CHECK(fetched = 0 OR delivery IS NOT NULL)
        )""",
        "CREATE INDEX match_pool ON offers(state, wanted, species, created)",
        "CREATE INDEX browse ON offers(state, species, ticket)",
    ),
    (
        """CREATE TABLE devices (
            account INTEGER PRIMARY KEY REFERENCES accounts(id),
            handle BLOB UNIQUE NOT NULL CHECK(length(handle)=8),
            seed BLOB NOT NULL CHECK(length(seed)=16),
            counter INTEGER NOT NULL DEFAULT 0,
            linked INTEGER NOT NULL
        )""",
        """CREATE TABLE pairing_codes (
            account INTEGER PRIMARY KEY REFERENCES accounts(id),
            handle BLOB UNIQUE NOT NULL CHECK(length(handle)=8),
            seed BLOB NOT NULL CHECK(length(seed)=16),
            expires INTEGER NOT NULL
        )""",
        """CREATE TABLE attempts (
            bucket BLOB PRIMARY KEY, expires INTEGER NOT NULL, count INTEGER NOT NULL
        )""",
        "CREATE INDEX expiry ON attempts(expires)",
    ),
)


class Database:
    """Serialize short writes, including both sides of a match, with BEGIN IMMEDIATE."""

    def __init__(self, path: str | Path) -> None:
        if str(path) in ("", ":memory:"):
            raise ValueError("the Trade Corner requires a database file")
        self.path = Path(path).resolve()
        self.path.parent.mkdir(parents=True, exist_ok=True)
        self.path.touch(mode=0o600, exist_ok=True)
        with self.transaction() as db:
            application = db.execute("PRAGMA application_id").fetchone()[0]
            version = db.execute("PRAGMA user_version").fetchone()[0]
            if application == 0 and version == 0:
                if db.execute("SELECT 1 FROM sqlite_master LIMIT 1").fetchone():
                    raise ValueError("refusing to initialize a nonempty database")
                db.execute(f"PRAGMA application_id={APPLICATION_ID}")
            elif application != APPLICATION_ID:
                raise ValueError("not a Polished Online database")
            if not 0 <= version <= len(MIGRATIONS):
                raise ValueError("unsupported Trade Corner database version")
            for i in range(version, len(MIGRATIONS)):
                for statement in MIGRATIONS[i]:
                    db.execute(statement)
                db.execute(f"PRAGMA user_version={i + 1}")

    @contextmanager
    def transaction(self, *, write: bool = True) -> Iterator[sqlite3.Connection]:
        db = sqlite3.connect(self.path, timeout=5, isolation_level=None)
        try:
            db.row_factory = sqlite3.Row
            db.execute("PRAGMA foreign_keys=ON")
            db.execute("PRAGMA synchronous=FULL")
            db.execute("BEGIN IMMEDIATE" if write else "BEGIN")
            yield db
            db.commit()
        finally:
            # Closing rolls back an interrupted or failed transaction.
            db.close()
