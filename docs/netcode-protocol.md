# Polished Online link protocol

See [local setup and controls](../netcode/README.md) for the VibeEmu walkthrough. The cartridge and Python server share a byte-oriented request/response protocol on TCP port `57409`.

## Framing

A request starts with one command byte. Each command determines its own payload length. Responses start with **one length byte**, counting the command or signal and the following data. The length excludes itself. The cartridge issues one request at a time. TCP reads may split a response anywhere, even after the length alone. An empty adapter poll is distinct from a closed socket.

For example, the first Trainer sends `01` and receives `02 01 01`. With no other Trainers, a LISTFIRST request (`12`) receives `04 12 00 00 00`. The legacy list starts with `10 05 01` and includes the caller’s 14-byte entry. Values in the command table are hexadecimal. The response column omits the length byte.

| ID | Command | Request after ID | Response |
| --- | --- | --- | --- |
| 00 | DISCONNECT | — | No reply. The server closes the socket. |
| 01 | STATUS | — | `01 id`, with `00` for a full or closed lobby |
| 02 | WONDERTRADE | — | Reserved, returns unknown command. Online Wonder Trade uses SECURE. |
| 03 | SETINFO | chunk number, chunk bytes | `03` |
| 04 | GETINFO | target ID, chunk number | `04`, chunk bytes |
| 05 | LISTUSERS | — | `05 count` and up to 18 entries including the caller (legacy) |
| 06 | BATTLEUSER | target ID | `06 00` while waiting, otherwise `06 host client` |
| 07 | TRADEUSER | target ID | `07 00` while waiting, otherwise `07 host client` |
| 08 | GETBATTLE | — | Reserved, currently returns unknown command |
| 09 | BATTLETURN | action byte | `09 FF` while waiting, otherwise `09 actions` and 15 random bytes |
| 0A | TRADETURN | action byte | `0A FF` while waiting, otherwise `0A peer_action` |
| 0B | SETREPLY | `00` accept, `01` reject, `02` wait | `0B 00` or `0B host client` |
| 0C | GETINFO_VER | target ID | `0C version` |
| 0D | MENU | — | `0D` |
| 0E | JOIN | destination, eight digits | `0E` |
| 0F | FINDPARTNER | — | `0F 00` while searching, otherwise `0F` and one 14-byte Trainer entry |
| 10 | CORNER | — | `10` and 16 challenge bytes when enabled and in MENU |
| 11 | SECURE | [Trade Corner record](trade-corner-protocol.md) | `11` and a sealed reply, or an error signal that ends the visit |
| 12 | LISTFIRST | — | `12 total cursor 00` and up to four Trainer entries |
| 13 | LISTPAGE | cursor, anchor ID | `13 total cursor retained_id` and up to four Trainer entries |

## Profiles and roster

Server IDs are single bytes from 1 to 255. They are independent of the two-byte in-game Trainer ID. The allocator skips live IDs when it wraps. The server reserves a slot at connection. On a new connection, the client sends STATUS and probes with MENU, keeping the Trainer out of the public roster.

- **Live lobby (2F)** — Wait until the player chooses a live destination before sending the four acknowledged SETINFO messages. A server without MENU requires the player’s consent to enter the public roster before the upload.
- **Teala (Goldenrod PokéCom Center 1F)** — After MENU, send the single-byte CORNER probe. Stay hidden and skip SETINFO for the entire visit. If either command is unsupported, show the unavailable message and disconnect.

Trade Corner takes its own encrypted party snapshot. A public profile, a lobby ID, a room code and a Trainer ID cannot authorize an account action. MENU and JOIN discard the secure visit.

Older clients skip MENU and default to the public roster. If the server answers MENU with `81 01`, the ROM asks before uploading a public profile. The single-byte probe keeps the stream aligned. Clients must wait for a successful MENU before sending JOIN.

| Chunk | Bytes | Contents in order |
| --- | --- | --- |
| 0 | 207 | Big-endian Trainer ID, party count (1–6), player gender (0–3), 11-byte name, four 48-byte party records |
| 1 | 228 | Two remaining party records, six 11-byte OT names, six 11-byte nicknames |
| 2 | 235 | First five 47-byte party mail records |
| 3 | 47 | Sixth mail record |

A complete profile is **717 bytes**. Chunk 0 starts a new upload. Roster requests, matchmaking and GETINFO only expose complete profiles. GETINFO_VER can report a partial update. Every successful chunk advances the version by one. Compare the low byte modulo 256.

Each roster entry is 14 bytes. It contains a server ID, a big-endian Trainer ID and an 11-byte name.

### Trainer pages

LISTFIRST selects the first other Trainer. LISTPAGE takes a zero-based cursor in the **entire** visible list and an anchor ID. Both replies count ready Trainers in connection order in the caller’s public lobby or private room, excluding the caller. At capacity this gives 127 peers across 32 pages. The empty response has zero total, cursor and retained ID.

- On a page turn, send the desired cursor and a zero anchor. The server clamps the cursor to the last remaining Trainer if necessary. Moving within the displayed page requires no request.
- On refresh, send the cursor and the selected server ID. If that Trainer from the previous page is still present, the reply gives their current position and echoes the ID, even if the page changed. Otherwise the retained ID is zero and the ROM discards a queued A press.
- The first index on the page is `cursor - cursor % 4`. Send `min(4, total - first)` whole entries. The length byte counts the four header bytes and entries, at most 60 bytes. For example, with nine peers, `13 08 00` requests the last page and receives `12 13 09 08 00` followed by one card.
- The server remembers the identities of just the last page for each connection. A new membership, a changed name or Trainer ID, or a recycled server ID invalidates a stale selection. The server checks this when retaining an anchor and when sending an invitation.

