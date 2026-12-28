"""Durable, two-sided exchanges. The server never edits a cartridge save."""

from __future__ import annotations

import secrets
import sqlite3
import time
from collections.abc import Callable, Iterator
from contextlib import contextmanager
from struct import Struct

from .accounts import Account
from .constants import PARTY_LENGTH, Error
from .database import Database
from .pagination import page_window
from .pokemon import Pokemon, TradeError, TradeProfile, check_request

EMPTY = bytes(8)
IDLE, DEPOSITED, RECEIVED = range(3)  # Saved cartridge state
WAITING, MATCHED, RETURNED = 1, 2, 3  # Desk status
WONDER_SECONDS = 30
CARD = Struct(">HBBHB")  # offered species, gender, level, requested species, preference
STATUS = Struct(">B7s")
LISTING = Struct(">8s7s")
DEPOSIT = Struct(">BHB8s")
SEARCH = Struct(">HB8s")
BROWSE = Struct(">H")  # one-based page
PAGE_HEADER = Struct(">HHB")  # current page, last page, occupied slots
LISTINGS_PER_PAGE = 4
RECEIPT = Struct(">B8s")
COLLECT = Struct(">8sB")

# The site and the cartridge must agree on which GTS deposits are visible.
GTS_POOL = """ FROM offers o JOIN accounts a ON o.account=a.id
               WHERE a.enabled=1 AND o.state='waiting' AND o.wanted!=0"""
GTS_NEWEST = "o.created DESC, o.account DESC"


def _ticket() -> bytes:
    value = secrets.token_bytes(8)
    while value == EMPTY:
        value = secrets.token_bytes(8)
    return value


def _card(row: sqlite3.Row) -> bytes:
    return CARD.pack(row["species"], row["gender"], row["pokemon"][31], row["wanted"], row["preference"])


def _listing(row: sqlite3.Row) -> bytes:
    return LISTING.pack(row["ticket"], _card(row))


def _status(row: sqlite3.Row) -> bytes:
    code = {"waiting": WAITING, "matched": MATCHED, "returned": RETURNED}[row["state"]]
    return STATUS.pack(code, _card(row))


def _offer(db: sqlite3.Connection, owner: int) -> sqlite3.Row | None:
    return db.execute("SELECT * FROM offers WHERE account=?", (owner,)).fetchone()


def _match(db: sqlite3.Connection, a: sqlite3.Row, b: sqlite3.Row) -> None:
    # Both deliveries are independent after this transaction commits.
    for owner, peer in ((a, b), (b, a)):
        changed = db.execute(
            "UPDATE offers SET state='matched', delivery=? WHERE account=? AND state='waiting'",
            (peer["pokemon"], owner["account"]),
        )
        if changed.rowcount != 1:
            raise TradeError(Error.OFFER_GONE)


def _return(db: sqlite3.Connection, owner: int) -> None:
    db.execute("UPDATE offers SET state='returned', delivery=pokemon WHERE account=? AND state='waiting'",
               (owner,))


def _counterpart(db: sqlite3.Connection, owner: int, mon: Pokemon, wanted: int,
                 preference: int, target: bytes | None) -> sqlite3.Row | None:
    return db.execute(
        """SELECT o.* FROM offers o JOIN accounts a ON o.account=a.id
           WHERE a.enabled=1 AND o.account!=? AND o.state='waiting'
             AND o.species=? AND o.wanted=? AND o.preference IN (0,?)
             AND (?=0 OR o.gender=?) AND (? IS NULL OR o.ticket=?)
           ORDER BY o.created, o.account LIMIT 1""",
        (owner, wanted, mon.species, mon.gender, preference, preference, target, target),
    ).fetchone()


