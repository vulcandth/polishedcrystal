"""Play a direct trade using keys supplied by the same forms a phone sees."""

import re

import pytest
from argon2 import PasswordHasher

from netcode import accounts, portal
from netcode.database import Database
from netcode.exchange import DEPOSIT, DEPOSITED, EMPTY
from netcode.secure import Action
from netcode.species import NAMES
from netcode.tests.server_helpers import _connect_client
from netcode.tests.test_exchange import party_record, remove, trainer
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
    with direct(db) as (settings, _), _connect_client(settings)[0] as sock:
        game = Game(sock, secret)
        user = trainer(1)
        _, device = game.login(user)
        game.sync(user)
        after = mira.get("/status").json
        assert after["paired"] and not after["expires"] and before["version"] != after["version"]
        assert b"Teala" in mira.get("/").data
        ticket = game.exchange(Action.DEPOSIT, DEPOSIT.pack(0, 19, 0, EMPTY) + party_record(user, 0))
        assert mira.get("/status").json["state"] == "staged"
        remove(user)
        game.sync(user, DEPOSITED, ticket)
        status = mira.get("/status")
        assert status.json["state"] == "waiting" and status.json["mode"] == "GTS"
        assert status.json["offered"].startswith("Pidgey") and status.json["wanted"] == "Rattata"
        assert b"Pidgey" in mira.get("/").data and b"Pidgey" not in other.get("/").data
        assert other.get("/status").json["state"] == "idle"
        for private in secret, device, ticket:
            assert private.hex() not in status.get_data(as_text=True).lower()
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
