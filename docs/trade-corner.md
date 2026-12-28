# Trade Corner

Talk to **Teala** at the Trade Corner on the **first floor of Goldenrod’s PokéCom Center**. You can leave a Pokémon with her and return later, even if the other player is offline. Both online options use the same account, paired save and deposit slot.

| Teala’s menu | What it does |
| --- | --- |
| **Wonder Trade** | The original offline Wonder Trade, including the GS Ball event. No adapter or account needed. |
| **Online Wonder** | Deposit a Pokémon for a surprise trade with another player. |
| **Trade Corner GTS** | Request a particular Pokémon or browse other players’ offers. |
| **Cancel** | Leave the desk. |

Live trades, battles, Link Codes and private rooms are still upstairs at Pokémon Centers. You can use all four as a guest.

![Teala’s menu](../screenshots/online-connected.png) ![GTS choices](../screenshots/online-corner.png)

## Browse the site

Choose **GTS listings** on the server’s website. **You get** is the Pokémon on offer. **You give** is what the other Trainer wants. Type part of either name or use both fields together. Choose a gender for the Pokémon you’ll receive and sort by level or listing age. **Next** and **Previous** keep your filters. You can share the filtered URL.

At Teala’s desk, choose **Trade Corner GTS → GTS Browse** to see the same open offers, newest first. To find a particular species, use **GTS Search** and look up the Pokémon under **You get**. Check both sides before trading. The site refreshes every 15 seconds and another player can match the offer in the meantime.

![Filtering GTS listings by the Pokémon you can give](../screenshots/online-gts.png)

**Activity** updates every five seconds. Sign in to browse available public Trainers in alphabetical order using **Previous** and **Next**. Each page shows up to 12 names. If the last page empties, the site shows the last remaining page. Guests see how many Trainers are available without seeing their names.

Choose a species in **Most wanted** to browse offers asking for it. A live battle or trade counts once both players accept. **No signal** means the game server has stopped sending updates or the site can’t read them. Open deposits still appear.

| Who can see it | Information and actions |
| --- | --- |
| Anyone | Open GTS listings, demand by species, available lobby size, player count and live battle and trade totals. |
| Signed-in Trainers | Available in-game names from **Browse Trainers**. Each Trainer can also see a **Your listing** marker on their own open offer. |
| The account owner | Pairing keys, revocation, account number, deposit details and pickup status. A Wonder Trade result stays secret until collection. |
| The paired game | Deposit, withdraw and collect through Teala. Browsing a listing won’t reserve a trade. |

The player count includes connected live profiles and signed-in visits to Teala. Website visitors don’t count. The site keeps account names off listings. It never lists players in private rooms, Link Code searches, active links or Teala’s menu. Room codes, Trainer IDs and party data stay off the public site.

![Page 2 in a test with 128 available Trainers](../screenshots/online-activity.png)

## Pair once

1. Use the account site for the **same server as your game**. You can do this on a phone. Create an account or sign in and select **Get pairing key**. Leave this page open.
2. At Teala’s desk choose **Online Wonder** or **Trade Corner GTS**. Agree to connect and save. If the service is unavailable, check that the server has Trade Corner enabled.
3. Confirm that this is the save you want to link. Enter the four rows from the website, including any leading zeroes. Use the D-pad to move, **A** to enter a character and **B** to erase. **B** on an empty key goes back. Check the rows and press **Start**.
4. The game saves a new credential. Look for **Paired** on the website. The GTS menu also shows your account number. Signing out of the website leaves the game paired.

![Website pairing keypad](../screenshots/online-pair.png)

The one-time key uses 0–9 and A–F. It expires after ten minutes, after use or when replaced. It works only on the Trade Corner keypad. Keep it private. You never enter your account password on the Game Boy.

The account supports one linked save, one current credential and one outstanding deposit. Keep a private backup of your **latest** save. Anyone with a copy may use its pairing. To retire a device, use **Revoke pairing** on the website. Reconnect the same save with a new key. Revocation leaves your deposit in place. If the initial connection broke after the website switched to Paired, revoke and repeat pairing.

## Choose a trade

