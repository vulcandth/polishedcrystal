"""Polished Online community and account site for a shared Trade Corner database."""

from __future__ import annotations

import argparse
import hashlib
import re
import secrets
import sqlite3
import time
from collections.abc import Sequence
from datetime import timedelta
from pathlib import Path

from argon2 import PasswordHasher
from argon2.exceptions import VerificationError
from flask import (
    Flask,
    abort,
    g,
    jsonify,
    redirect,
    render_template,
    request,
    session,
    url_for,
)
from flask_wtf.csrf import CSRFError, CSRFProtect

from . import accounts, activity, listings
from .constants import MAX_USERS
from .database import Database
from .pagination import PAGE_SIZE, page_window
from .pokemon import TradeError

# Leave room for an Activity connection and a second HTTP request per
# player. Browser connections never reserve a slot on the game server.
WEB_SERVER_OPTIONS = {"threads": 4, "connection_limit": 2 * MAX_USERS, "max_request_body_size": 4096}
USERNAME = re.compile(r"[A-Za-z0-9_-]{3,24}")
PASSWORD_MIN = 15
PASSWORD_MAX = 128
STATES = {
    "idle": ("No deposit", "Choose Online Wonder for a surprise or Trade Corner GTS to request a Pokémon."),
    "staged": ("Check your save", "Return to Teala with your latest save to finish the deposit."),
    "waiting": ("Waiting for a match", "You can go offline. Return to Teala to check on your Pokémon or take it back."),
    "matched": ("Ready for pickup", "Make room in your party, then return to Teala and press A to collect."),
    "returned": ("Ready to return", "Teala has your original Pokémon. Make room in your party and press A to collect."),
}


def _species(number: int) -> str:
    from .species import NAMES
    return NAMES[number]


def _label(species: int, gender: int) -> str:
    name = _species(species)
    suffix = ("", "♂", "♀", "")[gender]
    return name if name.endswith(suffix) else f"{name} {suffix}"


def _dashboard(database: Database, number: int) -> dict:
    now = int(time.time())
    with database.transaction(write=False) as db:
        device = db.execute("SELECT linked FROM devices WHERE account=?", (number,)).fetchone()
        pairing = db.execute("SELECT handle, expires FROM pairing_codes WHERE account=? AND expires>?",
                             (number, now)).fetchone()
        offer = db.execute("SELECT * FROM offers WHERE account=?", (number,)).fetchone()
    state = offer["state"] if offer else "idle"
    title, hint = STATES[state]
    # A GTS Search collects on this connection. A saved receipt can
    # briefly appear here during the animation, or after a disconnect.
    if offer and offer["target"] is not None:
        if state == "matched":
            title = "Offer accepted"
            hint = "Finish the trade in your game. If interrupted, return to Teala with your latest save."
        elif state == "returned":
            title = "Offer changed"
            hint = "Your Pokémon is being returned. If interrupted, return to Teala with your latest save."
    # A status change triggers a refresh. Keep handles, receipts, raw party
    # bytes and the identity of the other trainer out of the browser.
    version = hashlib.sha256()
    if device:
        version.update(str(device["linked"]).encode())
    if pairing:
        version.update(pairing["handle"])
    view = {
        "paired": bool(device),
        "expires": pairing["expires"] if pairing else None,
        "state": state,
        "title": title,
        "hint": hint,
    }
    if offer:
        version.update(offer["ticket"] + state.encode())
        wanted = offer["wanted"]
        view.update(
            mode="GTS" if wanted else "Wonder Trade",
            offered=_label(offer["species"], offer["gender"]),
            level=offer["pokemon"][31],
            wanted=_label(wanted, offer["preference"]) if wanted else "A surprise!",
        )
    view["version"] = version.hexdigest()[:24]
    return view


