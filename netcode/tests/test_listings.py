"""The public board, GTS Browse and GTS Search share one pool of offers."""

from netcode import accounts, listings
from netcode.database import Database
from netcode.exchange import CARD, EMPTY, LISTING, LISTINGS_PER_PAGE, PAGE_HEADER, Exchange
from netcode.pokemon import ANY, MALE
from netcode.tests.test_exchange import Player, party_record, trainer


def _read_page(desk, player, requested, expected_page, expected_pages):
    data = desk.browse(*player.args, requested)
    assert len(data) == PAGE_HEADER.size + LISTINGS_PER_PAGE * LISTING.size == 65
    page, pages, count = PAGE_HEADER.unpack_from(data)
    assert (page, pages) == (expected_page, expected_pages)
    assert count <= LISTINGS_PER_PAGE
    slots = data[PAGE_HEADER.size:]
    assert not any(slots[count * LISTING.size:])
    return list(LISTING.iter_unpack(slots[:count * LISTING.size]))


def test_visibility_follows_real_deposits_and_pickups(tmp_path):
    db = Database(tmp_path / "corner.sqlite")
    desk = Exchange(db)
    seller = Player(desk, tmp_path, 1)
    buyer = Player(desk, tmp_path, 2, 19)
    wonder = Player(desk, tmp_path, 3, 133)
    wonder.deposit(desk)
    seller.stage(desk, 19, MALE)
    assert listings.overview(db) == (0, [])
    assert not listings.browse(db, {}, None).rows
    assert _read_page(desk, buyer, 1, 1, 1) == []

    seller.activate(desk)
    assert listings.overview(db) == (1, [("Rattata", 1)])
    public = listings.browse(db, {}, None).rows
    assert public == [listings.Listing("Pidgey", "Male", 12, "Rattata", "Male", "Just now", False)]
    assert listings.browse(db, {}, 1).rows[0].mine
    assert not listings.browse(db, {}, 2).rows[0].mine
    assert LISTING.unpack(desk.search(*buyer.args, 16, ANY, EMPTY))[0] == seller.ticket
    assert _read_page(desk, seller, 1, 1, 1) == []
    assert _read_page(desk, buyer, 1, 1, 1) == [(seller.ticket, CARD.pack(16, MALE, 12, 19, MALE))]

    # Both sides disappear as soon as a match commits, before either pickup.
    buyer.deposit(desk, 16)
    assert listings.overview(db) == (0, [])
    assert not listings.browse(db, {}, 1).rows

    canceled = Player(desk, tmp_path, 4)
    canceled.deposit(desk, 133)
    desk.collect(*canceled.args, canceled.ticket, 1)
    disabled = Player(desk, tmp_path, 5)
    disabled.deposit(desk, 133)
    accounts.revoke(db, 5, disable=True)
    assert listings.overview(db) == (0, [])
    assert not listings.browse(db, {}, None).rows
    assert not _read_page(desk, wonder, 1, 1, 1)


def _seed(db, rows):
    with db.transaction() as con:
        for i, (species, wanted, level, gender) in enumerate(rows, 1):
            con.execute("INSERT INTO accounts(id, username, password_hash) VALUES (?,?,'unused')",
                        (i, f"private{i}"))
            mon = trainer(i, species, level=level, female=gender == 2)
            con.execute("""INSERT INTO offers
                           (account,ticket,state,created,pokemon,species,gender,wanted,preference)
                           VALUES (?,?,'waiting',12345,?,?,?,?,0)""",
                        (i, i.to_bytes(8, "big"), party_record(mon, 0), species, gender, wanted))


def test_cartridge_pages_match_site_order_and_shrink_after_withdrawals(tmp_path):
    db = Database(tmp_path / "corner.sqlite")
    desk = Exchange(db)
    rows = [(291, 19, 100, 2), (81, 291, 12, 3), (16, 19, 1, 1)] * 43
    _seed(db, rows)
    player = Player(desk, tmp_path, 200)
    with db.transaction() as con:
        con.execute("UPDATE offers SET created=50000 WHERE account=1")
    seen = []
    for page in range(1, 34):
        seen.extend(_read_page(desk, player, page, page, 33))
    assert [int.from_bytes(ticket, "big") for ticket, _ in seen] == [1, *range(129, 1, -1)]
    board = [item for n in range(1, 12) for item in listings.browse(db, {"page": str(n)}, None).rows]
    assert len(seen) == len(board) == len(rows)
    for (_, card), item in zip(seen, board, strict=True):
        species, gender, level, wanted, preference = CARD.unpack(card)
        assert (listings.NAMES[species], listings.GENDER_LABELS[gender], level, listings.NAMES[wanted]) == (
            item.offered, item.gender, item.level, item.wanted
        )
        assert preference == ANY
    with db.transaction() as con:
        con.execute("UPDATE offers SET state='returned', delivery=pokemon WHERE account>4")
    assert _read_page(desk, player, 33, 1, 1) == seen[:1] + seen[-3:]


def test_species_direction_and_gender_filters(tmp_path):
    db = Database(tmp_path / "corner.sqlite")
    _seed(db, [(122, 19, 10, 2), (291, 19, 7, 1), (19, 81, 20, 1),
               (29, 32, 9, 2), (32, 1, 15, 1), (81, 291, 80, 3)])
    assert len(listings.SPECIES) == 289 and "Egg" not in listings.SPECIES
    assert listings.overview(db)[1][0] == ("Rattata", 2)
    assert listings.browse(db, {"get": " mr MIME ", "give": "Ratt"}, None).total == 1
    result = listings.browse(db, {"give": "Rattata", "gender": "male"}, None)
    assert result.total == 1 and result.rows[0].offered == "Annihilape"
    assert listings.browse(db, {"get": "Nidoran"}, None).total == 2
    for name in ("Nidoran♀", "nidoran-f"):
        row = listings.browse(db, {"get": name}, None).rows[0]
        assert row.offered == "Nidoran♀" and row.preference == "Male"
    assert listings.browse(db, {"gender": "genderless"}, None).rows[0].wanted == "Annihilape"
    assert listings.browse(db, {"get": "Rattata"}, None).rows[0].preference == "Genderless"
    for invalid in ("Egg", "???", "missing", "0 OR 1=1"):
        assert not listings.browse(db, {"give": invalid}, None).rows


def test_paging_is_stable_even_for_simultaneous_listings(tmp_path):
    db = Database(tmp_path / "corner.sqlite")
    size = 2 * listings.PAGE_SIZE + 1
    _seed(db, [(16, 19, level, 1) for level in range(size, 0, -1)])
    levels = []
    for page in range(1, 4):
        board = listings.browse(db, {"sort": "high", "page": str(page), "give": "rat"}, None)
        assert board.page == page and board.total == size and board.pages == 3
        assert (board.first, board.last) == (len(levels) + 1, len(levels) + len(board.rows))
        levels.extend(r.level for r in board.rows)
    assert levels == list(range(size, 0, -1))
    assert listings.browse(db, {"sort": "low"}, None).rows[0].level == 1
    assert listings.browse(db, {"sort": "oldest", "page": "-4"}, None).rows[0].level == size
    assert listings.browse(db, {"sort": "invalid", "page": "1.2"}, None).rows[0].level == 1
    assert listings.browse(db, {"page": "99999"}, None).rows[0].level == size
