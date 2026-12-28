# Polished Online

Visit the right-hand desk on the second floor of a Pokémon Center. The attendant checks for a Mobile Adapter and asks you to save. Once you connect, choose how to meet other Trainers.

![Polished Online menu](../screenshots/online-menu.png) ![Link Trade keypad](../screenshots/online-keypad.png) ![Partner confirmation](../screenshots/online-partner.png) ![Private Room](../screenshots/online-room.png)

**Play as a guest** for live battles, trades, rooms and Link Codes.

Talk to **Teala on the first floor of Goldenrod’s PokéCom Center**. Choose **Online Wonder** for a surprise or **Trade Corner GTS** to post or accept a listing. Both services need a [Trade Corner account](../docs/trade-corner.md). Use **GTS Browse** for all open listings or **GTS Search** for a specific species. Accepting an offer through either menu trades immediately. **GTS Deposit** and Online Wonder use a later visit for collection. **Wonder Trade** remains the original offline service.

![Teala’s menu](../screenshots/online-connected.png) ![Have and Want](../screenshots/online-have-want.png) ![Four open GTS listings](../screenshots/online-browse.png) ![GTS offer](../screenshots/online-listing.png) ![Pickup notification](../screenshots/online-ready.png)

## Play with a friend

1. Agree on **Battle** or **Trade** and pick eight digits together. Leading zeroes count. For example, enter `00791234` to see `0079 1234`.
2. Both players choose **Link Code**, choose the same activity, then enter the code and select **OK**. Either player can start. Both must be searching on the same server at the same time.
3. Check your partner's name and five-digit Trainer ID. If someone else used your code, decline and try another. Both players must accept before the link starts. A trade still requires a separate confirmation of the two Pokémon.

Press **B** to cancel a search. If nobody matches within a minute, check the activity and all eight digits, then try again. A finished link returns both players to the main online menu.

## Play with a group

Choose **Private Room** and enter an eight-digit code. The first player opens the room. Everyone else enters the same code to join. The code stays in the header so you can share it with friends. Only Trainers in that room appear in its list. Choose a Trainer to invite them to battle or trade.

You return to the same room after each link. Press **B** on the list to leave the room without disconnecting. The last player out closes the room. The same digits can be used again. Rooms and Link Codes are separate, even when the digits match.

For an open game, choose **Browse Trainers**. Anyone in the public lobby can send or receive an invitation. The server supports **128 simultaneous players** across the public lobby, menus, rooms, matches and Trade Corner.

Use **Left/Right** to turn pages and **Up/Down** to move one row at a time. Both wrap around. Each screen shows up to four other Trainers. In a full lobby you can reach all 127 peers in 32 pages. If someone above you leaves, the cursor follows your selected Trainer. An invitation can arrive from any page.

![Public roster](../screenshots/online-lobby.png) ![Last page in a 128-player test](../screenshots/online-roster-page.png) ![Battle invitation](../screenshots/online-invite.png) ![Mobile Trade](../screenshots/online-trade.png) ![Battle preview](../screenshots/online-matchup.png)

## Browse the Trade Corner website

