# Upgrading Polished Online

Use `python -m netcode` from the repository root or from an installed server package. Guest play is enabled by default. No accounts are created from Trainer names or live profile files.

1. Test the game and server together with `python -m pip install "./netcode[dev]"` and `python -m pytest netcode/tests`, then follow the [two-player checks](../netcode/README.md#checking-changes).
2. To add asynchronous trades, stop both services and back up any existing [Trade Corner data](netcode-persistence.md). Run `python -m netcode.accounts --database data/netcode/corner.sqlite init`. Running the command again on a current database leaves account and trade records intact.
3. Start the game server and account page with the same database path using the [operator guide](trade-corner.md#operator-notes). Check pairing, revocation, a pending deposit and a pickup on disposable saves.
4. To temporarily disable Trade Corner, stop the site and omit `--database` and `PO_SERVER_DATABASE` from the game service. Teala’s online options will report that Trade Corner is unavailable. Live play upstairs and offline Wonder Trade still work. Keep both the database and key file for later.

The optional filesystem log switch remains independent of Trade Corner. Legacy clients can still use guest play. See the [compatibility notes](netcode-compatibility.md).
