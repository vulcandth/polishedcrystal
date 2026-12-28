"""Play a direct trade using keys supplied by the same forms a phone sees."""

import re

import pytest
from argon2 import PasswordHasher

from netcode import accounts, activity, portal
from netcode.constants import Error
from netcode.database import Database
from netcode.exchange import (
    BROWSE,
    COLLECT,
    DEPOSIT,
    DEPOSITED,
    EMPTY,
    LISTING,
    MATCHED,
    PAGE_HEADER,
    RECEIVED,
    RETURNED,
    SEARCH,
    WAITING,
    Exchange,
)
from netcode.pokemon import ANY
from netcode.secure import Action
from netcode.species import NAMES
from netcode.tests.server_helpers import _connect_client
from netcode.tests.test_exchange import Player, party_record, remove, trainer
from netcode.tests.test_pairing import Game, direct

PASSPHRASE = "some test-only words for this account"


@pytest.fixture
def site(tmp_path, monkeypatch):
    # Same Argon2id code, tiny test-only cost to keep CI fast.
    monkeypatch.setattr(portal, "PasswordHasher",
                        lambda: PasswordHasher(time_cost=1, memory_cost=1024, parallelism=1))
    db = Database(tmp_path / "corner.sqlite")
    app = portal.create_app(db)
    app.testing = True
    return db, app


def post(client, route, **data):
    page = client.get("/")
    token = re.search(rb'name="csrf_token" value="([^"]+)"', page.data)
    return client.post(route, data=dict(csrf_token=token[1].decode(), **data))


def register(client, username="Mira"):
    result = post(client, "/register", username=username, password=PASSPHRASE)
    assert result.status_code == 303 and result.location == "/"


def issue(client):
    result = post(client, "/pair")
    groups = re.findall(rb"<code>([A-F0-9]{8})</code>", result.data)
    assert result.status_code == 200 and len(groups) == 4
    assert b"Online Wonder" in result.data and b"Trade Corner GTS" in result.data
    return bytes.fromhex(b"".join(groups).decode())


@pytest.mark.parametrize("outcome", [MATCHED, RETURNED], ids=["accepted", "taken-during-save"])
@pytest.mark.parametrize("source", [Action.SEARCH, Action.BROWSE], ids=["search", "browse"])
def test_accept_listing_in_one_visit_while_owner_is_offline(site, tmp_path, outcome, source):
    db, app = site
    browser = app.test_client()
    register(browser)
    desk = Exchange(db)
    owner = Player(desk, tmp_path, 2, 16)
    assert owner.deposit(desk, 19) == WAITING
    user = trainer(1, 19)
    outgoing = party_record(user, 0)

    with direct(db) as (settings, _), _connect_client(settings)[0] as sock:
        game = Game(sock, issue(browser))
        tag, device = game.login(user)
        assert game.sync(user) == bytes(8)
        if source == Action.BROWSE:
            page = game.exchange(source, BROWSE.pack(1))
            assert PAGE_HEADER.unpack_from(page) == (1, 1, 1)
            target, _ = LISTING.unpack_from(page, PAGE_HEADER.size)
        else:
            listing = game.exchange(source, SEARCH.pack(16, ANY, EMPTY))
            target, _ = LISTING.unpack(listing)
        assert target == owner.ticket
        ticket = game.exchange(Action.DEPOSIT, DEPOSIT.pack(0, 16, ANY, target) + outgoing)
        remove(user)
        if outcome == RETURNED:
            # A second responder finishes saving before the first one.
            other = Player(desk, tmp_path, 3, 19)
            assert other.deposit(desk, 16, ANY, target) == MATCHED
            incoming, owner_delivery = outgoing, other.original
            title = b"Offer changed"
        else:
            incoming, owner_delivery = owner.original, outgoing
            title = b"Offer accepted"
        assert game.sync(user, DEPOSITED, ticket)[0] == outcome

        # Both steps run on the same authenticated connection.
        delivery = game.exchange(Action.COLLECT, COLLECT.pack(ticket, 0))
        assert delivery == bytes([outcome]) + incoming
        page = browser.get("/").data
        assert title in page and b"Ready for pickup" not in page
        user.mons[48:96] = incoming[:48]
        user.party_count = 2
        assert game.sync(user, RECEIVED, ticket) == bytes(8)
        assert b"No deposit" in browser.get("/").data

    # A cold start can repeat the last acknowledgment without a second pickup.
    with direct(Database(db.path)) as (settings, _), _connect_client(settings)[0] as sock:
        game = Game(sock, device, 1)
        game.login(user, tag)
        assert game.sync(user, RECEIVED, ticket) == bytes(8)
        game.exchange(Action.COLLECT, COLLECT.pack(ticket, 0), Error.STALE_TICKET)

    assert desk.sync(*owner.args, DEPOSITED, owner.ticket)[0] == MATCHED
    assert desk.collect(*owner.args, owner.ticket, 0) == bytes([MATCHED]) + owner_delivery


