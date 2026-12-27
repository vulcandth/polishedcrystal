"""Direct authenticated records over the same TCP connection as guest play."""

from concurrent.futures import ThreadPoolExecutor
from contextlib import contextmanager
from threading import Event

import pytest

from netcode import accounts
from netcode.constants import Command, Error, Lobby, Signal
from netcode.database import Database
from netcode.exchange import (
    COLLECT,
    DEPOSIT,
    DEPOSITED,
    EMPTY,
    IDLE,
    RECEIPT,
    RETURNED,
    WAITING,
    Exchange,
)
from netcode.handlers.corner import LOGIN, WELCOME
from netcode.pokemon import TradeError
from netcode.secure import Action, Keys
from netcode.server import ServerState, Settings
from netcode.tests.server_helpers import _connect_client, _start_server, _upload_profile
from netcode.tests.server_helpers import _send_and_receive as send
from netcode.tests.test_exchange import party_record, remove, trainer

DENIED = bytes([Signal.ERROR, Error.UNAUTHORIZED])


@pytest.fixture
def db(tmp_path):
    database = Database(tmp_path / "trade.sqlite")
    with database.transaction() as con:
        con.execute("INSERT INTO accounts(username,password_hash) VALUES ('Mira','unused')")
    return database


def key(db, now=None):
    return bytes.fromhex(accounts.issue_code(db, 1, now=now))


def test_incomplete_envelopes_are_rejected():
    keys = Keys.derive(bytes(16))
    record = keys.seal(bytes(16), 1, 0, Action.SIGNIN, b"")
    for length in range(len(record)):
        with pytest.raises(PermissionError):
            keys.open(record[:length], bytes(16), 0)


def test_one_time_key_even_under_contention(db):
    temporary = key(db, 1000)
    keys = Keys.derive(temporary)
    cred = accounts.identify(db, keys.handle, "peer", now=1001)
    assert cred.pairing and cred.keys == keys

    def try_activate(_):
        try:
            with db.transaction() as con:
                return cred.activate(db, con, 0, now=1001)[1]
        except PermissionError:
            return None

    with ThreadPoolExecutor(max_workers=4) as pool:
        results = list(filter(None, pool.map(try_activate, range(4))))
    assert len(results) == 1 and results[0] != temporary
    with pytest.raises(PermissionError):
        accounts.identify(db, keys.handle, "peer", now=1002)
    linked = accounts.identify(db, Keys.derive(results[0]).handle, "peer", now=1002)
    assert not linked.pairing and linked.account.number == 1


def test_expiry_replacement_and_limits_survive_restart(db):
    first = Keys.derive(key(db, 1000))
    second = Keys.derive(key(db, 1000))
    with pytest.raises(PermissionError):
        accounts.identify(db, first.handle, "peer", now=1001)
    cred = accounts.identify(db, second.handle, "peer", now=1002)
    with pytest.raises(PermissionError), db.transaction() as con:
        cred.activate(db, con, 0, now=1000 + accounts.PAIR_SECONDS)
    with pytest.raises(PermissionError):
        accounts.identify(db, second.handle, "peer", now=1000 + accounts.PAIR_SECONDS)
    for _ in range(5):
        key(db, 2000)
    db = Database(db.path)
    with pytest.raises(TradeError, match="SLOW_DOWN"):
        key(db, 2045)
    assert len(key(db, 2060)) == 16


def test_direct_record_interoperability():
    # Stable fixtures for the cartridge's KDF, S2V, and counter mode.
    keys = Keys.derive(bytes(range(16)))
    assert keys.handle.hex() == "90052ecb00ed6c87"
    assert keys.material.hex() == "b271d64d9608c19448eeefc16670375693e6a065bbcbc7e6ffad062184058c1c"
    challenge = bytes(range(16, 32))
    record = keys.seal(challenge, 42, 1, Action.RECEIPT, b"123456789")
    assert record.hex() == "90052ecb00ed6c874022d2b6dbc0204c4f31d6b7a50d6bbe0362eb06d5864fea65b378bb3ed0af1c59c74b5dab06047250edccaf7c0045e9d1dd5787f8824b87f69c48ed21de18d755"
    assert keys.open(record, challenge, 1) == (42, Action.RECEIPT, b"123456789")
    for args in [(challenge, 2, False), (bytes(16), 1, False), (challenge, 1, True)]:
        with pytest.raises(PermissionError):
            keys.open(record, *args[:2], reply=args[2])
    for i in range(len(record)):
        changed = bytearray(record)
        changed[i] ^= 1
        with pytest.raises(PermissionError):
            keys.open(bytes(changed), challenge, 1)


@contextmanager
def direct(db):
    settings = Settings(host="127.0.0.1", port=0, database=str(db.path), recv_chunk=3)
    state = ServerState()
    stop, thread = _start_server(state, settings)
    try:
        yield settings, state
    finally:
        stop.set()
        thread.join(3)
        assert not thread.is_alive()


def test_draw_does_not_block_guest_connections(db, monkeypatch):
    busy = Event()
    release = Event()
    finished = Event()

    def slow_draw(_):
        busy.set()
        release.wait(5)
        finished.set()

    monkeypatch.setattr(Exchange, "draw", slow_draw)
    with direct(db) as (settings, _):
        try:
            assert busy.wait(2)
            guest, _ = _connect_client(settings)
            with guest:
                assert send(guest, Command.MENU) == bytes([Command.MENU])
                assert not finished.is_set()
        finally:
            release.set()
    assert finished.is_set()


def profile(user):
    data = bytes([user.party_count])
    for slot in range(user.party_count):
        mon = party_record(user, slot)
        data += mon[:1] + mon[6:8] + mon[17:22] + mon[34:36]
    return data


