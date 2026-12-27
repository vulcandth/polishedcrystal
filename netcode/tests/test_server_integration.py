"""Integration-style tests that speak the legacy socket protocol."""

from __future__ import annotations

import socket
import threading
from contextlib import ExitStack

import pytest

from netcode import constants
from netcode.constants import Command, Error, Reply, Signal
from netcode.metrics import InMemoryMetrics
from netcode.models import User
from netcode.server import serve
from netcode.settings import Settings
from netcode.state import ServerState
from netcode.storage import InMemoryUserRepository


def _pattern(length: int, seed: int) -> bytes:
    return bytes(((seed + i) & 0xFF for i in range(length)))


def _build_sample_user(user_id: int, *, label: str = "RED") -> User:
    user = User(user_id=user_id)
    user.otid = 0xBEEF
    user.gender = 1
    user.party_count = 2
    encoded = label.encode("ascii")[: constants.NAME_LENGTH]
    user.name[:] = encoded + b"\x00" * (constants.NAME_LENGTH - len(encoded))
    user.mons[:] = _pattern(len(user.mons), 0x10)
    user.ot_names[:] = _pattern(len(user.ot_names), 0x40)
    user.nicknames[:] = _pattern(len(user.nicknames), 0x60)
    user.mail[:] = _pattern(len(user.mail), 0x80)
    return user


def _start_server(state: ServerState, settings: Settings) -> tuple[threading.Event, threading.Thread]:
    stop_event = threading.Event()
    ready_event = threading.Event()
    thread = threading.Thread(
        target=serve,
        kwargs={
            "settings": settings,
            "state": state,
            "metrics": InMemoryMetrics(),
            "stop_event": stop_event,
            "ready_event": ready_event,
        },
        daemon=True,
    )
    thread.start()
    started = ready_event.wait(timeout=5)
    assert started, "server failed to bind in time"
    return stop_event, thread


def _send_and_receive(sock: socket.socket, command: constants.Command, payload: bytes = b"") -> bytes:
    message = bytes((int(command),)) + payload
    sock.sendall(message)
    return _read_response(sock)


def _read_response(sock: socket.socket) -> bytes:
    header = sock.recv(1)
    if not header:
        raise AssertionError("socket closed before response header")
    remaining = header[0]
    payload = bytearray()
    while len(payload) < remaining:
        chunk = sock.recv(remaining - len(payload))
        if not chunk:
            raise AssertionError("socket closed before response payload")
        payload.extend(chunk)
    return bytes(payload)


def _connect_client(settings: Settings) -> tuple[socket.socket, int]:
    sock = socket.create_connection((settings.host, settings.port), timeout=2)
    status = _send_and_receive(sock, constants.Command.STATUS)
    assert status[0] == constants.Command.STATUS
    user_id = status[1]
    assert user_id != 0
    return sock, user_id


def _upload_profile(sock: socket.socket, user: User) -> None:
    for chunk_id in range(4):
        payload = bytes([chunk_id]) + user.serialize_chunk(chunk_id)
        response = _send_and_receive(sock, constants.Command.SETINFO, payload)
        assert response[0] == constants.Command.SETINFO


def _battle_turn(sock: socket.socket, action: int) -> bytes:
    return _send_and_receive(sock, constants.Command.BATTLETURN, bytes([action & 0xFF]))


def _trade_turn(sock: socket.socket, action: int) -> bytes:
    return _send_and_receive(sock, constants.Command.TRADETURN, bytes([action & 0xFF]))


@pytest.fixture
def lobby():
    settings = Settings(host="127.0.0.1", port=0, client_timeout=5)
    state = ServerState(user_repository=InMemoryUserRepository())
    stop_event, thread = _start_server(state, settings)
    try:
        with ExitStack() as clients:
            def connect(*, upload=True, label="RED"):
                sock, uid = _connect_client(settings)
                clients.enter_context(sock)
                if upload:
                    _upload_profile(sock, _build_sample_user(uid, label=label))
                return sock, uid

            yield connect, settings, state
    finally:
        stop_event.set()
        thread.join(timeout=5)
        assert not thread.is_alive()