LISTFIRST is a one-byte capability probe. If a server replies `81 01` (unknown command), use LISTUSERS for the rest of that connection. Pre-MENU servers use LISTUSERS directly. Only send the two LISTPAGE arguments after a successful page response. Other errors and malformed replies do not trigger fallback.

Legacy LISTUSERS returns at most 18 entries (`2 + 18 × 14 = 254`). A visible caller always gets its own entry, even when it connected after the first 18 Trainers. Older games remove that entry and browse up to 17 peers locally.

## Choosing a destination

MENU leaves the current roster or cancels a search or pending invitation. An accepted link must finish first. JOIN requires the menu and a complete profile. Its eight digits are individual byte values `00` through `09`, in display order. Preserve leading zeroes. A trade search for `0079 1234` sends `0E 07 00 00 07 09 01 02 03 04`.

| Destination | Digits | Roster and matching |
| --- | --- | --- |
| `01` | Eight zeroes | Public roster |
| `03` | Room code | Roster of Trainers with this room code |
| `06` | Link Code | One battle partner with this code |
| `07` | Link Code | One trade partner with this code |

All zeroes are valid in every destination. The destination separates public play, rooms, battles and trades. All three list commands return an empty roster in the menu and during a direct match. BATTLEUSER and TRADEUSER require a shared roster. GETINFO and GETINFO_VER require either a shared roster or an accepted direct link with the target. Inaccessible IDs return the same error as unknown IDs.

A room has no owner or stored record. Members remain in it after a link. The last departure removes the room. All destinations share the same pool of 128 game connections, including visits to Teala. Browser sessions use no game slots.

## One-to-one Link Codes

1. JOIN reserves the first available search with the same activity and digits. The earlier searcher is the host. Pairing clears both codes immediately, so further players using the digits can form a separate pair.
2. Both players poll FINDPARTNER for a Trainer entry. No invitation signal is sent. Each sees a name and Trainer ID before choosing SETREPLY with ACCEPT or REJECT. WAIT polls for the other player's decision.
3. The second acceptance releases the host and client IDs to both participants and enables profile reads. From here the same download and turn rules apply as for invitations.
4. The server expires an unmatched search after 60 seconds. Pairing gives both players a fresh 60 seconds to confirm. The ROM also counts down a minute while searching and about 30 seconds after accepting. Rejection, cancellation, expiry, disconnect or the end of a link returns the remaining players to the menu.

## Invitations

1. BATTLEUSER or TRADEUSER creates a pending pair with the sender as host. The sender polls SETREPLY with WAIT.
2. The invitee's next LISTFIRST, LISTPAGE, LISTUSERS, BATTLEUSER or TRADEUSER can receive `86 host` (battle) or `87 host` (trade) in place of the normal response. There is no idle push. The server consumes the original command's entire request before returning the signal.
3. The invitee reads chunk 0 to display the name and Trainer ID, then sends SETREPLY. Mirroring the same invitation to the host also accepts it. The ROM can withdraw an invitation while waiting and automatically cancels unanswered outgoing invitations after about 30 seconds.
4. Once accepted, each console receives the host and client IDs, checks them against its selected partner and downloads all four chunks plus the version. The host uses the external serial clock role.
5. Rejection, withdrawal or a disconnect releases the pair. The remaining participant can receive the reason on its next reply or turn poll.

## Turns and cleanup

In a battle, the high nibble of the submitted byte gives the number of random bytes consumed since the previous turn. The low nibble gives the action. The first turn starts at zero consumed bytes. Both players must agree on the count and on whether they are requesting a refill (action `C`). A mismatch ends the battle. Both consoles receive the host's action in the high nibble, the client's action in the low nibble and the same 15 new random bytes. The console that polls later replays the same result.

A trade exchanges one byte per player per step. Slots are zero-based. `0F` is the legacy exit action. Both players next exchange votes (`01` cancel, `02` confirm). Only two confirmations start the transfer. After the animation, the ROM checks the partner's check byte before saving, uploads its updated party and waits for the peer's version to advance by four before fetching the party again. SETREPLY with WAIT checks whether the room is still open. REJECT leaves the room.

When returning to the lobby after a link, a console sends STATUS again and uploads a fresh profile. A pending last turn remains readable for the slower partner. Cleanup checks the pair ID so a late response cannot tear down a newer link. A disconnected client releases its session and roster slot. See [locking](netcode-locking.md) and [persistence](netcode-persistence.md).

## Errors

An error response replaces the command with `81` followed by one code. Code `00` means success internally. The ROM can also report a timeout locally when its own countdown runs out.

| Code | Meaning |
| --- | --- |
| 01 | Unknown command |
| 02 | Unknown, hidden, incomplete or disconnected Trainer |
| 03 | Invalid profile, chunk, destination or digits |
| 04 | Incompatible versions (reserved) |
| 05 | Action unavailable in this session |
| 06 | Trainer busy |
| 07 | Invitation declined or link closed by the other Trainer |
| 08 | Battle out of sync |
| 09 | Link Code search or confirmation expired |