@pytest.mark.parametrize("body", [b"", b"\x01", BROWSE.pack(0), BROWSE.pack(1) + b"extra"])
def test_invalid_browse_request_leaves_no_deposit(site, body):
    db, app = site
    browser = app.test_client()
    register(browser)
    user = trainer(1)
    with direct(db) as (settings, _), _connect_client(settings)[0] as sock:
        game = Game(sock, issue(browser))
        game.login(user)
        game.sync(user)
        game.exchange(Action.BROWSE, body, Error.BAD_INFO)
    assert browser.get("/status").json["state"] == "idle"


def test_signup_signin_signout_and_disable(site):
    db, app = site
    browser = app.test_client()
    assert browser.get("/status").status_code == 401
    assert browser.post("/register").status_code == 400
    assert post(browser, "/pair").status_code == 401
    assert post(browser, "/register", username="x", password="short").status_code == 400
    register(browser)
    with db.transaction(write=False) as con:
        hashed = con.execute("SELECT password_hash FROM accounts").fetchone()[0]
    assert hashed.startswith("$argon2id$") and PasswordHasher().verify(hashed, PASSPHRASE)
    assert browser.post("/pair").status_code == 400
    assert browser.post("/revoke", data={"confirm": "yes"}).status_code == 400
    assert post(browser, "/revoke").status_code == 400
    old = browser.get_cookie("po-local").value
    assert post(browser, "/sign-out").status_code == 303
    browser.set_cookie("po-local", old)
    assert browser.get("/status").status_code == 401
    assert post(browser, "/register", username="MIRA", password=PASSPHRASE).status_code == 409
    assert post(browser, "/login", username="Mira", password="an incorrect phrase").status_code == 401
    assert post(browser, "/login", username="MIRA", password=PASSPHRASE).status_code == 303
    accounts.revoke(db, 1, disable=True)
    assert browser.get("/status").status_code == 401
    assert post(browser, "/login", username="Mira", password=PASSPHRASE).status_code == 401


def test_host_cookies_and_headers(site):
    db, app = site
    assert app.test_client().get("/", base_url="http://other.invalid").status_code == 400
    public = portal.create_app(db, public_host="trade.example.org").test_client()
    assert public.get("/", base_url="http://trade.example.org").status_code == 400
    result = public.get("/", base_url="https://trade.example.org")
    assert result.status_code == 200
    assert "no-store" in result.headers["Cache-Control"]
    assert "frame-ancestors 'none'" in result.headers["Content-Security-Policy"]
    assert "Strict-Transport-Security" in result.headers
    cookie = result.headers["Set-Cookie"]
    for part in ("__Host-po", "Secure", "HttpOnly", "SameSite=Strict", "Path=/"):
        assert part in cookie


def test_website_to_cartridge_to_website(site):
    db, app = site
    mira, other = app.test_client(), app.test_client()
    register(mira)
    register(other, "Quinn")
    assert mira.get("/status").json["state"] == "idle"
    directions = mira.get("/").data
    assert b"Teala" in directions and b"first floor" in directions and b"Goldenrod" in directions
    assert b"upstairs" not in directions
    secret = issue(mira)
    code = secret.hex().upper()
    with mira.session_transaction() as session:
        assert code not in repr(session)
    assert b"<code>" not in mira.get("/").data and not other.get("/status").json["expires"]
    before = mira.get("/status").json
    assert before["expires"] and not before["paired"]
    guest = app.test_client()
    with direct(db) as (settings, state), _connect_client(settings)[0] as sock:
        game = Game(sock, secret)
        user = trainer(1)
        _, device = game.login(user)
        game.sync(user)
        after = mira.get("/status").json
        assert after["paired"] and not after["expires"] and before["version"] != after["version"]
        assert b"Teala" in mira.get("/").data
        ticket = game.exchange(Action.DEPOSIT, DEPOSIT.pack(0, 19, 0, EMPTY) + party_record(user, 0))
        assert mira.get("/status").json["state"] == "staged"
        assert activity.snapshot(state) == activity.Activity(1, 0, 0, ())
        assert b"No open listings" in guest.get("/gts").data
        remove(user)
        game.sync(user, DEPOSITED, ticket)
        status = mira.get("/status")
        assert status.json["state"] == "waiting" and status.json["mode"] == "GTS"
        assert status.json["offered"].startswith("Pidgey") and status.json["wanted"] == "Rattata"
        assert b"Pidgey" in mira.get("/").data and b"Pidgey" not in other.get("/").data
        assert other.get("/status").json["state"] == "idle"
        # Signed-out users get the card but never the account, owner badge or receipt.
        assert b"Your listing" in mira.get("/gts").data
        assert b"Your listing" not in other.get("/gts").data
        for headers in ({}, {"X-Update": "live"}):
            response = guest.get("/gts", headers=headers)
            assert response.status_code == 200 and "no-store" in response.headers["Cache-Control"]
            assert b"1 listing" in response.data and b"Lv. 12" in response.data
            assert b"Your listing" not in response.data
            assert b"Mira" not in response.data and b"Quinn" not in response.data
            assert b"Get pairing key" not in response.data and b"<code>" not in response.data
            for private in secret, device, ticket:
                assert private.hex() not in status.get_data(as_text=True).lower()
                assert private.hex() not in response.get_data(as_text=True).lower()
        assert guest.post("/gts").status_code == 405
        assert guest.get("/status").status_code == 401
        assert post(mira, "/revoke", confirm="yes").status_code == 303
        assert not mira.get("/status").json["paired"]
        assert mira.get("/status").json["state"] == "waiting"
        assert post(mira, "/collect").status_code == 404


