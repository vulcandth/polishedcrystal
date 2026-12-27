"""Exercise Link Codes and Private Rooms through real TCP connections."""

import socket
from concurrent.futures import ThreadPoolExecutor
from threading import Barrier

import pytest

from netcode.constants import CODE_LENGTH, Command, Error, Lobby, NAME_LENGTH, Reply, Signal
from netcode.tests.server_helpers import (
    _build_sample_user,
    _read_response,
    _send_and_receive as send,
    _upload_profile,
)

CODE = bytes([0, 0, 0, 1, 2, 3, 4, 5])
OTHER = bytes([0, 0, 0, 1, 2, 3, 4, 6])
WAITING = bytes([Command.FINDPARTNER, 0])
HIDDEN = bytes([Signal.ERROR, Error.UNKNOWN_USER])


def menu(sock):
    assert send(sock, Command.MENU) == bytes([Command.MENU])


def join(sock, destination, code=CODE):
    menu(sock)
    assert send(sock, Command.JOIN, bytes([destination]) + code) == bytes([Command.JOIN])


def roster(sock):
    packet = send(sock, Command.LISTUSERS)
    assert packet[0] == Command.LISTUSERS
    assert len(packet) == 2 + packet[1] * (3 + NAME_LENGTH)
    return list(packet[2::3 + NAME_LENGTH])


def check_hidden(sock, uid):
    assert send(sock, Command.GETINFO, bytes([uid, 0])) == HIDDEN
    assert send(sock, Command.GETINFO_VER, bytes([uid])) == HIDDEN
    assert send(sock, Command.BATTLEUSER, bytes([uid])) == HIDDEN
    assert send(sock, Command.TRADEUSER, bytes([uid])) == HIDDEN


def confirm(a, aid, b, bid):
    assert send(a, Command.SETREPLY, bytes([Reply.ACCEPT])) == bytes([Command.SETREPLY, 0])
    check_hidden(a, bid)
    pair = bytes([Command.SETREPLY, aid, bid])
    assert send(b, Command.SETREPLY, bytes([Reply.ACCEPT])) == pair
    assert send(a, Command.SETREPLY, bytes([Reply.WAIT])) == pair


def test_menu_before_upload_and_room_isolation(lobby):
    connect, _, state = lobby
    public, public_id = connect()
    a, aid = connect(upload=False)
    menu(a)
    _upload_profile(a, _build_sample_user(aid))
    assert roster(public) == [public_id]
    assert roster(a) == []
    assert send(a, Command.JOIN, bytes([Lobby.ROOM]) + CODE) == bytes([Command.JOIN])
    b, bid = connect()
    c, cid = connect()
    d, did = connect()
    join(b, Lobby.ROOM)
    join(c, Lobby.ROOM)
    join(d, Lobby.ROOM, OTHER)
    assert roster(public) == [public_id]
    assert roster(a) == roster(b) == roster(c) == [aid, bid, cid]
    assert roster(d) == [did]
    check_hidden(public, aid)
    check_hidden(b, public_id)
    check_hidden(d, bid)
    assert send(a, Command.GETINFO_VER, bytes([bid])) == bytes([Command.GETINFO_VER, 4])

    assert send(a, Command.TRADEUSER, bytes([bid])) == bytes([Command.TRADEUSER, 0])
    assert send(b, Command.LISTUSERS) == bytes([Signal.ASKTRADE, aid])
    assert send(b, Command.SETREPLY, bytes([Reply.ACCEPT])) == bytes([Command.SETREPLY, aid, bid])
    assert send(c, Command.BATTLEUSER, bytes([aid])) == bytes([Signal.ERROR, Error.BUSY])
    assert send(a, Command.MENU) == bytes([Signal.ERROR, Error.BUSY])
    for sock, uid in ((a, aid), (b, bid)):
        assert send(sock, Command.STATUS) == bytes([Command.STATUS, uid])
        _upload_profile(sock, _build_sample_user(uid))
    assert not state.battles
    assert roster(b) == [aid, bid, cid]
    menu(a)
    assert roster(c) == [bid, cid]
    join(a, Lobby.PUBLIC, bytes(CODE_LENGTH))
    assert roster(a) == [public_id, aid]
    check_hidden(a, cid)


