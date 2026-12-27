"""Exercise the trade state machine across reconnects, rollback and competing writes."""

import sqlite3
from concurrent.futures import ThreadPoolExecutor

import pytest

from netcode import accounts
from netcode.database import APPLICATION_ID, MIGRATIONS, Database
from netcode.exchange import (
    DEPOSITED,
    EMPTY,
    IDLE,
    LISTING,
    MATCHED,
    RECEIVED,
    RETURNED,
    STATUS,
    WAITING,
    WONDER_SECONDS,
    Exchange,
)
from netcode.models import User
from netcode.pokemon import (
    ANY,
    FEMALE,
    GENDERLESS,
    MALE,
    Pokemon,
    TradeError,
    TradeProfile,
    minimum_exp,
    summary,
)
from netcode.serialization import ALL_CHUNKS


def trainer(number, species=16, *, female=False, level=12):
    """Two party slots, with a distinct eligible second member."""
    user = User(number, otid=100 + number, party_count=2, uploaded_chunks=ALL_CHUNKS)
    user.name[:] = bytes([0x80 + number % 26]) + bytes([0x53]) * 10
    for slot, kind in enumerate((species, 25)):
        raw = bytearray(48)
        raw[0] = kind & 255
        raw[2:4] = bytes([33, 16])
        raw[6:8] = user.otid.to_bytes(2, "big")
        raw[8:11] = minimum_exp(kind, level).to_bytes(3, "big")
        raw[17:20] = bytes([number, 2, slot])
        raw[20:24] = bytes([0x21, 1 | ((kind >> 8) << 5) | (128 if female else 0), 35, 35])
        raw[26] = 111
        raw[31] = level
        raw[34:38] = bytes([0, 26, 0, 31])
        user.mons[slot * 48:(slot + 1) * 48] = raw
        user.nicknames[slot * 11:(slot + 1) * 11] = user.name
        user.ot_names[slot * 11:(slot + 1) * 11] = user.name[:8] + b"\x01\x02\x03"
    return user


def party_record(user, slot):
    return bytes(user.mons[slot * 48:slot * 48 + 48] + user.nicknames[slot * 11:slot * 11 + 11]
                 + user.ot_names[slot * 11:slot * 11 + 11])


def snapshot(user):
    logged_in = TradeProfile.login(user.otid, bytes(user.name[:8]))
    return logged_in.snapshot(bytes([user.party_count]) + b"".join(
        summary(party_record(user, i)) for i in range(user.party_count)
    ))


def remove(user):
    user.mons[:48] = user.mons[48:96]
    user.party_count = 1


class Player:
    def __init__(self, desk, root, number, species=16, female=False):
        with desk.database.transaction() as db:
            db.execute("INSERT INTO accounts(id, username, password_hash) VALUES (?, ?, 'test')",
                       (number, f"trainer{number}"))
        self.account = accounts.Account(number, 1)
        self.user = trainer(number, species, female=female)
        self.original = party_record(self.user, 0)
        self.tag = desk.signin(self.account, snapshot(self.user), EMPTY)
        assert desk.sync(*self.args, IDLE, EMPTY) == bytes(STATUS.size)

    @property
    def args(self):
        return self.account, self.tag, snapshot(self.user)

    def stage(self, desk, wanted=0, preference=ANY, target=EMPTY):
        self.ticket = desk.prepare(*self.args, EMPTY, 0, wanted, preference, target, party_record(self.user, 0))

    def activate(self, desk):
        remove(self.user)
        return desk.sync(*self.args, DEPOSITED, self.ticket)[0]

    def deposit(self, desk, *request):
        self.stage(desk, *request)
        return self.activate(desk)


@pytest.fixture
def desk(tmp_path):
    return Exchange(Database(tmp_path / "corner.sqlite"), clock=lambda: 100)


def test_migrations_preserve_accounts_and_refuse_unrelated_or_future_data(tmp_path):
    path = tmp_path / "older.sqlite"
    db = sqlite3.connect(path)
    db.execute(f"PRAGMA application_id={APPLICATION_ID}")
    db.execute("PRAGMA user_version=1")
    db.execute(MIGRATIONS[0][0])
    db.execute("INSERT INTO accounts(username,password_hash) VALUES ('old','test')")
    db.commit()
    db.close()
    Database(path)
    with Database(path).transaction() as db:
        assert db.execute("PRAGMA user_version").fetchone()[0] == len(MIGRATIONS)
        assert db.execute("SELECT id FROM accounts").fetchone()[0] == 1
        assert db.execute("SELECT count(*) FROM offers").fetchone()[0] == 0
        db.execute("PRAGMA user_version=999")
    with pytest.raises(ValueError):
        Database(path)
    other = tmp_path / "not-ours.sqlite"
    db = sqlite3.connect(other)
    db.execute("CREATE TABLE unrelated (id INTEGER)")
    db.close()
    with pytest.raises(ValueError):
        Database(other)


