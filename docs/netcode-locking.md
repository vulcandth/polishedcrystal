# Netcode locking guide

Each socket has one worker. Read the complete command with `ctx.require` before acquiring shared state locks. Return a response buffer and let the worker send it after the handler releases the locks. A client waiting to send a byte should never block the rest of the lobby.

- `ServerState.users_lock` protects the user and session dictionaries, connection ID allocation, pairing transitions and pending errors. It is reentrant so disconnect and link cleanup can share the same code.
- `User.lock` protects a profile while it is updated or copied. `lock_users` acquires distinct users in ascending ID order and returns them in the requested order. Take the lobby lock first if both are needed. Profile-only handlers can take the individual lock alone.
- `ServerState.battles_lock` protects pair allocation and removal. Matchmaking takes it after the lobby and user locks.
- `Battle.lock` guards the two action slots, turn offsets, log and random data. Turn exchange holds the lobby lock across lookup, update and any required cleanup. Cleanup may briefly take the battle dictionary lock. Avoid waiting for a turn lock while holding the battle dictionary lock.

## Shutdown and disconnects

`CommandContext.disconnect` delegates to `ServerState.handle_disconnect` before closing the socket. This removes the user and session and releases any pairing still associated with that user. `end_link` checks the opponent's current pair ID before modifying it. Normal completion can leave one uncollected turn until the second player catches up.

When the server stops, it shuts down all client sockets before joining workers. This also wakes idle clients and readers waiting for a partial command. The same worker cleanup path runs for normal logouts, errors and shutdown.
