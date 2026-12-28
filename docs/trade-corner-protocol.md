# Direct Trade Corner protocol

This extension shares the [live TCP listener](netcode-protocol.md) with guest play. The game and the server are the two endpoints. VibeEmu and a standalone Mobile Adapter can both transport the bytes unmodified. The browser speaks HTTPS to the account service. It never needs access to the game socket.

## Identity and trust

A website account has a numeric ID. A successful setup binds it to the Trainer ID, normalized player name and a server-generated eight-byte save tag. None of those fields alone grants access. The account password is hashed with Argon2id and never appears in a game packet.

1. The website generates a ten-minute, single-use **128-bit setup key** and displays it as four rows of eight hexadecimal characters. A replacement supersedes the previous one. The user transfers the key by hand. The live lobby's eight-digit codes have a different purpose and never enter this protocol.
2. The game obtains a fresh challenge and proves possession with an encrypted PAIR request. The service consumes the setup key, checks or binds the save and installs a separate device key in the same transaction. The reply containing the new device key is encrypted with the setup key. The next record already uses the device key.
3. On every return, the game saves an incremented 32-bit connection counter before sending SIGNIN. The server requires a higher value than the previous successful sign-in for that credential. Counter zero is reserved for initial pairing. On exhaustion, pair again.
4. A successful login advances the account revision. The current revision, enabled flag, Trainer identity and save tag are checked inside each trade transaction. A new connection, replacement pairing or revocation invalidates older visits. No account session survives MENU, JOIN or a new challenge.

The database stores random seeds, public handles and counters. The service derives a 16-byte secret from the first 16 bytes of HMAC-SHA-256 under the separate server key, using `pair/` or `device/` followed by the 16-byte random seed. Setup keys and credential material stay out of URLs, browser cookies, server logs and guest profiles.

## Framing

All integers are unsigned, big-endian. Receive the full response using the existing one-byte length prefix. An absent adapter payload is a poll. A partial response never causes a request to be sent twice.

| Command | Request after command | Response after length |
| --- | --- | --- |
| `10` CORNER | Empty | `10` and 16 random challenge bytes when available |
| `11` SECURE | Record | `11` and record |

Only Teala’s Online Wonder and Trade Corner GTS options issue the one-byte CORNER probe after MENU. The probe has no account identifier. The upstairs live lobby skips it. The game obtains another challenge immediately before login. Only a hidden menu connection can use Trade Corner. A server without the service returns an error. Cleartext errors abort the operation and cannot trigger a party or receipt update.

A record consists of an eight-byte public handle, one-byte sealed length, 16-byte synthetic IV and ciphertext. The sealed length includes the IV and is 48–128 bytes in multiples of 16. The longest request including the command is **138 bytes**.

| Plain offset | Bytes | Field |
| --- | --- | --- |
| 0 | 16 | Server challenge, scoped to this socket and visit |
| 16 | 4 | Saved connection counter, zero for the entire initial visit |
| 20 | 2 | Sequence, starting at zero for PAIR or SIGNIN, then one per request |
| 22 | 1 | Operation, with bit 7 set only on replies |
| 23 | 1 | Exact payload length |
| 24 | 0–88 | Payload, then 0–15 zero bytes up to a multiple of 16 |

The game verifies the full tag, challenge, counter, sequence, direction, operation and expected size before reading the result. The server also rejects noncanonical padding. Authenticated replies start with one status byte. Success is `00` followed by the indicated result. A failure carries a single error byte and ends the visit. A failed record never authorizes a plaintext retry.

## Cryptographic profile