def test_lobby_excludes_partial_uploads_and_reports_capacity(lobby):
    connect, settings, _ = lobby
    host, _ = connect()
    joining, uid = connect(upload=False)
    user = _build_sample_user(uid)
    for chunk in range(4):
        assert _send_and_receive(host, Command.LISTUSERS)[1] == 1
        assert _send_and_receive(host, Command.GETINFO, bytes([uid, 0])) == bytes([Signal.ERROR, Error.UNKNOWN_USER])
        assert _send_and_receive(host, Command.BATTLEUSER, bytes([uid])) == bytes([Signal.ERROR, Error.UNKNOWN_USER])
        _send_and_receive(joining, Command.SETINFO, bytes([chunk]) + user.serialize_chunk(chunk))
    for _ in range(constants.MAX_USERS - 2):
        connect()
    listing = _send_and_receive(host, Command.LISTUSERS)
    assert listing[:2] == bytes([Command.LISTUSERS, 18])
    assert len(listing) == 254
    with socket.create_connection((settings.host, settings.port), timeout=2) as extra:
        assert _send_and_receive(extra, Command.STATUS) == bytes([Command.STATUS, 0])
    assert _send_and_receive(host, Command.LISTUSERS) == listing


def test_crossed_invites_and_cancel_are_recoverable(lobby):
    connect, _, state = lobby
    a, aid = connect()
    b, bid = connect()
    _send_and_receive(a, Command.TRADEUSER, bytes([bid]))
    assert _send_and_receive(a, Command.LISTUSERS)[0] == Command.LISTUSERS
    assert _send_and_receive(b, Command.BATTLEUSER, bytes([aid])) == bytes([Signal.ASKTRADE, aid])
    _send_and_receive(a, Command.SETREPLY, bytes([Reply.REJECT]))
    # A delayed answer must consume its payload, even when rejected.
    b.sendall(bytes([Command.SETREPLY, Reply.ACCEPT, Command.LISTUSERS]))
    assert _read_response(b) == bytes([Signal.ERROR, Error.REJECTED])
    assert _read_response(b)[0] == Command.LISTUSERS
    assert not state.battles
    _send_and_receive(b, Command.BATTLEUSER, bytes([aid]))
    assert _send_and_receive(a, Command.BATTLEUSER, bytes([bid])) == bytes([Command.BATTLEUSER, bid, aid])
    assert _trade_turn(a, 2) == bytes([Signal.ERROR, Error.UNAUTHORIZED])


@pytest.mark.parametrize("accepted", [False, True])
def test_busy_pair_recovers_when_a_player_disconnects(lobby, accepted):
    connect, _, state = lobby
    host, host_id = connect()
    partner, partner_id = connect()
    third, third_id = connect()
    _send_and_receive(host, Command.TRADEUSER, bytes([partner_id]))
    if accepted:
        _send_and_receive(partner, Command.SETREPLY, bytes([Reply.ACCEPT]))
        assert _trade_turn(host, 2) == bytes([Command.TRADETURN, 255])
    for target in (host_id, partner_id):
        reply = _send_and_receive(third, Command.BATTLEUSER, bytes([target]))
        assert reply == bytes([Signal.ERROR, Error.BUSY])
    assert len(state.battles) == 1

    # Wait for EOF so cleanup has run before the other player polls.
    partner.shutdown(socket.SHUT_WR)
    assert partner.recv(1) == b""
    assert partner_id not in state.users and partner_id not in state.sessions
    assert not state.battles
    if accepted:
        reply = _trade_turn(host, 2)
    else:
        reply = _send_and_receive(host, Command.SETREPLY, bytes([Reply.WAIT]))
    assert reply == bytes([Signal.ERROR, Error.UNKNOWN_USER])
    assert _send_and_receive(host, Command.BATTLEUSER, bytes([third_id])) == bytes([Command.BATTLEUSER, 0])
    assert _send_and_receive(third, Command.LISTUSERS) == bytes([Signal.ASKBATTLE, host_id])


def test_return_to_lobby_preserves_last_turn_and_allows_rematch(lobby):
    connect, _, state = lobby
    a, aid = connect()
    b, bid = connect()
    _send_and_receive(a, Command.TRADEUSER, bytes([bid]))
    _send_and_receive(b, Command.SETREPLY, bytes([Reply.ACCEPT]))
    assert _trade_turn(a, 15) == bytes([Command.TRADETURN, 255])
    assert _trade_turn(b, 15) == bytes([Command.TRADETURN, 15])
    _send_and_receive(b, Command.STATUS)
    _upload_profile(b, _build_sample_user(bid))
    assert _trade_turn(a, 15) == bytes([Command.TRADETURN, 15])
    _send_and_receive(a, Command.STATUS)
    _upload_profile(a, _build_sample_user(aid))
    assert not state.battles
    assert _send_and_receive(a, Command.BATTLEUSER, bytes([bid])) == bytes([Command.BATTLEUSER, 0])
    assert _send_and_receive(b, Command.LISTUSERS) == bytes([Signal.ASKBATTLE, aid])