def create_app(database: Database | str | Path, *, public_host: str | None = None) -> Flask:
    database = database if isinstance(database, Database) else Database(database)
    if public_host and not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9.-]*", public_host):
        raise ValueError("use a bare public hostname")
    app = Flask(__name__)
    app.config.update(
        SECRET_KEY=secrets.token_bytes(32),  # invalidate browser sessions on restart
        SESSION_COOKIE_NAME="__Host-po" if public_host else "po-local",
        SESSION_COOKIE_SECURE=bool(public_host), SESSION_COOKIE_HTTPONLY=True,
        SESSION_COOKIE_SAMESITE="Strict", PERMANENT_SESSION_LIFETIME=timedelta(hours=8),
        SESSION_REFRESH_EACH_REQUEST=False, MAX_CONTENT_LENGTH=4096,
        TRUSTED_HOSTS=[public_host] if public_host else ["localhost", "127.0.0.1"],
    )
    CSRFProtect(app)
    passwords = PasswordHasher()
    dummy = passwords.hash(secrets.token_urlsafe(32))

    @app.before_request
    def load_context():
        if public_host and not request.is_secure:
            abort(400)
        g.user = None
        show_activity = request.endpoint == "activity_page"
        signed = "uid" in session
        if request.endpoint == "static" or not (signed or show_activity):
            return
        # Every live refresh still checks account access. Use the same
        # short read transaction for the public counts and release it
        # before reading the game roster or rendering the page.
        with database.transaction(write=False) as db:
            if signed:
                g.user = db.execute("""SELECT id, username FROM accounts
                                       WHERE id=? AND web_revision=? AND enabled=1""",
                                    (session["uid"], session.get("revision"))).fetchone()
                if g.user is None:
                    session.clear()
            if show_activity:
                g.demand = listings.demand(db)

    @app.after_request
    def headers(response):
        response.headers["Cache-Control"] = "private, no-store"
        response.headers["Referrer-Policy"] = "same-origin"
        response.headers["X-Content-Type-Options"] = "nosniff"
        response.headers["X-Frame-Options"] = "DENY"
        response.headers["Content-Security-Policy"] = (
            "default-src 'self'; frame-ancestors 'none'; base-uri 'none'; "
            "form-action 'self'; object-src 'none'"
        )
        if public_host:
            response.headers["Strict-Transport-Security"] = "max-age=31536000"
        return response

    @app.errorhandler(CSRFError)
    def expired(_):
        return render_template("expired.html"), 400

    @app.get("/")
    def index():
        if g.user is None:
            return login_page(False)
        return dashboard()

    def login_page(register: bool, **kw):
        if register:
            return render_template("login.html", register=True, **kw)
        total, _ = listings.overview(database)
        sample = activity.read(database)
        online = sample.online if sample else None
        return render_template("login.html", register=False, total=total, online=online, **kw)

    def community_page(name, **context):
        # Refresh only the live region. Filters and keyboard focus stay in place.
        template = f"_{name}.html" if request.headers.get("X-Update") == "live" else f"{name}.html"
        return render_template(template, **context)

    @app.get("/gts")
    def gts():
        page = listings.browse(database, request.args, g.user["id"] if g.user else None)
        return community_page("gts", board=page, species=listings.SPECIES, orders=listings.ORDERS)

    @app.get("/activity")
    def activity_page():
        total, wanted = g.demand
        sample = activity.read(database)
        # Guest templates receive counts only. Never send a hidden roster.
        live = None
        if sample:
            page, pages, offset = page_window(len(sample.available), request.args.get("page", "1"))
            live = {
                "online": sample.online,
                "battles": sample.battles,
                "trades": sample.trades,
                "available": len(sample.available),
                "page": page,
                "pages": pages,
                "roster": sample.available[offset:offset + PAGE_SIZE] if g.user else (),
            }
        return community_page("activity", live=live, total=total, wanted=wanted)

    @app.get("/register")
    def register():
        if g.user:
            return redirect(url_for("index"))
        return login_page(True)

    @app.post("/login")
    @app.post("/register")
    def authenticate():
        if g.user:
            return redirect(url_for("index"), 303)
        signup = request.path == "/register"
        username = request.form.get("username", "").strip()
        password = request.form.get("password", "")

        def failed(message, status=400):
            return login_page(signup, error=message, username=username[:24]), status

        addr = request.remote_addr or "unknown"
        if not accounts.allowed(database, f"web/{addr}", 16, 60):
            return failed("Too many attempts. Wait a minute and try again.", 429)
        if not USERNAME.fullmatch(username) or not PASSWORD_MIN <= len(password) <= PASSWORD_MAX:
            return failed("Check your username and password length.")
        if signup:
            if not accounts.allowed(database, f"signup/{addr}", 5, 3600):
                return failed("Too many sign-ups. Try again later.", 429)
            encoded = passwords.hash(password)
            try:
                with database.transaction() as db:
                    row = db.execute("INSERT INTO accounts(username,password_hash) VALUES (?,?)",
                                     (username, encoded))
                    number, revision = row.lastrowid, 1
            except sqlite3.IntegrityError:
                return failed("That username is unavailable. Choose another.", 409)
        else:
            with database.transaction(write=False) as db:
                user = db.execute("""SELECT id, password_hash, web_revision FROM accounts
                                     WHERE username=? AND enabled=1""", (username,)).fetchone()
            encoded = user["password_hash"] if user else dummy
            try:
                passwords.verify(encoded, password)
            except VerificationError:
                return failed("Username or password was incorrect.", 401)
            if not user:
                return failed("Username or password was incorrect.", 401)
            number, revision = user["id"], user["web_revision"]
            if passwords.check_needs_rehash(encoded):
                updated = passwords.hash(password)
                with database.transaction() as db:
                    db.execute("UPDATE accounts SET password_hash=? WHERE id=? AND password_hash=?",
                               (updated, number, encoded))
        session.clear()
        session.update(uid=number, revision=revision)
        session.permanent = True
        return redirect(url_for("index"), 303)

    def owner():
        if g.user is None:
            abort(401)
        return g.user["id"]

    def dashboard(**kw):
        info = _dashboard(database, owner())
        return render_template("dashboard.html", info=info, lifetime=accounts.PAIR_SECONDS, **kw)

    @app.get("/status")
    def status():
        return jsonify(_dashboard(database, owner()))

    @app.post("/pair")
    def issue():
        try:
            code = accounts.issue_code(database, owner())
        except TradeError:
            return dashboard(error="Please wait a minute before getting another key."), 429
        except PermissionError:
            abort(401)
        # The code exists in this response only. No query string, cookie or flash message.
        return dashboard(groups=[code[i:i + 8] for i in range(0, 32, 8)])

    @app.post("/revoke")
    def revoke():
        if request.form.get("confirm") != "yes":
            abort(400)
        accounts.revoke(database, owner())
        return redirect(url_for("index"), 303)

    @app.post("/sign-out")
    def sign_out():
        with database.transaction() as db:
            db.execute("UPDATE accounts SET web_revision=web_revision+1 WHERE id=?", (owner(),))
        session.clear()
        return redirect(url_for("index"), 303)

    return app


def main(argv: Sequence[str] | None = None) -> int:
    from waitress import serve

    parser = argparse.ArgumentParser(description="Run the Polished Online account site on loopback")
    parser.add_argument("--database", required=True)
    parser.add_argument("--port", type=int, default=57411)
    parser.add_argument("--public-host", help="HTTPS hostname behind a local TLS reverse proxy")
    args = parser.parse_args(argv)
    app = create_app(args.database, public_host=args.public_host)
    options: dict[str, object] = {}
    if args.public_host:
        options.update(url_scheme="https", trusted_proxy="127.0.0.1",
                       trusted_proxy_headers={"x-forwarded-for"}, trusted_proxy_count=1)
    serve(app, host="127.0.0.1", port=args.port, **WEB_SERVER_OPTIONS, **options)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
