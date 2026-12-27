# Polished Online link protocol

See [local setup and controls](../netcode/README.md) for the VibeEmu walkthrough. The cartridge and Python server share a byte-oriented request/response protocol on TCP port `57409`.

## Framing

A request starts with one command byte. Each command determines its own payload length. Responses start with **one length byte**, counting the command or signal and the following data. The length excludes itself. The cartridge issues one request at a time. TCP reads may split a response anywhere, even after the length alone. An empty adapter poll is distinct from a closed socket.

For example, the first Trainer sends `01` and receives `02 01 01`. A list with only this user starts with `10 05 01` and has one 14-byte entry. Values in the command table are hexadecimal. The response column omits the length byte.

| ID | Command | Request after ID | Response |
| --- | --- | --- | --- |
| 00 | DISCONNECT | — | No reply. The server closes the socket. |
| 01 | STATUS | — | `01 id`, with `00` for a full or closed lobby |
| 02 | WONDERTRADE | — | Reserved placeholder. The server queues and echoes 32 random bytes after `02`. The ROM does not use it. |
| 03 | SETINFO | chunk number, chunk bytes | `03` |
| 04 | GETINFO | target ID, chunk number | `04`, chunk bytes |
| 05 | LISTUSERS | — | `05 count`, then one entry per ready Trainer |
| 06 | BATTLEUSER | target ID | `06 00` while waiting, otherwise `06 host client` |
| 07 | TRADEUSER | target ID | `07 00` while waiting, otherwise `07 host client` |
| 08 | GETBATTLE | — | Reserved, currently returns unknown command |
| 09 | BATTLETURN | action byte | `09 FF` while waiting, otherwise `09 actions` and 15 random bytes |
| 0A | TRADETURN | action byte | `0A FF` while waiting, otherwise `0A peer_action` |
| 0B | SETREPLY | `00` accept, `01` reject, `02` wait | `0B 00` or `0B host client` |
| 0C | GETINFO_VER | target ID | `0C version` |

## Profiles and roster

Server IDs are single bytes from 1 to 255. They are independent of the two-byte in-game Trainer ID. The allocator skips live IDs when it wraps. The server reserves a slot at connection and the client sends STATUS followed by four acknowledged SETINFO messages.

| Chunk | Bytes | Contents in order |
| --- | --- | --- |
| 0 | 207 | Big-endian Trainer ID, party count (1–6), player gender (0–3), 11-byte name, four 48-byte party records |
| 1 | 228 | Two remaining party records, six 11-byte OT names, six 11-byte nicknames |
| 2 | 235 | First five 47-byte party mail records |
| 3 | 47 | Sixth mail record |

A complete profile is **717 bytes**. Chunk 0 starts a new upload. LISTUSERS, matchmaking and GETINFO only expose complete profiles. GETINFO_VER can report a partial update. Every successful chunk advances the version by one. Compare the low byte modulo 256.

Each roster entry contains a server ID, a big-endian Trainer ID and an 11-byte name. The one-byte length allows up to 18 entries, since `2 + 18 × 14 = 254`. The server returns them in connection order, including the caller. The cartridge omits its own ID, tracks the selected Trainer by server ID and shows four other Trainers per page.

## Invitations

1. BATTLEUSER or TRADEUSER creates a pending pair with the sender as host. The sender polls SETREPLY with WAIT.
2. The invitee's next LISTUSERS, BATTLEUSER or TRADEUSER can receive `86 host` (battle) or `87 host` (trade) in place of the normal response. There is no idle push. The server consumes the original command's entire request before returning the signal.
3. The invitee reads chunk 0 to display the name and Trainer ID, then sends SETREPLY. Mirroring the same invitation to the host also accepts it. The ROM can withdraw an invitation while waiting and automatically cancels unanswered outgoing invitations after about 30 seconds.
4. Once accepted, each console receives the host and client IDs, checks them against its selected partner and downloads all four chunks plus the version. The host uses the external serial clock role.
5. Rejection, withdrawal or a disconnect releases the pair. The remaining participant can receive the reason on its next reply or turn poll.

## Turns and cleanup

In a battle, the high nibble of the submitted byte gives the number of random bytes consumed since the previous turn. The low nibble gives the action. The first turn starts at zero consumed bytes. Both players must agree on the count and on whether they are requesting a refill (action `C`). A mismatch ends the battle. Both consoles receive the host's action in the high nibble, the client's action in the low nibble and the same 15 new random bytes. The console that polls later replays the same result.

A trade exchanges one byte per player per step. Slots are zero-based. `0F` is the legacy exit action. Both players next exchange votes (`01` cancel, `02` confirm). Only two confirmations start the transfer. After the animation, the ROM checks the partner's check byte before saving, uploads its updated party and waits for the peer's version to advance by four before fetching the party again. SETREPLY with WAIT checks whether the room is still open. REJECT leaves the room.

When returning to the lobby after a link, a console sends STATUS again and uploads a fresh profile. A pending last turn remains readable for the slower partner. Cleanup checks the pair ID so a late response cannot tear down a newer link. A disconnected client releases its session and roster slot. See [locking](netcode-locking.md) and [persistence](netcode-persistence.md).

## Errors

An error response replaces the command with `81` followed by one code. Code `00` means success internally. Timeouts and offline notices generated by the ROM are local.

| Code | Meaning |
| --- | --- |
| 01 | Unknown command |
| 02 | Unknown, incomplete or disconnected Trainer |
| 03 | Invalid profile or chunk |
| 04 | Incompatible versions (reserved) |
| 05 | Action unavailable in this session |
| 06 | Trainer busy |
| 07 | Invitation declined or link closed by the other Trainer |
| 08 | Battle out of sync |