@pytest.mark.parametrize("first,second", [(0x21, 0x12), (0xFC, 0xF2), (0xF0, 0xFC)])
def test_rng_mismatch_ends_battle_for_both_clients(lobby, first, second):
    connect, _, state = lobby
    a, _ = connect()
    b, bid = connect()
    _send_and_receive(a, Command.BATTLEUSER, bytes([bid]))
    _send_and_receive(b, Command.SETREPLY, bytes([Reply.ACCEPT]))
    _battle_turn(a, 1)
    assert _battle_turn(b, 2) == _battle_turn(a, 1)
    _battle_turn(a, first)
    assert _battle_turn(b, second) == bytes([Signal.ERROR, Error.DESYNCED])
    assert _battle_turn(a, first) == bytes([Signal.ERROR, Error.DESYNCED])
    assert not state.battles


def test_matching_rng_refill_and_early_next_turn(lobby):
    connect, _, _ = lobby
    a, _ = connect()
    b, bid = connect()
    _send_and_receive(a, Command.BATTLEUSER, bytes([bid]))
    _send_and_receive(b, Command.SETREPLY, bytes([Reply.ACCEPT]))
    waiting = bytes([Command.BATTLETURN, 255])
    assert _battle_turn(a, 0x02) == waiting
    initial = _battle_turn(b, 0x03)
    assert initial[1] == 0x23
    # One console asks for random data before the other reads the last move.
    assert _battle_turn(b, 0xFC) == waiting
    assert _battle_turn(a, 0x02) == initial
    refill = _battle_turn(a, 0xFC)
    assert len(refill) == 2 + constants.RNG_LENGTH
    assert refill[1] == 0xCC
    assert _battle_turn(a, 0x51) == waiting
    assert _battle_turn(b, 0xFC) == refill
    turn = _battle_turn(b, 0x52)
    assert turn[1] == 0x12
    assert _battle_turn(a, 0x51) == turn


def test_bad_profile_never_enters_roster(lobby):
    connect, _, _ = lobby
    observer, _ = connect()
    sock, uid = connect(upload=False)
    user = _build_sample_user(uid)
    for count, gender in [(0, 0), (7, 1), (2, 4)]:
        user.party_count, user.gender = count, gender
        result = _send_and_receive(sock, Command.SETINFO, bytes([0]) + user.serialize_chunk(0))
        assert result == bytes([Signal.ERROR, Error.BAD_INFO])
    assert _send_and_receive(observer, Command.LISTUSERS)[1] == 1
    _upload_profile(sock, _build_sample_user(uid))
    assert _send_and_receive(observer, Command.LISTUSERS)[1] == 2


def test_stopping_server_releases_idle_players_and_incomplete_request():
    settings = Settings(host="127.0.0.1", port=0, client_timeout=30)
    state = ServerState()
    stop, thread = _start_server(state, settings)
    try:
        with ExitStack() as clients:
            a, aid = _connect_client(settings)
            clients.enter_context(a)
            b, bid = _connect_client(settings)
            clients.enter_context(b)
            _upload_profile(a, _build_sample_user(aid))
            _upload_profile(b, _build_sample_user(bid))
            _send_and_receive(a, Command.TRADEUSER, bytes([bid]))
            b.sendall(bytes([Command.SETREPLY]))  # deliberately omit the reply byte
            stop.set()
            thread.join(timeout=4)
            assert not thread.is_alive()
            assert not state.users and not state.sessions and not state.battles
    finally:
        stop.set()
        thread.join(timeout=5)


def test_server_handles_status_setinfo_and_listusers(lobby):
    connect, _, state = lobby
    client, uid = connect()
    user = _build_sample_user(uid)
    listing = _send_and_receive(client, Command.LISTUSERS)
    expected = bytes([Command.LISTUSERS, 1, uid]) + user.otid.to_bytes(2, "big") + user.name
    assert listing == expected
    persisted = state.user_repository.users[uid]
    assert persisted.info_version == 4
    assert persisted.serialize_full() == user.serialize_full()