@pytest.mark.parametrize("activity,turn", [(Lobby.TRADE, Command.TRADETURN), (Lobby.BATTLE, Command.BATTLETURN)])
def test_codes_require_same_activity_digits_and_two_confirmations(lobby, activity, turn):
    connect, _, state = lobby
    public, public_id = connect()
    a, aid = connect(label="RED")
    b, bid = connect(label="BLUE")
    wrong_mode, _ = connect()
    wrong_code, _ = connect()
    room, room_id = connect()
    join(a, activity)
    join(wrong_mode, Lobby.TRADE if activity == Lobby.BATTLE else Lobby.BATTLE)
    join(wrong_code, activity, OTHER)
    join(room, Lobby.ROOM)
    assert roster(room) == [room_id]
    for sock in (a, wrong_mode, wrong_code):
        assert send(sock, Command.FINDPARTNER) == WAITING
    join(b, activity)
    assert roster(public) == [public_id]
    assert roster(a) == roster(b) == []
    check_hidden(public, aid)
    check_hidden(room, bid)
    check_hidden(a, bid)
    for sock, peer, label in ((a, bid, "BLUE"), (b, aid, "RED")):
        card = bytes([Command.FINDPARTNER, peer, 0xBE, 0xEF]) + _build_sample_user(peer, label=label).name
        assert send(sock, Command.FINDPARTNER) == card
        assert send(sock, Command.FINDPARTNER) == card
        assert send(sock, turn, bytes([1])) == bytes([Signal.ERROR, Error.UNAUTHORIZED])
    confirm(a, aid, b, bid)
    assert state.users[aid].code_deadline is state.users[bid].code_deadline is None
    assert state.users[aid].lobby_code is state.users[bid].lobby_code is None
    assert send(a, Command.GETINFO, bytes([bid, 0]))[0] == Command.GETINFO
    assert send(b, Command.GETINFO_VER, bytes([aid])) == bytes([Command.GETINFO_VER, 4])
    assert send(a, turn, bytes([1])) == bytes([turn, 255])
    assert send(b, turn, bytes([2]))[1] == (1 if activity == Lobby.TRADE else 0x12)
    assert send(a, turn, bytes([1]))[1] == (2 if activity == Lobby.TRADE else 0x12)
    assert send(a, Command.STATUS) == bytes([Command.STATUS, aid])
    assert not state.battles
    assert roster(a) == roster(b) == []
    assert roster(public) == [public_id]
    check_hidden(b, aid)


def test_search_cancellation_decline_disconnect_and_reuse(lobby):
    connect, _, state = lobby
    a, aid = connect()
    b, bid = connect()
    c, cid = connect()
    join(a, Lobby.BATTLE)
    menu(a)
    join(b, Lobby.BATTLE)
    assert send(b, Command.FINDPARTNER) == WAITING
    join(a, Lobby.BATTLE)
    assert send(a, Command.FINDPARTNER)[1] == bid
    assert send(b, Command.SETREPLY, bytes([Reply.REJECT])) == bytes([Command.SETREPLY, 0])
    assert send(a, Command.SETREPLY, bytes([Reply.WAIT])) == bytes([Signal.ERROR, Error.REJECTED])
    assert not state.battles
    join(a, Lobby.TRADE)
    join(b, Lobby.TRADE)
    menu(a)  # Cancel as the peer finds us.
    assert send(b, Command.FINDPARTNER) == bytes([Signal.ERROR, Error.REJECTED])
    join(a, Lobby.TRADE)
    join(b, Lobby.TRADE)
    assert send(a, Command.SETREPLY, bytes([Reply.ACCEPT])) == bytes([Command.SETREPLY, 0])
    b.shutdown(socket.SHUT_WR)
    assert b.recv(1) == b""
    assert send(a, Command.SETREPLY, bytes([Reply.WAIT])) == HIDDEN
    assert not state.battles and bid not in state.users
    join(c, Lobby.TRADE)
    join(a, Lobby.TRADE)
    confirm(c, cid, a, aid)


