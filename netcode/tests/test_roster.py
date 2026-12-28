"""Screen-sized Trainer lists over real TCP, including roster churn."""

from netcode.constants import (
    ROSTER_PAGE_SIZE,
    TRAINER_CARD_SIZE,
    Command,
    Error,
    Lobby,
    Reply,
    Signal,
)
from netcode.tests.server_helpers import (
    _build_sample_user,
    _read_response,
    _upload_profile,
)
from netcode.tests.server_helpers import _send_and_receive as send
from netcode.tests.test_codes import CODE, OTHER, join, menu


def page(sock, cursor=None, anchor=0):
    if cursor is None:
        command = Command.LISTFIRST
        result = send(sock, command)
    else:
        command = Command.LISTPAGE
        result = send(sock, command, bytes([cursor, anchor]))
    assert result[0] == command
    total, selected, retained = result[1:4]
    assert selected < max(1, total)
    assert retained in (0, anchor)
    start = selected - selected % ROSTER_PAGE_SIZE
    count = min(ROSTER_PAGE_SIZE, total - start)
    assert len(result) == 4 + count * TRAINER_CARD_SIZE
    ids = list(result[4::TRAINER_CARD_SIZE])
    if retained:
        assert ids[selected - start] == retained
    return total, selected, retained, ids


def test_screen_follows_selection_across_a_departure_and_clamps(lobby):
    connect, _, _ = lobby
    viewer, _ = connect()
    assert page(viewer) == (0, 0, 0, [])
    users = [connect() for _ in range(9)]
    ids = [uid for _, uid in users]
    assert page(viewer, 0) == (9, 0, 0, ids[:4])
    assert page(viewer, 5) == (9, 5, 0, ids[4:8])
    # The first player leaves. The first row on screen two moves to screen one.
    menu(users[0][0])
    assert page(viewer, 4, ids[4]) == (8, 3, ids[4], ids[1:5])
    menu(users[4][0])
    assert page(viewer, 3, ids[4]) == (7, 3, 0, ids[1:4] + [ids[5]])
    assert page(viewer, 255) == (7, 6, 0, ids[6:])
    for sock, _ in users[1:]:
        menu(sock)
    assert page(viewer, 6, ids[-1]) == (0, 0, 0, [])


def test_recycled_id_or_new_membership_cannot_receive_stale_invite(lobby):
    connect, _, state = lobby
    viewer, _ = connect()
    peer, uid = connect()
    assert page(viewer) == (1, 0, 0, [uid])
    # Leave and rejoin without closing the socket.
    join(peer, Lobby.PUBLIC, bytes(8))
    unknown = bytes([Signal.ERROR, Error.UNKNOWN_USER])
    assert send(viewer, Command.BATTLEUSER, bytes([uid])) == unknown
    assert page(viewer, 0, uid) == (1, 0, 0, [uid])
    # Disconnect normally, then cycle through every remaining byte ID.
    peer.sendall(bytes([Command.DISCONNECT]))
    assert peer.recv(1) == b""
    for _ in range(253):
        state.handle_disconnect(state.add_user().user_id)
    replacement, new_id = connect()
    assert new_id == uid
    assert send(viewer, Command.TRADEUSER, bytes([uid])) == unknown
    assert page(viewer, 0, uid) == (1, 0, 0, [uid])
    assert page(viewer, 0, uid) == (1, 0, uid, [uid])
    assert send(viewer, Command.TRADEUSER, bytes([uid])) == bytes([Command.TRADEUSER, 0])
    assert send(replacement, Command.LISTFIRST)[0] == Signal.ASKTRADE


def test_pages_respect_room_codes_and_hide_partial_uploads(lobby):
    connect, _, _ = lobby
    viewer, _ = connect()
    public, pid = connect()
    connect(upload=False)
    room = [connect() for _ in range(6)]
    for sock, _ in room:
        join(sock, Lobby.ROOM, CODE)
    outsider, _ = connect()
    join(outsider, Lobby.ROOM, OTHER)
    search, _ = connect()
    join(search, Lobby.BATTLE, CODE)
    assert page(viewer) == (1, 0, 0, [pid])
    assert page(search) == (0, 0, 0, [])
    join(viewer, Lobby.ROOM, CODE)
    ids = [uid for _, uid in room]
    assert page(viewer) == (6, 0, 0, ids[:4])
    assert page(viewer, 4, pid) == (6, 4, 0, ids[4:])
    assert send(viewer, Command.BATTLEUSER, bytes([pid])) == bytes([Signal.ERROR, Error.UNKNOWN_USER])
    assert page(outsider) == (0, 0, 0, [])
    assert page(public) == (0, 0, 0, [])
    menu(viewer)
    assert page(viewer, 4, ids[-1]) == (0, 0, 0, [])


def test_incoming_invite_replaces_a_whole_page_request(lobby):
    connect, _, _ = lobby
    viewer, uid = connect()
    for _ in range(4):
        connect()
    host, hid = connect()
    assert hid not in page(viewer)[3]
    assert uid in page(host)[3]
    assert send(host, Command.BATTLEUSER, bytes([uid])) == bytes([Command.BATTLEUSER, 0])
    # Coalesce a page turn with a reply. Neither argument may become a command.
    viewer.sendall(bytes([Command.LISTPAGE, 4, 0, Command.SETREPLY, Reply.REJECT]))
    assert _read_response(viewer) == bytes([Signal.ASKBATTLE, hid])
    assert _read_response(viewer) == bytes([Command.SETREPLY, 0])
    assert page(viewer, 4) == (5, 4, 0, [hid])


def test_profile_refresh_retains_identity_until_a_visible_field_changes(lobby):
    connect, _, _ = lobby
    viewer, _ = connect()
    peer, uid = connect()
    assert page(viewer) == (1, 0, 0, [uid])
    profile = _build_sample_user(uid)
    profile.mons[0] ^= 1
    _upload_profile(peer, profile)
    assert page(viewer, 0, uid) == (1, 0, uid, [uid])

    for field in ("name", "otid"):
        if field == "name":
            profile.name[:3] = b"NEW"
        else:
            profile.otid += 1
        _upload_profile(peer, profile)
        assert send(viewer, Command.TRADEUSER, bytes([uid])) == bytes([Signal.ERROR, Error.UNKNOWN_USER])
        assert page(viewer, 0, uid) == (1, 0, 0, [uid])
        assert page(viewer, 0, uid) == (1, 0, uid, [uid])


def test_split_page_request_does_not_block_other_trainers(lobby):
    connect, _, _ = lobby
    viewer, uid = connect()
    peer, pid = connect()
    assert page(viewer) == (1, 0, 0, [pid])
    viewer.sendall(bytes([Command.LISTPAGE, 0]))
    assert page(peer) == (1, 0, 0, [uid])
    menu(peer)
    viewer.sendall(bytes([pid]))
    assert _read_response(viewer) == bytes([Command.LISTPAGE, 0, 0, 0])
