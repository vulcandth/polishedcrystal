"""Exercise a private loopback server with a full lobby of real TCP clients."""

from __future__ import annotations

import argparse
import logging
import re
import socket
from concurrent.futures import ThreadPoolExecutor
from contextlib import ExitStack
from http.client import HTTPConnection
from pathlib import Path
from statistics import median, quantiles
from tempfile import TemporaryDirectory
from threading import Barrier, Thread
from time import perf_counter, sleep

from netcode import activity
from netcode.constants import (
    MAX_USERS,
    ROSTER_PAGE_SIZE,
    TRAINER_CARD_SIZE,
    Command,
    Lobby,
    Reply,
    Signal,
)
from netcode.database import Database
from netcode.settings import Settings
from netcode.state import ServerState
from netcode.tests.server_helpers import _send_and_receive as send
from netcode.tests.server_helpers import _start_server, _upload_profile
from netcode.tests.test_exchange import trainer


def _report(name: str, timings: list[float]) -> None:
    percentiles = quantiles(timings, n=100, method="inclusive")
    slow = sum(ms >= 1000 for ms in timings)
    print(
        f"{name} · {len(timings):,} samples · median {median(timings):.1f} ms · "
        f"p95 {percentiles[94]:.1f} ms · p99 {percentiles[98]:.1f} ms · "
        f"max {max(timings):.1f} ms · {slow} at least 1 s"
    )


def _label(uid: int) -> bytes:
    return bytes([0x94, *(0xe0 + int(c) for c in f"{uid:03}")])  # U001 ... U128


def _profile(sock: socket.socket, uid: int) -> None:
    profile = trainer(uid)
    profile.name[:4] = _label(uid)
    _upload_profile(sock, profile)


def _link(players: dict[int, socket.socket], i: int, ready: Barrier) -> None:
    # Host and guest begin on different pages so the invite interrupts a
    # page request from someone who can't currently see its sender.
    ids = list(players)
    other = i + len(ids) // 2
    a, b = ids[i], ids[other]
    host, guest = players[a], players[b]
    trade = i % 2
    invite = Command.TRADEUSER if trade else Command.BATTLEUSER
    signal = Signal.ASKTRADE if trade else Signal.ASKBATTLE
    turn = Command.TRADETURN if trade else Command.BATTLETURN
    assert send(host, Command.LISTPAGE, bytes([other - 1, 0]))[2] == other - 1
    assert send(host, invite, bytes([b])) == bytes([invite, 0])
    assert send(guest, Command.LISTPAGE, bytes([0, 0])) == bytes([signal, a])
    pair = bytes([Command.SETREPLY, a, b])
    assert send(guest, Command.SETREPLY, bytes([Reply.ACCEPT])) == pair
    assert send(host, Command.SETREPLY, bytes([Reply.WAIT])) == pair

    # Exercise both the turn and replay paths while all pairs are live.
    ready.wait()
    for _ in range(10):
        assert send(host, turn, b"\x01") == bytes([turn, 0xff])
        second = send(guest, turn, b"\x02")
        first = send(host, turn, b"\x01")
        if trade:
            assert first == bytes([turn, 2]) and second == bytes([turn, 1])
        else:
            assert first == second and first[:2] == bytes([turn, 0x12])