class Game:
    def __init__(self, sock, secret, counter=0):
        assert send(sock, Command.MENU) == bytes([Command.MENU])
        self.sock, self.keys, self.counter = sock, Keys.derive(secret), counter
        self.nonce = send(sock, Command.CORNER)[1:]
        assert len(self.nonce) == 16
        self.seq = 0

    def request(self, action, body):
        return self.keys.seal(self.nonce, self.counter, self.seq, action, body)

    def exchange(self, action, body, error=Error.OK):
        self.sent = self.request(action, body)
        response = send(self.sock, Command.SECURE, self.sent)
        assert response[0] == Command.SECURE
        n, kind, body = self.keys.open(response[1:], self.nonce, self.seq, reply=True)
        assert n == self.counter and kind == action and body[0] == error
        self.seq += 1
        return body[1:]

    def login(self, user, tag=EMPTY):
        action = Action.SIGNIN if self.counter else Action.PAIR
        body = self.exchange(action, LOGIN.pack(tag, user.otid, user.name[:8]))
        number, saved, new_key = WELCOME.unpack(body)
        assert number == 1 and saved != EMPTY
        if self.counter:
            assert saved == tag and new_key == bytes(16)
        else:
            self.keys = Keys.derive(new_key)
        return saved, new_key

    def sync(self, user, phase=IDLE, ticket=EMPTY):
        return self.exchange(Action.RECEIPT, RECEIPT.pack(phase, ticket) + profile(user))


def test_guest_and_corner_coexist_without_profile_or_key_leaks(db):
    with direct(db) as (settings, state):
        guest, uid = _connect_client(settings)
        sock, gid = _connect_client(settings)
        with guest, sock:
            _upload_profile(guest, trainer(2))
            assert send(guest, Command.WONDERTRADE) == bytes([Signal.ERROR, Error.UNKNOWN_COMMAND])
            assert send(guest, Command.CORNER) == DENIED
            assert state.users[uid].ready
            secret = key(db)
            game = Game(sock, secret)
            user = trainer(1)
            _, device = game.login(user)
            assert secret not in game.sent and device not in game.sent
            assert game.sync(user) == bytes(8)
            assert state.users[gid].lobby == Lobby.MENU
            assert not state.users[gid].ready
            assert send(guest, Command.LISTUSERS)[1] == 1
            # Returning to the menu releases the authenticated session.
            assert send(sock, Command.MENU) == bytes([Command.MENU])
            assert send(sock, Command.SECURE, game.sent) == DENIED
            _upload_profile(sock, user)
            assert send(sock, Command.JOIN, bytes([Lobby.PUBLIC]) + EMPTY) == bytes([Command.JOIN])
            assert send(guest, Command.LISTUSERS)[1] == 2


def test_reconnect_restart_stale_save_revoke_and_retry(db):
    user = trainer(1)
    record = party_record(user, 0)
    temporary = key(db)
    with direct(db) as (settings, _), _connect_client(settings)[0] as sock:
        game = Game(sock, temporary)
        tag, device = game.login(user)
        game.sync(user)
        ticket = game.exchange(Action.DEPOSIT, DEPOSIT.pack(0, 0, 0, EMPTY) + record)
        remove(user)
        assert game.sync(user, DEPOSITED, ticket)[0] == WAITING
        assert send(sock, Command.SECURE, game.sent) == DENIED
    with direct(Database(db.path)) as (settings, _), _connect_client(settings)[0] as sock:
        game = Game(sock, device, 1)
        game.login(user, tag)
        assert game.sync(user, DEPOSITED, ticket)[0] == WAITING
        replay = Game(sock, device, 1)
        login = LOGIN.pack(tag, user.otid, user.name[:8])
        assert send(sock, Command.SECURE, replay.request(Action.SIGNIN, login)) == DENIED
        game = Game(sock, device, 2)
        game.login(user, tag)
        game.sync(user, DEPOSITED, ticket)
        accounts.revoke(db, 1)
        request = game.request(Action.COLLECT, COLLECT.pack(ticket, 1))
        assert send(sock, Command.SECURE, request) == DENIED
        game = Game(sock, device, 3)
        assert send(sock, Command.SECURE, game.request(Action.SIGNIN, login)) == DENIED
        game = Game(sock, key(db))
        assert game.login(user, tag)[0] == tag
        assert game.sync(user, DEPOSITED, ticket)[0] == WAITING
        returned = game.exchange(Action.COLLECT, COLLECT.pack(ticket, 1))
        assert returned[0] == RETURNED and returned[1:49] == record[:48]


def test_damaged_opening_or_injected_guest_profile_cannot_authorize_a_deposit(db):
    user = trainer(1)
    secret = key(db)
    with direct(db) as (settings, _), _connect_client(settings)[0] as sock:
        game = Game(sock, secret)
        request = game.request(Action.PAIR, LOGIN.pack(EMPTY, user.otid, user.name[:8]))
        assert send(sock, Command.SECURE, request[:-1] + bytes([request[-1] ^ 1])) == DENIED
        game = Game(sock, secret)
        assert send(sock, Command.SECURE, request) == DENIED  # different challenge
        game = Game(sock, secret)
        game.login(user)
        game.sync(user)
        other = trainer(2, 19)
        _upload_profile(sock, other)
        wrong_slot = DEPOSIT.pack(0, 0, 0, EMPTY) + party_record(other, 0)
        game.exchange(Action.DEPOSIT, wrong_slot, Error.BAD_INFO)
        with db.transaction(write=False) as con:
            assert not con.execute("SELECT * FROM offers").fetchall()