def test_timeout_expires_unmatched_and_unconfirmed_searches(lobby):
    connect, _, state = lobby
    a, aid = connect()
    b, bid = connect()
    c, _ = connect()
    join(a, Lobby.TRADE)
    with state.users_lock:
        state.users[aid].code_deadline = 0
    join(b, Lobby.TRADE)
    assert send(b, Command.FINDPARTNER) == WAITING
    expired = bytes([Signal.ERROR, Error.TIMEOUT])
    assert send(a, Command.FINDPARTNER) == expired
    join(a, Lobby.TRADE)
    send(a, Command.SETREPLY, bytes([Reply.ACCEPT]))
    with state.users_lock:
        state.users[bid].code_deadline = 0
    assert send(b, Command.SETREPLY, bytes([Reply.ACCEPT])) == expired
    assert send(a, Command.SETREPLY, bytes([Reply.WAIT])) == expired
    assert not state.battles
    join(c, Lobby.TRADE)
    assert send(c, Command.FINDPARTNER) == WAITING


def test_racing_joins_make_distinct_pairs(lobby):
    connect, _, state = lobby
    players = [connect() for _ in range(7)]
    barrier = Barrier(len(players))

    def start(player):
        sock, _ = player
        menu(sock)
        barrier.wait(timeout=4)
        assert send(sock, Command.JOIN, bytes([Lobby.BATTLE]) + CODE) == bytes([Command.JOIN])

    with ThreadPoolExecutor(max_workers=len(players)) as pool:
        list(pool.map(start, players))
    partners = {uid: send(sock, Command.FINDPARTNER)[1] for sock, uid in players}
    assert list(partners.values()).count(0) == 1
    assert len(state.battles) == 3
    for uid, peer in partners.items():
        if peer:
            assert peer != uid and partners[peer] == uid


def test_invalid_and_fragmented_join_keep_stream_aligned(lobby):
    connect, _, _ = lobby
    a, _ = connect()
    b, _ = connect()
    menu(a)
    bad = bytes([Signal.ERROR, Error.BAD_INFO])
    assert send(a, Command.JOIN, bytes([255]) + CODE) == bad
    assert send(a, Command.JOIN, bytes([Lobby.PUBLIC]) + CODE) == bad
    assert send(a, Command.JOIN, bytes([Lobby.ROOM]) + CODE[:7] + bytes([10])) == bad
    # Zero is a valid digit in every position. A paused sender holds no lock.
    a.sendall(bytes([Command.JOIN, Lobby.TRADE, 0]))
    join(b, Lobby.ROOM, bytes(CODE_LENGTH))
    a.sendall(bytes(7) + bytes([Command.FINDPARTNER]))
    assert _read_response(a) == bytes([Command.JOIN])
    assert _read_response(a) == WAITING
    assert send(a, Command.JOIN, bytes([Lobby.TRADE]) + CODE) == bytes([Signal.ERROR, Error.BUSY])


def test_private_room_invite_does_not_swallow_previous_decline(lobby):
    connect, _, _ = lobby
    a, aid = connect()
    b, bid = connect()
    c, cid = connect()
    for sock in (a, b, c):
        join(sock, Lobby.ROOM)
    send(a, Command.TRADEUSER, bytes([bid]))
    send(b, Command.SETREPLY, bytes([Reply.REJECT]))
    send(c, Command.BATTLEUSER, bytes([aid]))
    # A is still polling the original invite when C's invitation arrives.
    assert send(a, Command.SETREPLY, bytes([Reply.WAIT])) == bytes([Signal.ERROR, Error.REJECTED])
    assert send(a, Command.LISTUSERS) == bytes([Signal.ASKBATTLE, cid])
    assert send(a, Command.SETREPLY, bytes([Reply.ACCEPT])) == bytes([Command.SETREPLY, cid, aid])