For **Online Wonder**, choose one party member. The server shuffles eligible deposits from different accounts once both have waited at least 30 seconds. The result stays a surprise until pickup.

Choose **Trade Corner GTS** to post a listing, search for a species, or browse all offers.

- **GTS Deposit** — Pick your outgoing Pokémon first. It appears beside **Have**. Select the species you want in return, then choose **Either**, **Male** or **Female** when available. Teala holds your deposit while the server looks for a matching offer. You can go offline. Once it matches, return to Teala to collect.
- **GTS Search** — Select the species you want to receive and a gender if available. Press **Right** to see the next matching offer.
- **GTS Browse** — See open offers from other Trainers, newest first, four per page. Each Pokémon’s level appears beside its name. The **Give** line underneath shows what the other Trainer wants. Press **Up** or **Down** to move, **Left** or **Right** to change pages, **Start** to refresh and **A** to view an offer. On an empty list, **A** also refreshes.

Both Search and Browse show a **Get/Give** card. Press **Right** for the next offer, **B** to go back or **A** to choose a matching party member. Confirm **Save and trade?** to exchange both Pokémon in the same visit. The original Trainer can be offline.

![Have and Want in the GTS species picker](../screenshots/online-have-want.png) ![Four open GTS listings](../screenshots/online-browse.png) ![GTS listing](../screenshots/online-listing.png)

The species picker for Deposit and Search includes the full Polished Pokédex in alphabetical order. A Poké Ball marks a species you’ve caught. **Up** and **Down** move one entry, **Left** and **Right** move four, and **Select** jumps ahead fifty. The list wraps. Press **B** at the gender prompt to change species.

The layout follows the [Mobile Center’s Trade Corner](https://github.com/gb-mobile/pokecrystal-mobile-eng/blob/pokecrystal-mobile-eng/maps/GoldenrodPokecenter1F.asm) and its [Have/Want picker](https://github.com/gb-mobile/pokecrystal-mobile-eng/blob/pokecrystal-mobile-eng/mobile/mobile_46.asm#L6326-L6358). The [frame](../gfx/mobile/havewant.png) and [selection graphics](../gfx/mobile/havewant_select.png) adapt the supplied screenshot of the [mobile graphics](https://github.com/gb-mobile/pokecrystal-mobile-eng/blob/pokecrystal-mobile-eng/mobile/mobile_5f.asm#L83-L94). The game draws its own Pokémon miniatures, names and gender symbols.

## Deposit and collect

Leave at least one conscious, non-Egg party member behind. Remove held items first, including mail. Eggs and the special Spiky-eared Pichu are ineligible. If two party members have the same species, OT ID, DVs and personality data, box one first so the server can tell which one left your party.

The game saves your updated party and a trade receipt together before the server matches your Pokémon.

- **Accepting a GTS listing** plays the full trade animation. Your new Pokémon joins your party immediately and can evolve before the game saves again. If the offer is already gone when the server checks, your Pokémon stays in your party. If the offer disappears during the save, Teala returns your Pokémon in the same visit.
- **Posting a GTS listing or using Online Wonder** plays the sending animation. You can check the status on your account page. Even if a new listing matches an existing request immediately, the Trainer who posted it collects on a return visit.

To collect a deposit or recover an interrupted trade, return to Teala with an open party slot and choose **either online option**. She checks your deposit first. While waiting, press **A** and confirm to take it back. **B** leaves it in place. Once a trade has matched, it cannot be canceled. Press **A** to collect it in the game. The receiving half of the animation reveals your new Pokémon before any trade evolution. Taking back your own deposit skips the animation. The website never edits your party.

![Confirming Online Wonder](../screenshots/online-wonder.png) ![Waiting for a match](../screenshots/online-waiting.png) ![Trade ready](../screenshots/online-ready.png)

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

Open [GTS listings](http://127.0.0.1:57411/gts), [Activity](http://127.0.0.1:57411/activity) or [the local account page](http://127.0.0.1:57411/). Use `make online-local` and the [VibeEmu instructions](../netcode/README.md#try-it-on-one-computer). Use two independent accounts and saves to test the draw. Stop and restart the game server with the same file between deposits to test persistence.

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
