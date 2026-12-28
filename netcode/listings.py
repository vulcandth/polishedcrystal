"""Read-only public view of the listings available through Teala's GTS search."""

from __future__ import annotations

import time
import unicodedata
from collections.abc import Mapping
from dataclasses import dataclass

from .database import Database
from .exchange import GTS_POOL
from .pokemon import FEMALE, GENDERLESS, MALE, fixed_gender, valid_species
from .species import NAMES

PAGE_SIZE = 12
ORDERS = {
    "newest": ("Newest first", "o.created DESC, o.account DESC"),
    "oldest": ("Oldest first", "o.created, o.account"),
    "high": ("Highest level", "level DESC, o.created DESC, o.account DESC"),
    "low": ("Lowest level", "level, o.created DESC, o.account DESC"),
}
GENDERS = {"male": MALE, "female": FEMALE, "genderless": GENDERLESS}
GENDER_LABELS = ("Either", "Male", "Female", "Genderless")


def _normalize(value: str) -> str:
    letters = unicodedata.normalize("NFKD", value.casefold())
    letters = letters.replace("♀", "f").replace("♂", "m")
    return "".join(c for c in letters if c.isalnum())


_INDEX = {i: _normalize(name) for i, name in enumerate(NAMES) if valid_species(i)}
SPECIES = tuple(sorted(NAMES[i] for i in _INDEX))


def _age(seconds: int) -> str:
    if seconds < 60:
        return "Just now"
    if seconds < 3600:
        return f"{seconds // 60} min ago"
    if seconds < 86400:
        return f"{seconds // 3600} hr ago"
    days = seconds // 86400
    return "1 day ago" if days == 1 else f"{days} days ago"


@dataclass(frozen=True)
class Listing:
    offered: str
    gender: str
    level: int
    wanted: str
    preference: str
    age: str
    mine: bool


@dataclass(frozen=True)
class Page:
    rows: list[Listing]
    filters: dict[str, str]
    total: int
    page: int
    pages: int
    first: int
    last: int


def browse(database: Database, query: Mapping[str, str], owner: int | None) -> Page:
    pool = GTS_POOL
    args: list[int] = []
    filters = {}
    for key, column in (("get", "species"), ("give", "wanted")):
        value = query.get(key, "").strip()[:32]
        if not value:
            continue
        filters[key] = value
        term = _normalize(value)
        ids = [i for i, name in _INDEX.items() if term and term in name]
        if not ids:
            pool += " AND 0"
            continue
        pool += f" AND o.{column} IN ({','.join('?' for _ in ids)})"
        args.extend(ids)
    gender = query.get("gender", "")
    if gender in GENDERS:
        filters["gender"] = gender
        pool += " AND o.gender=?"
        args.append(GENDERS[gender])
    sort = query.get("sort", "")
    if sort in ORDERS:
        filters["sort"] = sort
    else:
        sort = "newest"
    try:
        page = int(query.get("page", "1"))
    except ValueError:
        page = 1
    with database.transaction(write=False) as db:
        total = db.execute("SELECT count(*)" + pool, args).fetchone()[0]
        pages = max(1, (total + PAGE_SIZE - 1) // PAGE_SIZE)
        page = min(max(1, page), pages)
        offset = (page - 1) * PAGE_SIZE
        # The level is one byte at offset 31. SQLite substr is 1-based.
        # Neither a party record nor any identifier leaves the query.
        rows = db.execute(
            f"""SELECT o.species, o.gender, substr(o.pokemon,32,1) AS level,
                       o.wanted, o.preference, o.created, o.account=? AS mine
                {pool} ORDER BY {ORDERS[sort][1]} LIMIT ? OFFSET ?""",
            (owner, *args, PAGE_SIZE, offset),
        ).fetchall()
    now = int(time.time())
    results = [
        Listing(NAMES[row["species"]], GENDER_LABELS[row["gender"]], row["level"][0],
                NAMES[row["wanted"]], GENDER_LABELS[row["preference"] or fixed_gender(row["wanted"])],
                _age(now - row["created"]), bool(row["mine"]))
        for row in rows
    ]
    return Page(results, filters, total, page, pages, offset + 1 if total else 0, offset + len(rows))


def overview(database: Database) -> tuple[int, list[tuple[str, int]]]:
    """At most one row per species, regardless of the number of accounts."""
    with database.transaction(write=False) as db:
        rows = db.execute(f"SELECT o.wanted, count(*) AS n {GTS_POOL} GROUP BY o.wanted ORDER BY n DESC, o.wanted")
        ranked = [(NAMES[r["wanted"]], r["n"]) for r in rows]
    return sum(n for _, n in ranked), ranked[:5]