def test_account_rotation_and_revocation_preserve_the_deposit(desk, tmp_path):
    a = Player(desk, tmp_path, 1)
    a.deposit(desk)
    accounts.revoke(desk.database, 1, disable=True)
    with pytest.raises(PermissionError):
        desk.sync(*a.args, DEPOSITED, a.ticket)
    with desk.database.transaction() as db:
        db.execute("UPDATE accounts SET enabled=1 WHERE id=1")
    new = accounts.Account(1, 2)
    assert desk.sync(new, a.tag, snapshot(a.user), DEPOSITED, a.ticket)[0] == WAITING
    with pytest.raises(PermissionError):
        desk.sync(*a.args, DEPOSITED, a.ticket)


def test_recovery_at_every_boundary(desk, tmp_path):
    a, b = Player(desk, tmp_path, 1), Player(desk, tmp_path, 2, 19)
    assert desk.signin(a.account, snapshot(a.user), EMPTY) == a.args[1]  # first reply lost
    a.stage(desk)
    with pytest.raises(TradeError, match="STALE_TICKET"):
        desk.sync(*a.args, DEPOSITED, a.ticket)  # still in party
    with pytest.raises(TradeError, match="BUSY"):
        a.stage(desk)
    assert desk.draw() == 0
    assert desk.sync(*a.args, IDLE, EMPTY) == bytes(STATUS.size)  # aborted local save
    a.stage(desk)
    remove(a.user)
    desk = Exchange(Database(desk.database.path), clock=lambda: 105)
    assert desk.sync(*a.args, DEPOSITED, a.ticket)[0] == WAITING
    assert desk.sync(*a.args, DEPOSITED, a.ticket)[0] == WAITING
    assert b.deposit(desk) == WAITING
    assert desk.draw() == 0
    desk = Exchange(Database(desk.database.path), clock=lambda: 105 + WONDER_SECONDS)
    assert desk.draw() == 1 and desk.draw() == 0
    with pytest.raises(TradeError, match="OFFER_GONE"):
        desk.collect(*a.args, a.ticket, 1)  # withdraw raced a match
    with pytest.raises(TradeError, match="STALE_TICKET"):
        desk.sync(*a.args, RECEIVED, a.ticket)  # never fetched
    first = desk.collect(*a.args, a.ticket, 0)
    assert first == bytes([MATCHED]) + b.original
    desk = Exchange(Database(desk.database.path))
    assert desk.collect(*a.args, a.ticket, 0) == first
    for _ in range(2):
        assert desk.sync(*a.args, RECEIVED, a.ticket) == bytes(STATUS.size)
    with pytest.raises(TradeError, match="STALE_TICKET"):
        desk.collect(*a.args, a.ticket, 0)
    with pytest.raises(TradeError, match="STALE_TICKET"):
        desk.sync(*a.args, IDLE, EMPTY)
    assert desk.collect(*b.args, b.ticket, 0) == bytes([MATCHED]) + a.original
    assert desk.sync(*b.args, RECEIVED, b.ticket) == bytes(STATUS.size)


def test_owner_and_full_party_checks(desk, tmp_path):
    a, b = Player(desk, tmp_path, 1), Player(desk, tmp_path, 2)
    a.deposit(desk)
    with pytest.raises(TradeError, match="WRONG_SAVE"):
        desk.signin(a.account, snapshot(b.user), EMPTY)
    with pytest.raises(TradeError, match="WRONG_SAVE"):
        desk.signin(a.account, snapshot(a.user), EMPTY)
    with pytest.raises(TradeError, match="WRONG_SAVE"):
        desk.signin(a.account, snapshot(a.user), b.args[1])
    with pytest.raises(TradeError, match="STALE_TICKET"):
        desk.collect(*b.args, a.ticket, 1)
    a.user.party_count = 6
    with pytest.raises(TradeError, match="NO_SPACE"):
        desk.collect(*a.args, a.ticket, 1)
    a.user.party_count = 1
    assert desk.sync(*a.args, DEPOSITED, a.ticket)[0] == WAITING
    assert desk.collect(*a.args, a.ticket, 1) == bytes([RETURNED]) + a.original
    assert desk.collect(*a.args, a.ticket, 0) == bytes([RETURNED]) + a.original


