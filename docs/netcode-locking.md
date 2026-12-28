# Netcode locking guide

Each socket has one worker. Read the complete command with `ctx.require` before acquiring shared state locks. Return a response buffer and let the worker send it after the handler releases the locks. A client waiting to send a byte should never block the rest of the lobby.

- `ServerState.users_lock` protects the user and session dictionaries, connection ID allocation, roster membership, codes, deadlines, pairing transitions and pending errors. It is reentrant so disconnect and link cleanup can share the same code.
- `User.lock` protects a profile while it is updated or copied. `lock_users` acquires distinct users in ascending ID order and returns them in the requested order. Take the lobby lock first if both are needed. Profile-only handlers can take the individual lock alone.
- `ServerState.battles_lock` protects pair allocation and removal. Matchmaking takes it after the lobby and user locks.
- `Battle.lock` guards the two action slots, turn offsets, log and random data. Turn exchange holds the lobby lock across lookup, update and any required cleanup. Cleanup may briefly take the battle dictionary lock. Avoid waiting for a turn lock while holding the battle dictionary lock.

## Rooms and searches

Keep the lobby lock from the visibility check through the roster or profile copy. Otherwise a Trainer could change rooms between the check and the read. SETINFO updates the profile, readiness mask and roster identity under both the lobby and user locks, then releases both before optional disk writes. Roster reads hold the lobby lock through filtering, selection and copying the displayed cards. The connection’s worker keeps only that page’s IDs and opaque membership tokens. A token holds no reference to a disconnected user or their profile.

A room exists only through its members. JOIN scans at most 128 connections under the lobby lock. For a Link Code, it reserves the two users and clears both codes in the same critical section. An additional JOIN can only start or complete another pair. Both participants must accept before either can read the other's profile.

JOIN, FINDPARTNER and SETREPLY expire searches using a monotonic clock while holding the lobby lock. Matching starts a fresh confirmation deadline and the second acceptance clears both deadlines. A paused player cannot match a newly arriving Trainer after expiry. MENU, rejection and disconnect use the same pair cleanup, so there is no separate queue to drain or timer thread to stop.

## Shutdown and disconnects

`CommandContext.disconnect` delegates to `ServerState.handle_disconnect` before closing the socket. This removes the user and session and releases any pairing still associated with that user. `end_link` checks the opponent's current pair ID before modifying it. Normal completion can leave one uncollected turn until the second player catches up.

When the server stops, it shuts down all client sockets before joining workers. This also wakes idle clients and readers waiting for a partial command. The same worker cleanup path runs for normal logouts, errors and shutdown.

## Trade Corner

Each connection's worker owns the challenge, authenticated visit and private party snapshot. These stay separate from the shared lobby profile. Leaving the menu or requesting another challenge discards the visit. The guest roster never waits for a player to type a pairing key.

The game server and account site share a [SQLite database](netcode-persistence.md). Each trade operation opens a short transaction, checks the current account and device revision, and commits or rolls back before sending a reply. Matching updates both offers in the same write transaction. No lobby or battle lock is held during a database operation. A dedicated thread draws Wonder Trades even while players are offline. Slow database operations on that thread do not delay new guest connections. Shutdown signals the thread and waits for the current draw to finish.

## Activity refreshes

The website allows 256 open HTTP connections, leaving room for browsers to fetch more than one resource each. Its four workers check the session revision and read public GTS counts in the same SQLite transaction. They close the connection before reading the activity file and rendering the requested page.

A separate process-local lock covers the short file read, replacement or removal. It never overlaps the game state locks. Windows may briefly deny access during replacement across processes. Both sides retry sharing errors with up to 254 ms of delays. Persistent failures, invalid samples and expired data show **No signal**. The site never reuses a previous list of names.