def test_rate_limited_and_no_cache(site):
    _, app = site
    browser = app.test_client()
    register(browser)
    for _ in range(5):
        issue(browser)
    response = post(browser, "/pair")
    assert response.status_code == 429 and b"<code>" not in response.data
    assert "no-store" in response.headers["Cache-Control"]


def test_species_labels_match_branch():
    from pathlib import Path

    table = Path(__file__).resolve().parents[2] / "data/pokemon/names.asm"
    if table.exists():  # installed-package tests also run without a source tree
        names = re.findall(r'rawchar "([^"]+)"', table.read_text(encoding="utf-8"))
        assert tuple(x.rstrip("@") for x in names) == NAMES
    assert len(NAMES) == 292


def test_private_roster_requires_a_current_session(site):
    db, app = site
    guest, signed = app.test_client(), app.test_client()
    register(signed)
    assert b"No signal" in guest.get("/activity").data
    activity.publish(db, activity.Activity(7, 1, 1, ("Rowan", "A&B")))
    for headers in ({}, {"X-Update": "live"}):
        public = guest.get("/activity", headers=headers)
        assert public.status_code == 200 and b"2 available" in public.data
        assert b"Rowan" not in public.data and b"roster" not in public.data
        assert b"Rowan" not in guest.get("/").data
        private = signed.get("/activity", headers=headers)
        assert b"Rowan" in private.data and b"A&amp;B" in private.data
        assert "no-store" in private.headers["Cache-Control"]
        assert b"Mira" not in private.data and b"pairing key" not in private.data
    accounts.revoke(db, 1, disable=True)
    assert b"Rowan" not in signed.get("/activity", headers={"X-Update": "live"}).data
    assert b"Rowan" not in signed.get("/activity").data


def test_public_search_is_read_only_and_escapes_input(site):
    db, app = site
    guest = app.test_client()
    page = guest.get("/gts", query_string={"get": '"><script>foo</script>', "sort": "bad"})
    assert b"No matching" in page.data and b"<script>foo" not in page.data
    assert b"&lt;script&gt;" in page.data
    assert b"Pair your save" not in page.data
    assert guest.get("/activity").status_code == 200
    with db.transaction(write=False) as con:
        assert con.execute("SELECT count(*) FROM accounts").fetchone()[0] == 0
        assert con.execute("SELECT count(*) FROM offers").fetchone()[0] == 0


def test_only_signed_in_viewers_can_page_public_trainers(site):
    db, app = site
    guest, signed = app.test_client(), app.test_client()
    register(signed)
    names = tuple(f"User{i:03}" for i in range(1, 129))
    activity.publish(db, activity.Activity(128, 0, 0, names))
    for headers in ({}, {"X-Update": "live"}):
        public = guest.get("/activity?page=2", headers=headers).data
        assert b"128 available" in public and b"Trainer pages" not in public
        assert not re.findall(rb"User\d{3}", public)
        found = []
        for n in range(1, 12):
            response = signed.get(f"/activity?page={n}", headers=headers)
            assert response.status_code == 200
            assert f"Page {n} of 11".encode() in response.data
            assert (b'rel="prev"' in response.data) == (n > 1)
            assert (b'rel="next"' in response.data) == (n < 11)
            assert b'id="public-lobby"' in response.data
            assert b"#public-lobby" in response.data
            group = re.findall(r"User\d{3}", response.get_data(as_text=True))
            assert len(group) == (12 if n < 11 else 8)
            found.extend(group)
        assert tuple(found) == names
    activity.publish(db, activity.Activity(13, 0, 0, names[:13]))
    last = signed.get("/activity?page=11", headers={"X-Update": "live"}).data
    assert b"Page 2 of 2" in last and b"User013" in last and b"User012" not in last
    for invalid in ("-3", "unknown", "0"):
        assert b"Page 1 of 2" in signed.get(f"/activity?page={invalid}").data
    activity.publish(db, activity.Activity(0, 0, 0, ()))
    assert b"Trainer pages" not in signed.get("/activity?page=11").data


def test_expired_session_loses_the_roster_on_the_next_page_refresh(site):
    db, app = site
    signed = app.test_client()
    register(signed)
    names = tuple(f"User{i:03}" for i in range(1, 14))
    activity.publish(db, activity.Activity(13, 0, 0, names))
    assert b"User013" in signed.get("/activity?page=2").data
    with db.transaction() as con:
        con.execute("UPDATE accounts SET web_revision=web_revision+1")
    stale = signed.get("/activity?page=2", headers={"X-Update": "live"}).data
    assert b"13 available" in stale and b"Trainer pages" not in stale and b"User013" not in stale