def test_room_disconnect_drops_code_and_does_not_publish_profile(lobby):
    connect, _, state = lobby
    a, aid = connect()
    b, bid = connect()
    before = state.users[aid].serialize_full()
    join(a, Lobby.ROOM)
    join(b, Lobby.ROOM)
    assert state.users[aid].serialize_full() == before
    assert repr(CODE) not in repr(state.users[aid])
    assert roster(b) == [aid, bid]
    a.shutdown(socket.SHUT_WR)
    assert a.recv(1) == b""
    assert roster(b) == [bid]
    assert state.user_repository.users[aid].lobby_code is None
    menu(b)
    assert not state.users[bid].lobby_code


def test_zero_code_and_menu_during_registration(lobby):
    connect, _, _ = lobby
    a, aid = connect(upload=False)
    b, bid = connect()
    menu(a)
    payload = bytes([Lobby.TRADE]) + bytes(CODE_LENGTH)
    assert send(a, Command.JOIN, payload) == bytes([Signal.ERROR, Error.BAD_INFO])
    _upload_profile(a, _build_sample_user(aid))
    assert send(a, Command.JOIN, payload) == bytes([Command.JOIN])
    join(b, Lobby.TRADE, bytes(CODE_LENGTH))
    assert send(a, Command.FINDPARTNER)[1] == bid
    assert send(b, Command.FINDPARTNER)[1] == aid
    confirm(a, aid, b, bid)


def test_leaving_a_room_during_an_invite_keeps_the_new_roster_separate(lobby):
    connect, _, state = lobby
    a, aid = connect()
    b, bid = connect()
    public, pid = connect()
    join(a, Lobby.ROOM)
    join(b, Lobby.ROOM)
    assert send(a, Command.BATTLEUSER, bytes([bid])) == bytes([Command.BATTLEUSER, 0])
    join(b, Lobby.PUBLIC, bytes(CODE_LENGTH))
    assert not state.battles
    assert send(a, Command.SETREPLY, bytes([Reply.WAIT])) == bytes([Signal.ERROR, Error.REJECTED])
    assert roster(a) == [aid]
    assert roster(public) == roster(b) == [bid, pid]
    check_hidden(b, aid)
    check_hidden(a, bid)
    join(b, Lobby.ROOM)
    assert roster(a) == [aid, bid]
    assert state.users[bid].pending_error == Error.OK


def test_late_trade_turn_cannot_reveal_or_cancel_the_next_code_match(lobby):
    connect, _, state = lobby
    a, aid = connect()
    b, bid = connect()
    c, cid = connect()
    join(a, Lobby.TRADE)
    join(b, Lobby.TRADE)
    confirm(a, aid, b, bid)
    assert send(a, Command.TRADETURN, bytes([1])) == bytes([Command.TRADETURN, 255])
    assert send(b, Command.TRADETURN, bytes([2])) == bytes([Command.TRADETURN, 1])
    # B finishes before A receives its turn. The same digits are reused.
    assert send(b, Command.STATUS) == bytes([Command.STATUS, bid])
    _upload_profile(b, _build_sample_user(bid))
    join(b, Lobby.TRADE)
    join(c, Lobby.TRADE)
    check_hidden(a, bid)
    check_hidden(a, cid)
    assert send(a, Command.TRADETURN, bytes([1])) == bytes([Command.TRADETURN, 2])
    assert len(state.battles) == 1
    assert send(b, Command.FINDPARTNER)[1] == cid
    confirm(b, bid, c, cid)
    check_hidden(a, bid)
