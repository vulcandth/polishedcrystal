"""Socket helpers shared by the legacy and code matchmaking tests."""

from __future__ import annotations

import socket
import threading

from netcode import constants
from netcode.metrics import InMemoryMetrics
from netcode.models import User
from netcode.server import serve
from netcode.settings import Settings
from netcode.state import ServerState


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