def test_gts_preferences_browse_and_competing_responses(desk, tmp_path):
    a = Player(desk, tmp_path, 1)
    b = Player(desk, tmp_path, 2, 19)
    c = Player(desk, tmp_path, 3, 19, True)
    d = Player(desk, tmp_path, 4, 19, True)
    assert a.deposit(desk, 19, FEMALE) == WAITING
    assert desk.search(*a.args, 16, ANY, EMPTY) == bytes(LISTING.size)
    assert desk.search(*b.args, 16, FEMALE, EMPTY) == bytes(LISTING.size)
    assert desk.search(*b.args, 16, MALE, EMPTY)[:8] == a.ticket
    with pytest.raises(TradeError, match="OFFER_GONE"):
        b.stage(desk, 16, ANY, a.ticket)
    assert b.deposit(desk, 16) == WAITING
    for p in (c, d):
        p.stage(desk, 16, ANY, a.ticket)
    with ThreadPoolExecutor(max_workers=2) as pool:
        results = list(pool.map(lambda p: p.activate(desk), (c, d)))
    assert sorted(results) == [MATCHED, RETURNED]
    assert desk.sync(*a.args, DEPOSITED, a.ticket)[0] == MATCHED
    assert desk.sync(*b.args, DEPOSITED, b.ticket)[0] == WAITING
    for player, result in zip((c, d), results):
        expected = a.original if result == MATCHED else player.original
        assert desk.collect(*player.args, player.ticket, 0)[1:] == expected
    assert desk.search(*b.args, 16, ANY, EMPTY) == bytes(LISTING.size)


def test_reciprocal_extended_species_and_odd_wonder_pool(desk, tmp_path):
    a = Player(desk, tmp_path, 1, 291)
    b = Player(desk, tmp_path, 2, 81)
    assert a.deposit(desk, 81) == WAITING
    assert b.deposit(desk, 291) == MATCHED
    assert Pokemon.parse(b.original).gender == GENDERLESS
    assert desk.collect(*b.args, b.ticket, 0)[1:] == a.original
    players = [Player(desk, tmp_path, n) for n in range(3, 10)]
    for p in players:
        assert p.deposit(desk) == WAITING
    later = Exchange(desk.database, clock=lambda: 1000)
    with ThreadPoolExecutor(max_workers=4) as pool:
        assert sum(pool.map(lambda _: later.draw(), range(4))) == 3
    seen = set()
    for p in players:
        if later.sync(*p.args, DEPOSITED, p.ticket)[0] == WAITING:
            continue
        payload = later.collect(*p.args, p.ticket, 0)[1:]
        assert payload != p.original and payload not in seen
        seen.add(payload)
    assert len(seen) == 6


@pytest.mark.parametrize("index,value", [
    (0, 0), (0, 255), (1, 7), (2, 255), (2, 16), (8, 255), (20, 31), (20, 1), (21, 65),
    (21, 31), (31, 0), (31, 101), (34, 3), (48, 3), (59, 0), (66, 1),
])
def test_reject_unsafe_or_inconsistent_party_data(index, value):
    raw = bytearray(party_record(trainer(1), 0))
    if index == 66:
        raw[59:67] = bytes([0x80]) * 8
    raw[index] = value
    with pytest.raises(TradeError):
        Pokemon.parse(bytes(raw))


def test_egg_only_reserve_last_fit_member_and_event_pichu(desk, tmp_path):
    a = Player(desk, tmp_path, 1)
    a.user.mons[48 + 21] |= 0x40
    with pytest.raises(TradeError):
        a.stage(desk)
    a.user.mons[48 + 21] = 1
    a.user.mons[48 + 34:48 + 36] = bytes(2)
    with pytest.raises(TradeError):
        a.stage(desk)
    a.user.party_count = 1
    with pytest.raises(TradeError):
        a.stage(desk)
    pichu = trainer(4, 172)
    pichu.mons[21] = 2
    with pytest.raises(TradeError):
        Pokemon.parse(party_record(pichu, 0))


def test_reject_indistinguishable_twins_before_removing_either(desk, tmp_path):
    a = Player(desk, tmp_path, 1)
    a.user.mons[48:96] = a.user.mons[:48]
    with pytest.raises(TradeError, match="UNTRADEABLE"):
        a.stage(desk)
    with desk.database.transaction(write=False) as db:
        assert db.execute("SELECT count(*) FROM offers").fetchone()[0] == 0
