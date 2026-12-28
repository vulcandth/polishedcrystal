"""Activity exposes counts and currently available public names, never game profiles."""

import os
import time
from threading import Event

import pytest

from netcode import activity
from netcode.constants import Lobby
from netcode.database import Database
from netcode.models import LinkType, Session
from netcode.settings import Settings
from netcode.state import ServerState
from netcode.tests.server_helpers import _start_server
from netcode.tests.test_exchange import trainer


def test_only_available_public_names_and_accepted_links():
    state = ServerState()
    users = [trainer(i) for i in range(1, 11)]
    for user in users:
        state.register_user(user)
    # Never expose or count disconnected users and unfinished uploads.
    users[0].connected = False
    users[1].uploaded_chunks = 1
    users[2].leave_lobby()
    users[3].lobby = Lobby.ROOM
    users[3].lobby_code = b"12345678"
    users[4].lobby = Lobby.TRADE
    users[5].name[:] = b"\x8c\xa8\xb1\xa0\xc8\xe8\x53\x80\x81\x82\x83"  # Miraé8 + stale bytes
    battle = state.pair_users(users[6], users[7], LinkType.BATTLE)
    trade = state.pair_users(users[8], users[9], LinkType.TRADE)
    battle.accept(users[6].user_id)
    assert activity.snapshot(state) == activity.Activity(8, 0, 0, ("Miraé8",))
    battle.accept(users[7].user_id)
    trade.accept(users[8].user_id)
    trade.accept(users[9].user_id)
    assert activity.snapshot(state) == activity.Activity(8, 1, 1, ("Miraé8",))
    # A player may have finished while a last turn is still available for replay.
    users[6].battle_id = 0
    state.remove_user(users[9].user_id)
    assert activity.snapshot(state) == activity.Activity(7, 0, 0, ("H", "J", "Miraé8"))


def test_missing_stale_and_bad_samples_are_not_live(tmp_path):
    db = Database(tmp_path / "corner.sqlite")
    empty = activity.Activity(0, 0, 0, ())
    assert activity.read(db) is None
    activity.publish(db, empty)
    assert activity.read(db) == empty
    path = activity._path(db)
    expired = time.time() - activity.MAX_AGE - 1
    os.utime(path, (expired, expired))
    assert activity.read(db) is None
    for bad in (b"truncated", b"null", b"{}", b'{"online":1,"battles":0,"trades":0,"available":"private"}'):
        path.write_bytes(bad)
        assert activity.read(db) is None
    activity.publish(db, empty)
    activity.publish(db, None)
    assert activity.read(db) is None


def test_server_publishes_and_clears_snapshot(tmp_path, monkeypatch):
    db = Database(tmp_path / "corner.sqlite")
    state = ServerState()
    public = trainer(2)
    room = trainer(3)
    room.lobby = Lobby.ROOM
    room.lobby_code = b"47312345"
    state.register_user(public)
    state.register_user(room)
    state.attach_session(Session(None, public.user_id, peer_ip="192.0.2.1"))
    published = Event()
    publish = activity.publish

    def observe(database, sample):
        publish(database, sample)
        published.set()

    monkeypatch.setattr(activity, "publish", observe)
    settings = Settings(host="127.0.0.1", port=0, database=str(db.path))
    stop, thread = _start_server(state, settings)
    try:
        assert published.wait(5)
        assert activity.read(db) == activity.Activity(2, 0, 0, ("C",))
        raw = activity._path(db).read_text()
        for private in ("47312345", "192.0.2.1", '"D"', "otid", "account"):
            assert private not in raw
    finally:
        stop.set()
        thread.join(4)
    assert not thread.is_alive()
    assert not activity._path(db).exists()


def test_busy_reader_preserves_last_snapshot_and_cleans_up(tmp_path, monkeypatch):
    db = Database(tmp_path / "corner.sqlite")
    old = activity.Activity(1, 0, 0, ("Cora",))
    new = activity.Activity(0, 0, 0, ())
    activity.publish(db, old)
    path = activity._path(db)
    replace = type(path).replace
    blocked = 1

    def sharing_violation(source, target):
        nonlocal blocked
        if blocked:
            blocked -= 1
            raise PermissionError("busy")
        return replace(source, target)

    monkeypatch.setattr(type(path), "replace", sharing_violation)
    activity.publish(db, new)
    assert activity.read(db) == new
    blocked = 10
    with pytest.raises(PermissionError):
        activity.publish(db, old)
    assert activity.read(db) == new
    assert list(tmp_path.glob("*.po-activity")) == [path]


def test_full_lobby_with_escaped_names_fits_snapshot(tmp_path):
    db = Database(tmp_path / "corner.sqlite")
    sample = activity.Activity(128, 0, 0, ("É" * 10,) * 128)
    activity.publish(db, sample)
    assert activity.read(db) == sample
    activity._path(db).write_bytes(b" " * (activity.MAX_SAMPLE_BYTES + 1))
    assert activity.read(db) is None


def test_activity_reader_retries_brief_sharing_violation_without_reusing_names(tmp_path, monkeypatch):
    db = Database(tmp_path / "corner.sqlite")
    sample = activity.Activity(1, 0, 0, ("Mira",))
    activity.publish(db, sample)
    read = activity._read_sample
    blocked = 2

    def busy(path):
        nonlocal blocked
        if blocked:
            blocked -= 1
            raise PermissionError("busy")
        return read(path)

    monkeypatch.setattr(activity, "_read_sample", busy)
    assert activity.read(db) == sample
    blocked = 8
    assert activity.read(db) is None
    activity.publish(db, activity.Activity(0, 0, 0, ()))
    assert activity.read(db) == activity.Activity(0, 0, 0, ())