def _website(database: Database, players: dict[int, socket.socket]) -> None:
    """Keep 128 real HTTP connections open during the game check."""
    from waitress import create_server

    from netcode.pagination import PAGE_SIZE
    from netcode.portal import WEB_SERVER_OPTIONS, create_app
    from netcode.tests.test_portal import register

    app = create_app(database)
    client = app.test_client()
    register(client)
    # One disposable account serves all signed-in views. Time only page reads.
    cookie = client.get_cookie(app.config["SESSION_COOKIE_NAME"])
    assert cookie
    logging.getLogger("waitress.queue").setLevel(logging.ERROR)
    server = create_server(app, host="127.0.0.1", port=0, **WEB_SERVER_OPTIONS)
    web = Thread(target=server.run, daemon=True)
    web.start()
    start = Barrier(MAX_USERS, timeout=30)
    pages = (MAX_USERS + PAGE_SIZE - 1) // PAGE_SIZE

    def watch(uid: int) -> list[float]:
        timings = []
        conn = HTTPConnection("127.0.0.1", server.effective_port, timeout=10)
        try:
            start.wait()
            zero = perf_counter()
            for tick in range(6):
                # Open half the first views anonymously. Then refresh all
                # of them as signed-in viewers on the site's normal cadence.
                page = (uid + tick - 1) % pages + 1
                headers = {"X-Update": "live"} if tick else {}
                if tick or uid % 2:
                    headers["Cookie"] = f"{cookie.key}={cookie.value}"
                sleep(max(0, zero + 5 * tick - perf_counter()))
                before = perf_counter()
                conn.request("GET", f"/activity?page={page}", headers=headers)
                response = conn.getresponse()
                body = response.read().decode()
                timings.append((perf_counter() - before) * 1000)
                assert response.status == 200 and f"{MAX_USERS} available" in body
                actual = re.findall(r"<li>U(\d{3})</li>", body)
                if "Cookie" in headers:
                    assert f"Page {page} of {pages}" in body
                    first = (page - 1) * PAGE_SIZE
                    assert list(map(int, actual)) == list(players)[first:first + PAGE_SIZE]
                else:
                    assert not actual and "Trainer pages" not in body
                packet = send(players[uid], Command.LISTPAGE, bytes([0, 0]))
                assert packet[:2] == bytes([Command.LISTPAGE, MAX_USERS - 1])
        finally:
            conn.close()
        return timings

    try:
        with ThreadPoolExecutor(max_workers=MAX_USERS) as pool:
            samples = list(pool.map(watch, players))
        _report("Website initial views", [row[0] for row in samples])
        _report("Website five-second refreshes", [ms for row in samples for ms in row[1:]])
    finally:
        server.close()
        web.join(10)
    assert not web.is_alive()