- A 16-byte pairing or device key feeds [SP 800-108 counter-mode KDF](https://csrc.nist.gov/pubs/sp/800/108/r1/upd1/final) with AES-128-CMAC. The three inputs are `BE32(i) || "PO-TC-1" || 00 || BE32(384)` for i = 1, 2, 3. The first eight bytes of block one form the public lookup handle. Blocks two and three form the 32-byte AES-SIV key.
- [RFC 5297 AES-SIV](https://www.rfc-editor.org/rfc/rfc5297) protects the entire padded plaintext including its context. There are no extra associated-data strings. With at least two complete blocks, the cartridge uses only the complete-block branch of [AES-CMAC](https://www.rfc-editor.org/rfc/rfc4493). The server uses `cryptography`'s `KBKDFCMAC` and `AESSIV` implementations.
- The SM83 uses only AES encryption, including on receipt. The lookup table, code and round-key storage are shared between KDF, authentication and counter mode. See [AES](../engine/mobile/aes.asm), [record processing](../engine/mobile/secure.asm), the [Python reference](../netcode/secure.py) and the [cross-implementation test vector](../netcode/tests/test_pairing.py).
- The design uses a high-entropy shared secret because the adapter exposes TCP and the cartridge lacks a reliable cryptographic random source. A fresh challenge and the saved counter handle replay. SIV also avoids depending on an infallible cartridge nonce source. There is **no forward secrecy**. Traffic timing, lengths and a stable public handle are visible. Only secure records have confidentiality and integrity protection. Guest play remains plaintext.
- These are application-specific protocol and SM83 implementations. They have no independent security audit. An edited ROM or copied save can act for the player until revocation. Record validation checks format and consistency. It cannot establish that a Pokémon was obtained legitimately. Keep credentials, saves and database backups private.

## Game Boy resource use

The cartridge reuses the mobile packet buffer for each record and 261 bytes of the unused opponent party buffer for AES scratch space. The pairing key, expanded keys and decrypted packet buffer are cleared on leaving the desk. Pairing and trade recovery occupy **39 bytes** in reserved save fields. The save file does not grow.

These measurements use the VibeEmu core and its bundled libmobile adapter with a local test server, a two-member party and a silent test build. Times are **emulated time**, rounded to the nearest millisecond. They exclude the adapter round trip, the UI, saving and key derivation. Physical adapter timings may differ.

| Operation | Request bytes | Seal request | Reply bytes | Verify and open reply |
| --- | ---: | ---: | ---: | ---: |
| Pair | 74 | 28 ms | 90 | 36 ms |
| Sync two party members | 90 | 35 ms | 74 | 27 ms |
| Deposit | 138 | 59 ms | 74 | 27 ms |
| Collect | 74 | 28 ms | 122 | 52 ms |

To reproduce the timings, measure elapsed display dots from `TC_Seal` to `PO_ExchangeData` and from `TC_Open` to `TC_Exchange.ok`. Divide by 4,194,304 for seconds. Byte counts include the command and exclude the reply's outer count byte. Key derivation took about 27 ms per key. Initial pairing derives two keys. Later logins derive one.

## Operations

| ID | Operation | Request payload | Success result after status |
| --- | --- | --- | --- |
| 01 | PAIR | save tag (8 zeroes for first use), Trainer ID (2), name (8) | account (2), save tag (8), device key (16) |
| 02 | SIGNIN | save tag (8), Trainer ID (2), name (8) | account (2), save tag (8), 16 zeroes |
| 03 | RECEIPT | phase (1), ticket (8), count (1), party summaries | status (1), card (7) |
| 04 | DEPOSIT | zero-based slot (1), query (11), record (70) | ticket (8) |
| 05 | SEARCH | query (11) | listing cursor (8), card (7), all zero for no result |
| 06 | COLLECT | ticket (8), withdraw flag (1) | disposition (1), record (70) |
| 07 | BROWSE | page number (2, starting at 1) | page (2), page count (2), row count (1), four listing slots (15 each) |

A summary is the low species byte, OT ID (2), DVs (3), personality and form (2, including the extended species bit), and current HP (2). Only DEPOSIT sends a complete Pokémon, comprising the 48-byte party struct, 11-byte nickname and 11-byte OT field. The last three OT bytes are game metadata. The authenticated snapshot is independent of SETINFO and contains no party mail.

A query is a two-byte species, a gender preference and an eight-byte cursor. Zero species and zero cursor mean Wonder Trade. A nonzero species and zero cursor create a GTS request. SEARCH and BROWSE return specific listings. Send the selected cursor with DEPOSIT to accept that exact offer. For BROWSE use the offered species and preference 0, including for genderless Pokémon. A card contains offered species (2), gender (1), level (1), requested species (2) and preference (1). Gender values are 0 for either, 1 for male, 2 for female and 3 for genderless. A listing cursor cannot be used as another account's pickup authorization.

BROWSE uses the same eligible listings and newest-first order as the website, excluding the requesting account. Each slot contains an eight-byte listing cursor and a seven-byte card. The 65-byte result is fixed in size. Unused slots are zero-filled. An empty board returns page 1 of 1 and zero rows. Each request reads a fresh snapshot and clamps a page beyond the end to the last available page. Page zero is invalid. The game can move among the four rows without another request.

## Save and retry

The v3.3.0 save layout is unchanged. The credential and counter use 20 reserved bytes after the map objects. A two-byte marker, eight-byte save tag, one-byte phase and eight-byte receipt occupy 19 reserved bytes after the fruit tree flags. The game writes these fields with the party to the checksummed main save and backup. The setup key and expanded round keys are transient.

| Cartridge phase | Server action |
| --- | --- |
| 0 idle | Check the previous ticket against the account. An abandoned staged offer can be discarded. |
| 1 deposited | Verify the ticket and removal of the submitted slot before activating a staged offer. Return 1 waiting, 2 matched or 3 returned, plus the deposit card. |
| 2 received | Retire a fetched delivery, record the completed ticket, and return idle. A repeated acknowledgment for the last ticket is safe. |

DEPOSIT stages a copy. The game removes the slot, saves phase 1 and sends RECEIPT before matching can begin. A reciprocal GTS match writes both outcomes atomically. If a selected listing disappears during the local save, the game can recover its original deposit. A concurrent cancellation can never change a matched result. COLLECT marks an immutable delivery as fetched, keeping it available until the game saves phase 2 and acknowledges. A stale receipt, missing slot, mismatched owner or full party cannot authorize a new delivery.

When the DEPOSIT query names a SEARCH or BROWSE result, the responder sends COLLECT with the new ticket and withdraw flag 0 on the same connection after the phase 1 reply. A match plays the full animation. A returned offer restores the original Pokémon without trade evolution. Both use the same phase 2 acknowledgment as a later pickup. The listing owner's receipt stays independent. A deposit without a listing cursor and Online Wonder both use a later visit for collection.

The additional error codes are `10` wrong save, `11` stale receipt, `12` ineligible Pokémon, `13` listing changed, `14` full party and `15` service unavailable. An unrecognized or expired credential returns generic `81 05`. Invalid, malformed or out-of-order records end the authenticated context.
