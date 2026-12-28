# Polished Online storage

## Trade Corner

`python -m netcode --database data/netcode/corner.sqlite` enables Trade Corner. Use the same path for the [website](trade-corner.md#run-a-local-test). The normal server needs no database for live play.

Run one game server per database. The game server shares anonymous counts and currently available public lobby names with the website through a private file next to the database, such as `corner.sqlite.po-activity`. Both processes need access to the same directory. The game server replaces this file when activity changes, refreshes it every eight seconds and removes it on clean shutdown. The site ignores samples older than 20 seconds. Leave this temporary file out of backups and outside the web root. It contains no account identifiers or private room names or codes.

Both services check the SQLite application ID and schema version at startup. `python -m netcode.accounts --database data/netcode/corner.sqlite init` runs the same checks and pending migrations without opening a listener. A foreign database or newer schema is rejected. Migrations are ordered in [database.py](../netcode/database.py) and run in a write transaction. Add a new migration for any change to an already shipped schema.

| Version | Contents |
| --- | --- |
| 1 | Accounts, Argon2id password hashes, session revisions, save bindings and last completed receipts |
| 2 | One outstanding offer per account, including the exact deposit, optional request and retryable delivery |
| 3 | Pairing seeds, credential handles, login counters, expiring one-time keys and rate-limit buckets |

Each operation owns its SQLite connection. Writes use `BEGIN IMMEDIATE` with synchronous commits. Both sides of a trade change state inside one transaction. The game server checks waiting Wonder Trades every two seconds, including when no clients are connected. After a restart the next draw uses the original creation times. GTS listings are checked when a reciprocal deposit activates.

### Back up and restore

1. Stop both services and wait for them to exit. Copy the database and the adjacent `corner.sqlite.pairing.key` to protected backups. Keep the key separate from the database backup. For an online database snapshot use SQLite's backup API instead of copying an open database file. A live snapshot may be older than a player's latest receipt.
2. Protect the key as a server credential. Losing or replacing it prevents validation of existing pairings. The database contains sensitive trainer and trade data even without the key. Neither file belongs in source control or a public directory.
3. Restore both files to a local directory with restricted access. Run `init` against a copy before upgrading production. Check the admin command and account site against the restored file and confirm a test account can resume a waiting trade.
4. A rollback can put the server behind a cartridge. Investigate a mismatched receipt before restoring or deleting data. Never manufacture a replacement delivery or discard a pending one based only on its age.

The application cannot perform a distributed transaction with a Game Boy save. [Receipt processing](trade-corner-protocol.md#save-and-retry) keeps unconfirmed deliveries retryable. Two copies of the same save or a lost save are outside that guarantee.

## Optional live-play logging

Live rooms, Link Codes, connections and turn state stay in memory. Restarting the service ends those sessions. `--enable-persistence` or `PO_SERVER_ENABLE_PERSISTENCE=1` independently enables diagnostic files for guest play. Choose a directory with `--persistence-dir` or `PO_SERVER_PERSISTENCE_DIR`. The default is `data/netcode`.

- `users/user_<id>.bin` contains the complete live profile, including OT names, nicknames and party mail. IDs are connection-scoped and reusable.
- `battles` and `trades` hold the turn logs. Limit access and define a retention period before enabling them.
- These files contain no pairing keys, secure Trade Corner payloads, room codes or search deadlines. They cannot restore a trade. The former placeholder `wondertrade.queue` held random data and has no import path.
