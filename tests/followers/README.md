# Pikachu follower regressions

Build the debug ROM, then run the built assembly in the sibling vibeEmu core:

```sh
make -j4 debug
tests/followers/run.sh polishedcrystal-debug-3.2.3.gbc \
    polishedcrystal-debug-3.2.3.sym polishedcrystal-debug-3.2.3.sav
```

Requires `rustc` with edition 2024 support. Set `VIBE_EMU_ROOT` to use another
vibeEmu checkout. The runner compiles the dependency-free emulator core and tests
in a temporary directory, then removes the binaries. It does not modify vibeEmu,
the ROM, or the save. Always supply symbols from the same ROM build.

The optional third argument is specifically the debug save in Goldenrod City at
(4, 17), facing the harbor gate. Without it, the five isolated routine tests run
and the saved-game test reports that it skipped its replay. The replay checks
Goldenrod → gate → harbor → gate → Goldenrod, including the first reveal step
after each doorway and opening/closing the Start menu.

The isolated fixtures clear WRAM, disable interrupts/LCD, and invoke actual ROM
routines using symbol addresses and a return sentinel. They cover palette
allocation on reveal, object-array bounds, trainer sight/encounters, and warp
movement state. The saved-game replay boots normally and drives joypad input.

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
