"""A fresh loopback server and managed client sockets for each test."""

from contextlib import ExitStack

import pytest

from netcode.settings import Settings
from netcode.state import ServerState
from netcode.storage import InMemoryUserRepository
from netcode.tests.server_helpers import _build_sample_user, _connect_client, _start_server, _upload_profile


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
