# Polished Online compatibility

The live profile and turn formats remain compatible with the earlier server. `netcode/tests/test_compatibility.py` fixes representative byte sequences. Invitations use the same signals, the host action remains in the high nibble, and the two clients receive their own views of a turn.

| Combination | Behavior |
| --- | --- |
| Pre-menu client on the updated server | Uploads its profile directly into the public lobby. |
| Client using LISTUSERS on the updated server | Can connect in any of the 128 slots. Sees up to 17 other Trainers plus its own card. |
| Updated client on a server without pages | Uses the previous list format for the connection. |
| Updated client on a server with pages | Shows four other Trainers at a time, up to 127 in total. |
| Updated client on a pre-menu server | Upstairs, asks before uploading a public profile. Teala reports that Trade Corner is unavailable. |
| Updated client on a server with MENU only | Live play works upstairs. Teala reports that Trade Corner is unavailable. |
| Updated client on a server with Trade Corner | Teala on Goldenrod PokéCom Center 1F offers Online Wonder and Trade Corner GTS. Live activities upstairs still work as a guest. |

`engine/mobile/protocol.asm` sends one command at a time. A response begins with a one-byte count. Each handler reads exactly its expected bytes, even when a command arrives in fragments. For a live link, `PO_UploadProfile` sends acknowledged chunks 0–3. `PO_ListUsers` validates the roster count, response size and complete trainer entries.

The one-byte MENU, CORNER and LISTFIRST probes let a client learn capabilities without leaving extra request bytes on an older server's stream. Command `02` formerly echoed random placeholder data. It is reserved and returns unknown command. Real online Wonder Trade uses [authenticated records](trade-corner-protocol.md). A failed login never falls back to an anonymous deposit.

The save fields occupy reserved space and leave the surrounding v3.3.0 offsets intact. A paired save contains a private device key. Keep a separate backup before switching builds. Older software is unaware of these fields and may discard them. Finish or withdraw pending trades before downgrading.