@pytest.mark.parametrize(
    "invite,signal,turn,first,second",
    [
        (Command.BATTLEUSER, Signal.ASKBATTLE, Command.BATTLETURN, 5, 7),
        (Command.TRADEUSER, Signal.ASKTRADE, Command.TRADETURN, 2, 8),
    ],
)
def test_invitation_and_turn_exchange(lobby, invite, signal, turn, first, second):
    connect, _, _ = lobby
    host, host_id = connect()
    client, client_id = connect(label="BLU")
    pair = bytes([host_id, client_id])

    assert _send_and_receive(host, invite, bytes([client_id])) == bytes([invite, 0])
    assert _send_and_receive(host, Command.SETREPLY, bytes([Reply.WAIT])) == bytes([Command.SETREPLY, 0])
    assert _send_and_receive(client, Command.LISTUSERS) == bytes([signal, host_id])
    paired = bytes([Command.SETREPLY]) + pair
    assert _send_and_receive(client, Command.SETREPLY, bytes([Reply.ACCEPT])) == paired
    assert _send_and_receive(host, Command.SETREPLY, bytes([Reply.ACCEPT])) == paired

    assert _send_and_receive(host, turn, bytes([first])) == bytes([turn, 0xFF])
    client_result = _send_and_receive(client, turn, bytes([second]))
    host_result = _send_and_receive(host, turn, b"\x00")
    if turn == Command.BATTLETURN:
        assert host_result == client_result
        assert host_result[:2] == bytes([turn, 0x57])
        assert len(host_result) == 2 + constants.RNG_LENGTH
    else:
        assert client_result == bytes([turn, first])
        assert host_result == bytes([turn, second])


def test_invitee_can_reject_battle_request(lobby):
    connect, _, state = lobby
    host, host_id = connect()
    invitee, invitee_id = connect()
    assert _send_and_receive(host, Command.BATTLEUSER, bytes([invitee_id])) == bytes([Command.BATTLEUSER, 0])
    assert _send_and_receive(invitee, Command.LISTUSERS) == bytes([Signal.ASKBATTLE, host_id])
    assert _send_and_receive(host, Command.SETREPLY, bytes([Reply.WAIT])) == bytes([Command.SETREPLY, 0])
    assert _send_and_receive(invitee, Command.SETREPLY, bytes([Reply.REJECT])) == bytes([Command.SETREPLY, 0])
    assert _send_and_receive(host, Command.SETREPLY, bytes([Reply.WAIT])) == bytes([Signal.ERROR, Error.REJECTED])
    assert not state.battles


def test_profile_refresh_is_visible_only_when_complete_even_at_version_wrap(lobby):
    connect, _, state = lobby
    observer, _ = connect()
    sender, uid = connect()
    target = bytes([uid])
    profile = _build_sample_user(uid, label="BLUE")
    assert _send_and_receive(observer, Command.GETINFO_VER, target) == bytes([Command.GETINFO_VER, 4])
    state.users[uid].info_version = 254
    for chunk_id in range(4):
        packet = bytes([chunk_id]) + profile.serialize_chunk(chunk_id)
        assert _send_and_receive(sender, Command.SETINFO, packet) == bytes([Command.SETINFO])
        version = _send_and_receive(observer, Command.GETINFO_VER, target)
        assert version == bytes([Command.GETINFO_VER, (255 + chunk_id) & 0xFF])
        assert _send_and_receive(observer, Command.LISTUSERS)[1] == (2 if chunk_id == 3 else 1)
    for chunk_id in range(4):
        packet = _send_and_receive(observer, Command.GETINFO, bytes([uid, chunk_id]))
        assert packet == bytes([Command.GETINFO]) + profile.serialize_chunk(chunk_id)


def test_late_replay_does_not_end_a_new_link(lobby):
    connect, _, state = lobby
    a, _ = connect()
    b, bid = connect()
    c, cid = connect()
    _send_and_receive(a, Command.TRADEUSER, bytes([bid]))
    _send_and_receive(b, Command.SETREPLY, bytes([Reply.ACCEPT]))
    _trade_turn(a, 1)
    assert _trade_turn(b, 2) == bytes([Command.TRADETURN, 1])
    _send_and_receive(b, Command.STATUS)
    _upload_profile(b, _build_sample_user(bid))
    _send_and_receive(b, Command.BATTLEUSER, bytes([cid]))
    assert _trade_turn(a, 1) == bytes([Command.TRADETURN, 2])
    assert len(state.battles) == 1
    assert _send_and_receive(c, Command.LISTUSERS) == bytes([Signal.ASKBATTLE, bid])
    assert _send_and_receive(c, Command.SETREPLY, bytes([Reply.ACCEPT])) == bytes([Command.SETREPLY, bid, cid])