def bind_save(db: sqlite3.Connection, account: Account, user: TradeProfile, tag: bytes) -> bytes:
    trainer = user.trainer
    row = account.require(db)
    if row["trainer"] is None:
        if tag != EMPTY:
            raise TradeError(Error.WRONG_SAVE)
        tag = _ticket()
        db.execute("UPDATE accounts SET trainer=?, save_tag=? WHERE id=?",
                   (trainer, tag, account.number))
    elif row["trainer"] != trainer or tag != row["save_tag"]:
        if (tag != EMPTY or trainer != row["trainer"] or row["last_ticket"] != EMPTY
                or _offer(db, account.number) is not None):
            raise TradeError(Error.WRONG_SAVE)
        tag = row["save_tag"]
    return tag


class Exchange:
    def __init__(self, database: Database, clock: Callable[[], float] = time.time) -> None:
        self.database = database
        self.clock = clock

    def signin(self, account: Account, user: TradeProfile, tag: bytes) -> bytes:
        """Bind a save on first use. An unconfirmed first reply can be repeated."""
        with self.database.transaction() as db:
            return bind_save(db, account, user, tag)

    @contextmanager
    def _transaction(self, account: Account, tag: bytes, user: TradeProfile, *,
                     write: bool = True) -> Iterator[tuple[sqlite3.Connection, sqlite3.Row]]:
        with self.database.transaction(write=write) as db:
            owner = account.require(db)
            if owner["save_tag"] != tag or owner["trainer"] != user.trainer:
                raise TradeError(Error.WRONG_SAVE)
            yield db, owner

    def search(self, account: Account, tag: bytes, user: TradeProfile, species: int,
               preference: int, after: bytes) -> bytes:
        """One listing at a time, wrapping to the first. No identity or party download."""
        check_request(species, preference)
        with self._transaction(account, tag, user, write=False) as (db, _):
            row = db.execute(
                f"""SELECT o.* {GTS_POOL}
                   AND o.account!=? AND o.species=? AND (?=0 OR o.gender=?)
                   ORDER BY o.ticket<=?, o.ticket LIMIT 1""",
                (account.number, species, preference, preference, after),
            ).fetchone()
            return _listing(row) if row else bytes(LISTING.size)

    def browse(self, account: Account, tag: bytes, user: TradeProfile, requested: int) -> bytes:
        """Return one screen of exact offers in the same order as the public board."""
        if not requested:
            raise TradeError(Error.BAD_INFO)
        pool = GTS_POOL + " AND o.account!=?"
        # Count and read in one snapshot, clamping if the last page disappeared.
        with self._transaction(account, tag, user, write=False) as (db, _):
            total = db.execute("SELECT count(*)" + pool, (account.number,)).fetchone()[0]
            page, pages, offset = page_window(total, requested, LISTINGS_PER_PAGE)
            rows = db.execute(
                f"SELECT o.* {pool} ORDER BY {GTS_NEWEST} LIMIT ? OFFSET ?",
                (account.number, LISTINGS_PER_PAGE, offset),
            ).fetchall()
        header = PAGE_HEADER.pack(page, pages, len(rows))
        cards = b"".join(_listing(row) for row in rows)
        return header + cards.ljust(LISTINGS_PER_PAGE * LISTING.size, b"\0")

    def prepare(self, account: Account, tag: bytes, user: TradeProfile, previous: bytes | None,
                slot: int, wanted: int, preference: int, target: bytes, record: bytes) -> bytes:
        """Stage one exact uploaded party slot. It cannot be matched until activated."""
        if wanted:
            check_request(wanted, preference)
        elif preference or target != EMPTY:
            raise TradeError(Error.BAD_INFO)
        mon = Pokemon.parse(record)
        user.check_slot(slot, mon.data)
        target_id = None if target == EMPTY else target
        with self._transaction(account, tag, user) as (db, owner):
            if previous != owner["last_ticket"]:
                raise TradeError(Error.STALE_TICKET)
            if _offer(db, account.number):
                raise TradeError(Error.BUSY)
            if target_id and not _counterpart(db, account.number, mon, wanted, preference, target_id):
                raise TradeError(Error.OFFER_GONE)
            ticket = _ticket()
            db.execute(
                """INSERT INTO offers(account,ticket,state,created,pokemon,species,gender,wanted,preference,target)
                   VALUES (?,?,'staged',?,?,?,?,?,?,?)""",
                (account.number, ticket, int(self.clock()), mon.data, mon.species, mon.gender,
                 wanted, preference, target_id),
            )
        return ticket

    def sync(self, account: Account, tag: bytes, user: TradeProfile, phase: int, ticket: bytes) -> bytes:
        """Reconcile the receipt saved alongside the party. Repeating this is safe."""
        owner = account.number
        with self._transaction(account, tag, user) as (db, identity):
            row = _offer(db, owner)
            if phase == DEPOSITED:
                if not row or row["ticket"] != ticket:
                    raise TradeError(Error.STALE_TICKET)
                if row["state"] == "staged":
                    if user.contains(row["pokemon"]):
                        raise TradeError(Error.STALE_TICKET)
                    self._activate(db, row)
                    row = _offer(db, owner)
                    assert row is not None
                return _status(row)

            if phase not in (IDLE, RECEIVED) or (phase == RECEIVED and ticket == EMPTY):
                raise TradeError(Error.BAD_INFO)
            if phase == RECEIVED and row and row["ticket"] == ticket and row["fetched"]:
                # Only a save containing the received party member should send this.
                db.execute("UPDATE accounts SET last_ticket=? WHERE id=?", (ticket, owner))
                db.execute("DELETE FROM offers WHERE account=?", (owner,))
            elif ticket != identity["last_ticket"] or (row and row["state"] != "staged"):
                raise TradeError(Error.STALE_TICKET)
            elif row:
                # The prepare reply or the first local save never completed.
                db.execute("DELETE FROM offers WHERE account=? AND state='staged'", (owner,))
            return bytes(STATUS.size)

    def _activate(self, db: sqlite3.Connection, row: sqlite3.Row) -> None:
        owner = row["account"]
        db.execute("UPDATE offers SET state='waiting', created=? WHERE account=?", (int(self.clock()), owner))
        if not row["wanted"]:
            return  # The next random draw handles Wonder Trade.
        other = _counterpart(db, owner, Pokemon.parse(row["pokemon"]), row["wanted"],
                             row["preference"], row["target"])
        if other:
            _match(db, row, other)
        elif row["target"]:
            # Another trainer took this exact listing during our local save.
            # Never substitute a different offer or publish an unintended one.
            _return(db, owner)

    def draw(self) -> int:
        """Shuffle eligible Wonder Trades, including offline players. Keep an odd one queued."""
        cutoff = int(self.clock()) - WONDER_SECONDS
        with self.database.transaction() as db:
            rows = db.execute(
                """SELECT o.* FROM offers o JOIN accounts a ON o.account=a.id
                   WHERE o.state='waiting' AND o.wanted=0 AND a.enabled=1 AND o.created<=?""",
                (cutoff,),
            ).fetchall()
            secrets.SystemRandom().shuffle(rows)
            for i in range(1, len(rows), 2):
                _match(db, rows[i - 1], rows[i])
            return len(rows) // 2

    def collect(self, account: Account, tag: bytes, user: TradeProfile, ticket: bytes, withdraw: int) -> bytes:
        """Return a retryable delivery. Only a subsequent saved RECEIVED retires it."""
        if withdraw not in (0, 1):
            raise TradeError(Error.BAD_INFO)
        if len(user.slots) >= PARTY_LENGTH:
            raise TradeError(Error.NO_SPACE)
        with self._transaction(account, tag, user) as (db, _):
            row = _offer(db, account.number)
            if not row or ticket != row["ticket"]:
                raise TradeError(Error.STALE_TICKET)
            if withdraw and row["state"] == "waiting":
                _return(db, account.number)
                row = _offer(db, account.number)
                assert row is not None
            if row["delivery"] is None or (withdraw and row["state"] != "returned"):
                raise TradeError(Error.OFFER_GONE)
            delivery = Pokemon.parse(row["delivery"])
            db.execute("UPDATE offers SET fetched=1 WHERE account=?", (account.number,))
            code = MATCHED if row["state"] == "matched" else RETURNED
            return bytes([code]) + delivery.data