**GTS listings** shows open offers and lets you search both sides of a trade. **Activity** shows online player and link counts, plus the most requested Pokémon. Anyone can browse these pages. Sign in to browse available public lobby names in alphabetical order, 12 per page. You can also pair a save and check your own trade. Players in private rooms and Link Code matches count anonymously. The [site guide](../docs/trade-corner.md#browse-the-site) covers the visibility rules.

## Compatibility and privacy

Codes require the game and server from this branch. A server that reports the menu command as unknown offers only the public lobby. Choose **Leave** or press **B** at that prompt to disconnect before sharing your profile. Older games can still connect in any slot and browse up to 17 other Trainers. Updated games automatically use the earlier list format on older servers.

Use a trusted server and share your code privately. Anyone with the same code can join the room or match with you. Live play uses plain TCP. When you join a live mode, the server receives a profile containing your Trainer ID, party, nicknames, OT names and party mail. In a public lobby or private room, other clients on that roster can request this profile. A Link Code partner sees only your name and ID until both of you accept. The server keeps codes in memory and omits them from stored profiles and turn logs.

Trade Corner uses [authenticated encryption](../docs/trade-corner-protocol.md) on the Game Boy. Use the one-time website key only on the pairing screen. Never share it as a Link Code or room code. The [setup guide](../docs/trade-corner.md#pair-once) covers linking, revocation and interrupted transfers.

## Try it on one computer

1. Use the [build instructions](../INSTALL.md) for this branch. Run `make online-local` in the repository root. This creates `polishedcrystal-local-3.3.0.gbc`, which connects to `127.0.0.1` on TCP port `57409`. The standard `make` target retains the upstream server address.
2. From the same directory, start the server with Python 3.10 or later. Leave this terminal open while playing.

   ```sh
   python -m netcode --host 127.0.0.1
   ```

3. Open two copies of the local build under different filenames in [VibeEmu](https://github.com/vulcandth/vibeemu). Use two separate, backed-up v3.3.0 saves. Each Trainer needs a party. To battle, each team needs at least one Pokémon with HP remaining. Keep both emulators running, including the one in the background. Use normal speed when connecting or trading. Fast-forward can exhaust the adapter’s retry window before the server answers.
4. In each window, open **Settings → Peripherals**, select **Mobile Adapter** as the serial device and choose **Apply and reconnect**. For independent adapter profiles, pass a different `--mobile-config <path>` to each instance. See [VibeEmu's Mobile Adapter guide](https://github.com/vulcandth/vibeemu/blob/main/docs/DESKTOP.md#mobile-adapter-gb).
5. Visit the desk in each game and try a Link Code together. To try the roster instead, select **Browse Trainers** in both games. A phone appears while you are alone and the list updates as other Trainers join.

The loopback address keeps this test server on your computer. It runs in memory by default. See [persistence](../docs/netcode-persistence.md) for optional storage.

To also try Wonder Trade or GTS, start the [game and account servers with a shared database](../docs/trade-corner.md#run-a-local-test). Use that game server in place of the command in step 2.

## Connect to a remote server

For a physical adapter or emulator, use the [direct server build](../docs/trade-corner.md#direct-connections-from-a-handheld) with the operator's address and port. The adapter connects over TCP. You can pair from a phone.

### Optional SSH forwarding on computers

If you already have SSH access to a shared machine with local port forwarding enabled, you can use the same `online-local` build on each computer. Run `python -m netcode --host 127.0.0.1` once on the shared machine. Each remote player can then open a terminal on their own computer and run the following command with their SSH login and host.

```sh
ssh -N -L 127.0.0.1:57409:127.0.0.1:57409 user@host
```

Keep that terminal open while playing. Leave the local port free for the tunnel by stopping any separate test server on the player's computer. If a player is on the server machine itself, they can connect directly with the local build.

## Controls

| Screen | Controls |
| --- | --- |
| Online menu | Up and Down select a destination. A opens it. B asks before going offline. |
| Link Code or room | Move with the D-pad. A picks a digit. Del or B erases the last digit. B on an empty code goes back. After eight digits, press A on OK or press Start. |
| Trade Corner (Goldenrod 1F) | Follow the [pairing and trading instructions](../docs/trade-corner.md). The 32-character setup key uses 0–9 and A–F. Press Start to submit. |
| Trainer list | Up and Down select a Trainer. Left and Right turn pages. A opens Battle or Trade, or refreshes an empty list. B goes back. On older servers, B opens Stay or Leave. |
| Invitation | Choose Accept or Decline with Up or Down and A. B declines an incoming invitation or cancels your outgoing request. |
| Battle | The preview shows both teams' available slots. Use the usual battle controls. Choosing Run forfeits the battle. A or B closes the result. |
| Mobile Trade | Use Up and Down to move through both parties and the Cancel row. A on a partner's Pokémon opens its summary. Select Cancel to leave the room. |
| Trade offer | Press A on your own Pokémon for Summary, then Right to highlight Trade and A to offer. B can withdraw while waiting for the other player. Review the two Pokémon and choose Trade or Cancel. Both players must confirm. |

Keep both games running until **Trade completed!** and the updated parties appear. The games save locally. A network interruption at the point of saving can leave the saves out of step.

## Checking changes

Install `python -m pip install "./netcode[dev]"` in a virtual environment. From the repository root, run `python -m pytest -q netcode/tests`. The guest server only needs the Python standard library. See the [wire format](../docs/netcode-protocol.md) and [locking guide](../docs/netcode-locking.md).

### Full-lobby load test

From the repository root, run the following with the development dependencies installed.

```sh
python -m netcode.tests.load_roster --seconds 120
```

This starts a temporary server on loopback with its own database. It connects 128 TCP clients at once, uploads their profiles, checks that the 129th connection is refused, and has every client verify all 127 peers. The first pass sends 4,096 page requests as fast as the clients can read them. Then each client polls once per second. Each phase reports median, 95th percentile, 99th percentile and maximum latency, plus the number of samples that took at least one second. It then pairs the players for 32 battles and 32 trades, checks ten turn exchanges per pair and verifies that everyone can return to the lobby. Finally it splits them into two 64-player private rooms and checks every page for cross-room names. Use `--seconds 0` to skip the paced phase.

Add `--website` to keep 128 HTTP connections open alongside the full lobby. The first wave includes both guest and signed-in views. The test then uses one disposable account to check the names on five synchronized refreshes at five-second intervals. Each viewer also checks their game connection. This measures browsing after authentication. It requires at least five seconds of lobby polling.

Timings include the local TCP clients and server on one machine. They exclude the Mobile Adapter, rendering and public network latency.

### VibeEmu checks

For a two-player check in VibeEmu, use disposable saves and try these steps.

- Enter different codes, then the same code with different activities. Check that neither matches. Cancel with B and try the same activity and code. Check both Trainer IDs and decline once before accepting.
- Put one player in a room and the other in the public lobby. They should be invisible to each other. Join the same room, finish a link, then leave the room and check the other list.
- Decline an invitation, cancel a second one, then send one in the opposite direction. Verify the selected name and ID on both screens.
- Open each party's summary. Cancel a proposed trade, then complete one. Check both updated parties in the room and again after loading the saves.
- Start a battle with a fainted first Pokémon. Check that both screens show the same healthy lead. If either party has fainted entirely, both players should return to the lobby.
- Battle, open a party summary mid-turn, then finish or forfeit. Verify the results agree and a rematch is available without leaving the desk.
- Disconnect one emulator during a pending invitation or before trade approval. Verify the other can return to the lobby, leave and reconnect.
- Open **Activity** in a signed-in window and a guest window. Join Browse Trainers, a private room and a Link Code battle. Only the first should list names, and only for signed-in viewers. Stop the game server to check the **No signal** state.
- Watch **GTS listings** in a guest window. Confirm a GTS offer appears after the save, then disappears on withdrawal or match. Check that Online Wonder never appears.
- At Teala’s desk on 1F, try Wonder Trade without an adapter. After the Elite Four, verify that the GS Ball event fires only once.
- With Trade Corner enabled, pair two different saves at Teala’s desk. Choose Online Wonder on each, make a deposit, disconnect and restart the server with the same database. Check both accounts, collect each delivery and reload the saves.
- In GTS Deposit, check that the selected Pokémon appears under Have. Scroll the alphabetical list past Zubat, check an extended species such as Annihilape and back out of the gender prompt. Make a matching deposit.
- In **GTS Search**, choose Abra and confirm a gender. Watch the whole transition to **Searching…** and the result. Try a species with no offers, a genderless species, and **Right** between two offers. The search frame and icons should stay visible while waiting, with no lobby tiles or white flash. Check **B** to leave and **A** to choose a party member.
- Open **GTS Browse** with an empty board. Post at least five offers on test accounts and refresh with **Start**. Check newest-first ordering against the site, move between pages with **Left** and **Right**, and use **A** to inspect a row. Verify that **B** returns to that row. Withdraw offers on the last page and refresh it.
- Post a GTS listing and take the owner offline. On the other save, accept that exact listing through **GTS Search** or **GTS Browse**. Confirm **Save and trade?** and verify one continuous exchange and a saved delivery without reconnecting. Check that only the owner still has a pickup. When the owner returns, only the incoming half should play.
- Reset the responding game during the animation and return with the latest save. Check that the same delivery can be collected once. Disconnect during the final save acknowledgment and verify that reconnecting never duplicates the Pokémon.
- Check GTS Deposit and Online Wonder for one outgoing animation after saving and one incoming animation at pickup. Verify the original Trainer and species before trade evolution. Canceling or reclaiming an unmatched deposit plays neither half.
- Test withdrawing an unmatched offer through the other online option, then try revoking a pairing. Confirm that guest play still works upstairs without a linked save and that a server without a database returns you to Teala.