def exercise(settings: Settings, state: ServerState, seconds: int, *, website: bool = False) -> None:
    with ExitStack() as clients:
        sockets = [clients.enter_context(socket.socket()) for _ in range(MAX_USERS)]
        start = Barrier(MAX_USERS, timeout=30)

        def join(sock: socket.socket) -> tuple[int, float]:
            sock.settimeout(15)
            start.wait()
            before = perf_counter()
            sock.connect((settings.host, settings.port))
            status = send(sock, Command.STATUS)
            assert status[0] == Command.STATUS and status[1]
            uid = status[1]
            assert send(sock, Command.MENU) == bytes([Command.MENU])
            _profile(sock, uid)
            assert send(sock, Command.JOIN, bytes([Lobby.PUBLIC]) + bytes(8)) == bytes([Command.JOIN])
            return uid, (perf_counter() - before) * 1000

        with ThreadPoolExecutor(max_workers=MAX_USERS) as pool:
            joined = list(pool.map(join, sockets))
        _report("Connect, upload and join", [ms for _, ms in joined])
        # A fresh server allocates sequential IDs in registration order.
        players = dict(sorted((uid, sock) for (uid, _), sock in zip(joined, sockets, strict=True)))
        assert len(players) == MAX_USERS
        assert activity.snapshot(state).online == MAX_USERS
        with socket.create_connection((settings.host, settings.port), timeout=5) as extra:
            assert send(extra, Command.STATUS) == bytes([Command.STATUS, 0])
        print(f"{MAX_USERS} complete profiles online, connection {MAX_USERS + 1} refused")

        def browse(uid: int, *, private: bool = False) -> tuple[list[float], list[float]]:
            # A worker per socket keeps the requests concurrent. No calls
            # into the handlers directly, even during the unpaced sweep.
            sock = players[uid]
            expected = [peer for peer in players if peer != uid]
            if private:
                # Alternate consecutive IDs across rooms whose codes differ
                # only in the last digit. Filter before computing any pages.
                code = bytes(7) + bytes([uid % 2])
                assert send(sock, Command.MENU) == bytes([Command.MENU])
                assert send(sock, Command.JOIN, bytes([Lobby.ROOM]) + code) == bytes([Command.JOIN])
                expected = [peer for peer in expected if peer % 2 == uid % 2]
            sweep, steady = [], []
            start.wait()
            for offset in range(0, len(expected), ROSTER_PAGE_SIZE):
                command = Command.LISTPAGE if offset else Command.LISTFIRST
                before = perf_counter()
                packet = send(sock, command, bytes((offset, 0)) if offset else b"")
                sweep.append((perf_counter() - before) * 1000)
                assert packet[:4] == bytes((command, len(expected), offset, 0))
                peers = expected[offset:offset + ROSTER_PAGE_SIZE]
                assert len(packet) == 4 + len(peers) * TRAINER_CARD_SIZE
                assert list(packet[4::TRAINER_CARD_SIZE]) == peers
                for row, peer in enumerate(peers):
                    name = 4 + row * TRAINER_CARD_SIZE + 3
                    assert packet[name:name + 4] == _label(peer)

            if private:
                return sweep, steady
            # A synchronized one-second poll represents a busy lobby.
            start.wait()
            baseline = perf_counter()
            for tick in range(seconds):
                sleep(max(0, baseline + tick - perf_counter()))
                before = perf_counter()
                response = send(sock, Command.LISTPAGE, bytes([offset, peers[0]]))
                steady.append((perf_counter() - before) * 1000)
                assert response == packet[:3] + bytes([peers[0]]) + packet[4:]
            return sweep, steady

        with ThreadPoolExecutor(max_workers=MAX_USERS) as pool:
            results = list(pool.map(browse, players))
        _report("All pages", [ms for sweep, _ in results for ms in sweep])
        if seconds:
            _report("One poll per second", [ms for _, steady in results for ms in steady])
            assert state.exchange is not None
            sample = activity.read(state.exchange.database)
            assert sample and len(sample.available) == MAX_USERS
        assert len(state.users) == MAX_USERS
        print("All peers found by every client, all connections retained")
        if website:
            assert state.exchange is not None
            _website(state.exchange.database, players)

        ready = Barrier(MAX_USERS // 2, timeout=30)
        with ThreadPoolExecutor(max_workers=MAX_USERS // 2) as pairs:
            list(pairs.map(lambda i: _link(players, i, ready), range(len(players) // 2)))
        expected = activity.Activity(MAX_USERS, MAX_USERS // 4, MAX_USERS // 4, ())
        assert activity.snapshot(state) == expected
        print(f"{expected.battles} simultaneous battles and {expected.trades} trades, 10 turns per pair")

        def rejoin(uid: int) -> None:
            start.wait()
            sock = players[uid]
            assert send(sock, Command.STATUS) == bytes([Command.STATUS, uid])
            _profile(sock, uid)

        with ThreadPoolExecutor(max_workers=MAX_USERS) as pool:
            list(pool.map(rejoin, players))
        assert not state.battles and len(activity.snapshot(state).available) == MAX_USERS
        print("All players returned to the public lobby")

        with ThreadPoolExecutor(max_workers=MAX_USERS) as pool:
            rooms = list(pool.map(lambda uid: browse(uid, private=True), players))
        _report("Two private rooms", [ms for sweep, _ in rooms for ms in sweep])
        assert activity.snapshot(state) == activity.Activity(MAX_USERS, 0, 0, ())
        print("Each player saw only the 63 others in their room. No names in public activity.")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--seconds", type=int, default=60, help="seconds of polling after the page sweep, or zero to skip"
    )
    parser.add_argument("--website", action="store_true", help="also exercise 128 live Activity views")
    args = parser.parse_args()
    if not __debug__:
        parser.error("run with Python assertions enabled")
    if (args.seconds or args.website) and args.seconds < 5:
        parser.error("allow at least five seconds for a live activity sample, or use zero without --website")
    with TemporaryDirectory() as temp:
        db = Database(Path(temp) / "load.sqlite")
        settings = Settings(host="127.0.0.1", port=0, database=str(db.path))
        state = ServerState()
        stop, thread = _start_server(state, settings)
        try:
            exercise(settings, state, args.seconds, website=args.website)
        finally:
            stop.set()
            thread.join(10)
        assert not thread.is_alive() and not state.users and not state.sessions


if __name__ == "__main__":
    main()
