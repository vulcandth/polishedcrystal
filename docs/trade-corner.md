# Trade Corner

Trade Corner lets two players trade at different times. It runs on the same server as live battles, Link Codes and private rooms. Only Trade Corner uses an account. The separate offline Wonder Trade event and the live mobile trade screen keep their original behavior.

The [Japanese Mobile Center's Trade Corner](https://github.com/gb-mobile/pokecrystal-mobile-eng/wiki/Pok%C3%A9mon-Crystal-Mobile-Features#trade-corner-mobile-center) inspired the deposit, requested species and gender, and return visit. Here a player can also ask for a surprise or browse other players' offers.

![Online menu with Trade Corner](../screenshots/online-connected.png) ![Pair a save](../screenshots/online-pair.png) ![Trade choices](../screenshots/online-corner.png)

## Pair once

1. Use the account site for the **same server as your game**. You can do this on a phone. Create an account or sign in and select **Get pairing key**. Leave this page open.
2. In a Pokémon Center, go upstairs and speak to the right-hand attendant. Save, connect and choose **Trade Corner**. If it is missing, check that your game and server both support it and the operator has enabled the database.
3. Confirm that this is the save you want to link. Enter the four rows from the website, including any leading zeroes. Use the D-pad to move, **A** to enter a character and **B** to erase. **B** on an empty key goes back. Check the rows and press **Start**.
4. The game saves a new credential. Check that the account number in the game matches your page. The page updates automatically. Signing out of the website leaves the game paired.

The one-time key uses 0–9 and A–F. It expires after ten minutes, after use or when replaced. It works only on the Trade Corner keypad. Keep it private. You never enter your account password on the Game Boy.

The account supports one linked save, one current credential and one outstanding deposit. Keep a private backup of your **latest** save. Anyone with a copy may use its pairing. To retire a device, use **Revoke pairing** on the website. Reconnect the same save with a new key. Revocation leaves your deposit in place. If the initial connection broke after the website switched to Paired, revoke and repeat pairing.

## Choose a trade

| Choice | What happens |
| --- | --- |
| Wonder Trade | Choose one party member. The server shuffles eligible deposits from different accounts once both have waited at least 30 seconds. The result stays a surprise until pickup. |
| GTS Deposit | Choose the species you want and, where applicable, a gender preference. Pick your outgoing Pokémon. The server looks for reciprocal offers, including while you are offline. |
| GTS Search | Choose the species you want to receive. Use Right to cycle through listings, A to select one, and B to go back. Supply the requested Pokémon. If someone else takes the listing first, your Pokémon stays yours. |

For species selection use Up or Down for one entry, Left or Right for ten, and Select for fifty. The list wraps. The party screen shows nicknames and levels. Leave at least one conscious, non-Egg party member behind. Remove held items first, including mail. Eggs and the special Spiky-eared Pichu are ineligible. If two party members have the same species, OT ID, DVs and personality data, box one first so the server can tell which one left your party.

Confirming a deposit **saves and removes** the outgoing Pokémon. Wait for the save to finish. You may then disconnect. A match requires another player and has no guaranteed completion time. The account page shows the deposit and whether a pickup is available.

Revisit Trade Corner with an open party slot. While waiting, press **A** and confirm to take the deposit back. **B** leaves it in place. A completed trade cannot be canceled. Collect it in the game, where ordinary trade evolution rules apply. The website never edits your party.

![Searching for a random match](../screenshots/online-waiting.png) ![GTS listing](../screenshots/online-listing.png) ![Trade ready](../screenshots/online-ready.png)

The account page shows the original deposit while the server looks for a partner. It keeps a Wonder Trade result secret until you collect it.

![A paired save with an open Wonder Trade on the account site](../screenshots/online-account.png)

## Interrupted trades

Return with your latest save. The game and server reconcile the receipt before offering a new trade. If the original save did not finish, the server can discard an unactivated offer. If delivery was interrupted before saving, the same delivery is available again. After a successful save, the next connection can finish the acknowledgment. Avoid rolling back a save state or playing two copies of one paired save.

- **Sign-in failed** — Check the server and the key. For a lost pairing, revoke it and get a fresh key for the same save.
- **Bad reply** — Reconnect to check the saved receipt. The game rejected an invalid response. You can keep your pairing.
- **Wrong save** — Use the save that originally linked this account.
- **Receipt mismatch** — Load the latest save. Re-pairing does not replace missing receipts.
- **Offer changed** — Check the current status before retrying. The listing may have matched during selection.
- **Make room** — Put a party member in storage, save and return.
- **Connection lost** — Retry at normal speed. Fast-forward can use up the adapter's polls before the server replies.

## Run a local test

Use Python 3.10 or newer in a virtual environment. From the root of this repository, install the optional site and game server dependencies and initialize the database.

```sh
python -m pip install "./netcode[web]"
python -m netcode.accounts --database data/netcode/corner.sqlite init
```

Start these two commands in separate terminals from the same working directory. Both processes need access to the same local database and its neighboring pairing key file.

```sh
python -m netcode --host 127.0.0.1 --database data/netcode/corner.sqlite
python -m netcode.portal --database data/netcode/corner.sqlite
```

Open [the local account page](http://127.0.0.1:57411/). Use `make online-local` and the [VibeEmu instructions](../netcode/README.md#try-it-on-one-computer). Use two independent accounts and saves to test the draw. Stop and restart the game server with the same file between deposits to test persistence.

## Direct connections from a handheld

The game talks directly to a server over the adapter's TCP socket. No desktop helper, firmware modification, or TLS support in the adapter is needed. See [VibeEmu's Mobile Adapter settings](https://github.com/vulcandth/vibeEmu/blob/main/docs/DESKTOP.md#mobile-adapter-gb) and [PicoAdapterGB's Pico W implementation](https://github.com/zenaror/PicoAdapterGB). The phone can go offline after setup.

Use one of these example build commands with the operator's actual IPv4 address or DNS hostname. Replace the documentation addresses before building.

```sh
make online-server SERVER_IP=192.0.2.1
make online-server SERVER_HOST=trade.example.org SERVER_PORT=57409
```

The output is `polishedcrystal-server-3.3.0.gbc`. A custom hostname uses the adapter's DNS and has no upstream fallback. The default port is TCP 57409. Ordinary `make` retains the upstream destination. `127.0.0.1` on an adapter points to the adapter itself.

## Operator notes

- Run the game server on an interface reachable by the players. Set the matching `--port` if you changed it. `--database` or `PO_SERVER_DATABASE` enables Trade Corner. Without it, the server remains a standard-library-only guest server.
- Serve the account website over **HTTPS** for any remote user. Run `python -m netcode.portal --database data/netcode/corner.sqlite --public-host trade.example.org` behind a TLS reverse proxy on the same machine. The site listens on `127.0.0.1:57411`. Keep that port private. Pass the original Host, overwrite X-Forwarded-For with the actual client address and forward only HTTPS requests. Set the bare public hostname to match the browser. The proxy must serve the site at the root path and should not log request bodies or cache responses.
- Keep the database on a local filesystem outside the web root and any shared or synced folder. Restrict access to the service account. Follow the [backup and migration instructions](netcode-persistence.md). Restarting the site ends browser sessions. Pairings and deposits survive both processes restarting.
- Use `python -m netcode.accounts --database data/netcode/corner.sqlite revoke 1` for account 1. `disable` also ends web sessions and excludes its offers from matching. `enable` restores the account without pairing it. The website has no email recovery or storage bank.
- Review the [wire format and security limits](trade-corner-protocol.md) before any public rollout. Test your actual adapter, game build and network with disposable saves first.
