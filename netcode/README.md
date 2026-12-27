# Polished Online

Meet other Trainers at the right-hand desk on the second floor of a Pokémon Center. The attendant checks for a Mobile Adapter and asks you to save. Once you're online you can invite another Trainer to battle or trade.

![Trainer list](../screenshots/online-lobby.png) ![Battle invitation](../screenshots/online-invite.png) ![Trade room](../screenshots/online-trade.png) ![Battle preview](../screenshots/online-matchup.png)

## Try it on one computer

1. Use the [build instructions](../INSTALL.md) for this branch. Run `make online-local` in the repository root. This creates `polishedcrystal-local-3.3.0.gbc`, which connects to `127.0.0.1` on TCP port `57409`. The standard `make` target retains the upstream server address.
2. From the same directory, start the server with Python 3.10 or later. Leave this terminal open while playing.

   ```sh
   python -m netcode --host 127.0.0.1
   ```

3. Open two copies of the local build under different filenames in [VibeEmu](https://github.com/vulcandth/vibeemu). Use two separate, backed-up v3.3.0 saves. Each Trainer needs a party. To battle, each team needs at least one Pokémon with HP remaining. Keep both emulators running, including the one in the background.
4. In each window, open **Settings → Peripherals**, select **Mobile Adapter** as the serial device and choose **Apply and reconnect**. For independent adapter profiles, pass a different `--mobile-config <path>` to each instance. See [VibeEmu's Mobile Adapter guide](https://github.com/vulcandth/vibeemu/blob/main/docs/DESKTOP.md#mobile-adapter-gb).
5. Visit the desk in each game. The first Trainer sees a phone while alone. The roster updates as other Trainers join. Check the five-digit Trainer ID when two names are alike.

Use this setup with trusted players. Other clients can request the uploaded profile, including Trainer ID, party data, nicknames, OT names and party mail. The protocol uses plain TCP. The explicit loopback address keeps this test server on your computer. The server runs in memory by default. See [persistence](../docs/netcode-persistence.md) for optional storage.

## Controls

| Screen | Controls |
| --- | --- |
| Lobby | Up and Down select a Trainer. Left and Right turn pages. A opens Battle or Trade, or refreshes an empty list. B opens Stay or Leave. |
| Invitation | Choose Accept or Decline with Up or Down and A. B declines an incoming invitation or cancels your outgoing request. |
| Battle | The preview shows both teams' available slots. Use the usual battle controls. Choosing Run forfeits the battle. A or B closes the result and returns to the lobby. |
| Mobile Trade | Use Up and Down to move through both parties and the Cancel row. A on a partner's Pokémon opens its summary. Select Cancel to leave the room. |
| Trade offer | Press A on your own Pokémon for Summary, then Right to highlight Trade and A to offer. B can withdraw while waiting for the other player. Review the two Pokémon and choose Trade or Cancel. Both players must confirm. |

Keep both games running until **Trade completed!** and the updated parties appear. The games save locally. A network interruption at the point of saving can leave the saves out of step.

## Checking changes

Run `python -m pytest -q netcode/tests` from the repository root with pytest installed. The server itself uses only the Python standard library. See the [wire format](../docs/netcode-protocol.md) and [locking guide](../docs/netcode-locking.md).

For a two-player check in VibeEmu, use disposable saves and try these steps.

- Decline an invitation, cancel a second one, then send one in the opposite direction. Verify the selected name and ID on both screens.
- Open each party's summary. Cancel a proposed trade, then complete one. Check both updated parties in the room and again after loading the saves.
- Start a battle with a fainted first Pokémon. Check that both screens show the same healthy lead. If either party has fainted entirely, both players should return to the lobby.
- Battle, open a party summary mid-turn, then finish or forfeit. Verify the results agree and a rematch is available without leaving the desk.
- Disconnect one emulator during a pending invitation or before trade approval. Verify the other can return to the lobby, leave and reconnect.
