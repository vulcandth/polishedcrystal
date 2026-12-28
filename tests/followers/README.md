# Pikachu follower regressions

Build the debug ROM, then run the built assembly in the sibling vibeEmu core:

```sh
make -j4 debug
bash tests/followers/run.sh polishedcrystal-debug-3.3.0.gbc \
    polishedcrystal-debug-3.3.0.sym polishedcrystal-debug-3.3.0.sav
```

Requires Cargo and `rustc` with edition 2024 support. Set `VIBE_EMU_ROOT` to use another
vibeEmu checkout. The runner builds the emulator core with its locked dependencies and the tests
in a temporary directory, then removes the binaries. It does not modify vibeEmu,
the ROM, or the save. Always supply symbols from the same ROM build.

The optional third argument is specifically the debug save in Goldenrod City at
(4, 17), facing the harbor gate. Without it, the isolated routine tests run
and the saved-game test reports that it skipped its replay. The replay checks
Goldenrod → gate → harbor → gate → Goldenrod, including the first reveal step
after each doorway and opening/closing the Start menu.

The isolated fixtures clear WRAM, disable interrupts/LCD, and invoke actual ROM
routines using symbol addresses and a return sentinel. They cover palette
allocation on reveal, object-array bounds, trainer sight, warp movement,
moving NPCs on map connections, the Snowtop Mountain substitute, and map
rebuilds on Continue. The saved-game replay boots normally and drives joypad input.

# Findings and fixes

- **Wrong palette after entering a gate:** map setup skips hidden objects when
  allocating palettes. Pikachu is hidden for one step, then appeared without
  allocating its palette. Re-scan palettes when that step reveals the follower.
  Reproduced in the supplied save: the follower requested `$80` (yellow/red),
  but retained slot 0 containing the player's `$01` palette. It now gets a slot
  containing `$80` with the Pokémon palette-type bit set.
- **Incorrect trainer encounter blocking:** the separate follower check compared
  direction only, ignoring visibility, alignment, and distance. Include the
  follower in the existing object sight-line scan and remove the separate check.
  This also corrects that scan's end boundary. Tests cover a visible blocker,
  hidden/inactive followers, off-axis followers, and followers beyond either end
  of the sight line; they exercise both sight detection and encounter detection.
- **Write past the object array:** reserving player and follower slots moved
  `ClearObjectAssociations` to slot 2 but left its count at `NUM_OBJECT_STRUCTS - 1`.
  Its final write corrupted the high byte of `wStoneTableAddress`. The count now
  excludes both reserved slots. A sentinel test checks the adjacent memory.
- **Old movement surviving warps:** follower spin direction and queued jump/slide
  state persisted into a destination map. Clear both on warp, before positioning
  the follower. An isolated warp test seeds these states and verifies the reset.

All six regressions failed against the original debug ROM and passed after the
fixes. The debug build passes and uses nine fewer ROM bytes. The supplied save's
SHA-256 was identical before and after testing.

Pikachu remains the only follower sprite; these changes add no species assets or
save fields. The audit did not establish any unrelated bugs requiring a separate
issue. Full surf/Fly/ledge/spinner routes, scripted NPC sequences, crowded maps,
and every connected-map boundary remain outside this test coverage; the warp
state check is an isolated routine test, not a complete spinner-map playthrough.

## Optional follower shadows

Follower jumps now preflight an empty object struct, live facing OAM footprints
(including weather), the last emitted scanlines around the proposed shadow, and
an available or exactly matching gray palette. Palette sharing includes normal/
Pokémon type and current/previous glow identities. Disabled palette updates and
uninitialized visible footprints conservatively deny the cosmetic effect.
A failed check skips `SpawnShadow`; it never cancels the jump. Player/NPC shadows
retain their existing behavior.

The scanline check uses the current emitted frame and conservatively includes
the grounded follower. It is a spawn-time check, not a reservation against later
NPC movement or new essential effects during the shadow's lifetime. The palette
check refreshes existing owners before probing and does not allocate a ninth
identity for the follower shadow. Essential emote exhaustion remains separate.

The additional vibeEmu fixtures test full palettes, matching gray sharing,
fading/mon palette mismatches, OAM and weather capacity, full object storage,
horizontally invisible scanline entries, BC preservation, and player shadows.
The current Slowpoke Well save replay `left:1,wait:8,a:2,wait:140` produces 101
snapshots with zero palette mismatches after this change, versus 21 mismatch
frames before it. Pikachu still completes the three interaction jumps.

## Cycling Road dismount

The Bicycle handler used to start Pikachu's release before checking forced biking.
A rejected dismount therefore created an opening-ball object while the player
stayed on the bike. The forced-biking check now precedes the follower action.
The ROM fixture verifies no animation, follower-state change, or delay on refusal.

## Release when object storage is full

`SpawnPokeballOpening` could fail to allocate its temporary object while callers
left Pikachu invisible/in-ball. With no animation object, no final frame could
clear those flags. The spawn routine now checks storage before loading graphics
and completes release directly if necessary. Normal and fallback releases share
flag cleanup and refresh palettes. Fixtures cover a full 13-object pool and the
complete normal 12-step animation, including cleanup and preserved freeze state.

## Doorway reveal while biking

The one-step reveal after a warp previously ignored the player's Bike state and
opened Pikachu's ball on the next step. It now consumes the one-step reveal flag
but keeps the follower hidden/in-ball while biking. The existing dismount path
releases it. A ROM fixture reproduces the old unwanted ball spawn and checks that
walking/ordinary palette-reveal regressions still pass.
