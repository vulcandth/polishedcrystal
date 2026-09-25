# Initial follower pressure audit

The static totals below are the original baseline, before literal script paths,
player/follower glow history and movement effects were added. They are retained
for comparison; regenerate the report for current findings. The observed Proton
replay remains valid. Expanded scans distinguish movement-effect candidates from
this baseline and expose unresolved script coverage.

Tool and reproduction commands: [overworld-pressure.md](overworld-pressure.md).
These findings use the debug ROM after follower fixes in commit `466453af5b`.
The analyzer adds diagnostics; it does not change the palette allocator or maps.

## Confirmed: Proton's shock emote exceeds palette capacity

Starting from the current debug save in SlowpokeWellB1F at `(5,4)`, replay
`up:16,wait:120`. At `(5,3)`, Proton's shock emote adds a ninth distinct palette
identity while Pikachu is visible. Removing the follower's demand from the same
frame reduces demand to eight.

| Frame state | Palettes / 8 | OAM entries / 40 |
| --- | ---: | ---: |
| Emote active, Pikachu visible | **9** | 40 |
| Same frame, follower demand removed | 8 | 36 |

The replay collected 92 stable overworld snapshots and detected palette slot
mismatches in 66. The first mismatch was the boulder requesting its original
palette after slot 7 had been reused for the emote palette. This confirms the
capacity problem behind the reported white Pikachu; allocation history determines
which object loses its palette first. No emitted-OAM scanline overflow occurred
in this replay. The save checksum was unchanged afterward.

The two before/during snapshots are checked in as a regression fixture. The
no-follower comparison is a demand calculation, not a separately executed replay.

A follow-up fix needs a policy decision: when nine identities are required, should
we change/reuse map object colors, reserve room for temporary effects, or temporarily
stow the follower? The prior gate allocation fix cannot create a ninth hardware
palette slot.

## Static candidates to investigate with the follower

The all-map profile uses all object time masks, Surf/field-move access, both
follower states, applicable weather with one OAM entry reserved, and trainer
emotes. Conditional objects are assumed potentially present. These maxima are
candidates, particularly where story visibility or runtime sprites are involved.

All of the following report a palette peak of **9/8** with the follower:

| Map | Player coordinate | Weather reserved | Trainer emote |
| --- | --- | --- | --- |
| Route39 | `(8,34)` | Yes | No |
| Route42 | `(27,11)` | Yes | No |
| BurnedTowerB1F | `(11,8)` | No | No |
| SlowpokeWellB1F | `(5,3)` | No | Yes — confirmed above |
| GoldenrodUnderground | `(8,30)` | No | Yes |
| Route37 | `(12,7)` | Yes | No |
| DanceTheatre | `(5,5)` | No | No |
| Route25 | `(25,6)` | Yes | Yes |
| BattleTower2F | `(12,3)` | No | No |

GoldenrodCity at `(30,17)` and GoldenrodHarbor at `(17,15)` also produce potential
**11/10 scanline** demand with Pikachu and the one-particle weather reservation.
These require checking actual particle alignment and simultaneous NPC positions.
GoldenrodHarborGate has no exceeded-limit candidate under this profile.

The scan reads all **611 maps**, with **114,195 terrain-reachable cells**, and
reports **70 exceeded peak cases**: 41 scanline, 20 total OAM, and 9 palette cases.
These are resource/scenario maxima, not 70 distinct confirmed bugs.

Three maps have no inferred entry seeds and are explicitly skipped:
`NationalParkBugContest`, `CinnabarLab`, and `Route22Past`. Their script entrances
need explicit verified seeds or future script exploration; they are not certified
safe. Script-driven block edits and event exclusivity also remain outside this
static coverage.

## Separate non-follower follow-up

The following maps have at least one static exceeded-limit candidate even in the
no-follower comparison. They should be investigated separately rather than treated
as follower regressions:

- BattleTower2F
- BlackthornGym2F
- BurnedTowerB1F
- CianwoodGym
- FuchsiaAquarium2F
- IndigoPlateauPokecenter1F
- LakeOfRage
- NavelRockRoof
- OlivinePort
- Route10North
- Route36NationalParkGate

For example, Route36NationalParkGate contains conditional contestants and mutually
exclusive officers. Its unrestricted bound overstates normal coexistence. Narrow
such candidates with event profiles or replay evidence before opening a game bug.
The generated JSON identifies each resource, position, contributing object,
source line, and scenario needed for that follow-up.

## Earlier expanded report (2026-09-24; before visibility/culling corrections)

The earlier expanded scan decoded all 611 maps and flagged 158 maps /
3187 player positions with at least one exceeded-limit candidate.
There are 402 exceeded resource/scenario peaks (295 scanline,
61 OAM, 46 palette). These include literal NPC script paths,
player/follower glow history, and terrain/movement effects; they are not all
confirmed game bugs. Filter Effects = None to inspect the baseline separately.

48 maps have unresolved literal script-path warnings. The
three maps without entry seeds remain explicit coverage gaps. Problem positions
link directly to their resource witnesses, map artwork, screen/loading boundaries,
actor envelopes, temporary effects and glow origins.

Validation: 33 Python regression tests, all-map generation, and Chromium UI
interaction tests. The observed Proton replay still reports 9 palette identities
with Pikachu versus 8 without, independently of the new static candidates.

## Confirmed: follower interaction shadow exceeds palette capacity

From the same debug save, replay `left:1,wait:8,a:2,wait:140`. The player turns
toward Pikachu and interacts without changing position `(5,4)`. The follower's
`jump_in_place` spawns a two-entry shadow; the player does not jump or spawn one.
At frame 751, the shadow's parent is follower struct 1 (`OBJECT_RANGE`).

| Interaction frame | Palettes / 8 | OAM entries / 40 |
| --- | ---: | ---: |
| Pikachu and its shadow | **9** | 38 |
| Follower and its attached effect removed | 7 | 32 |

The replay records 101 stable snapshots, 21 with palette mismatches, and no
actual emitted-OAM scanline overflow. The first mismatch is the boulder in struct
8: palette slot 7 has been reused for the gray shadow palette.
`follower_shadow_frame.json` preserves the
observed object/OAM/palette state, with a regression test for effect ownership.
The counterfactual now removes follower-owned temporary objects as well as the
follower; it still does not resimulate allocation or gameplay.

## Visibility and screen-edge accounting

Both aquarium floors now explore weekday/weekend callback states, and Route 25's
Kevin objects use an audited before/after exclusion shared with Cerulean Cape.
Ordinary no-effect aquarium scenarios no longer exceed a limit. The remaining
static aquarium peaks require a follower shadow and still need replay confirmation.
Unresolved callbacks stay visible as coverage gaps, never implicit safety proofs.

An ordinary vibeEmu replay (`down:16,wait:12,left:16,wait:32`) reaches `(4,5)`
in SlowpokeWellB1F. Frame 764 still emits eight fully invisible right-edge OAM
entries at X = 168/176, Y = 44…68. No memory manipulation is used for this fixture. The pixel culling helper
is specific to menu/refresh updates. Invisible entries actually emitted on either
edge still consume the hardware scanline limit; the HTML distinguishes
screen-intersecting entries from invisible emitted entries.
All actors share the selected player position, including the two screen edges.

The report also lists literal NPC path landings that could overlap a legally
positioned follower. These are future replay targets, not confirmed collisions.
Full script timing, indirect flag mutations and joint movement remain open work.

## Earlier visibility/culling report

With Surf/field-move access, all object time masks, both follower states, applicable
weather, trainer emotes and eligible effects, the updated report covers 611 maps
and 114,234 terrain-reachable cells. It flags 155 maps / 3,115 positions, with
389 exceeded resource/scenario peaks: 283 scanline, 61 OAM and 45 palette.
These remain static candidates, not confirmed simultaneous gameplay states.

There are 37 maps with unresolved callback commands and 48 with unresolved literal
movement paths. The same three script-entry maps remain skipped. Follower path
replay candidates are listed for 84 maps. The generated HTML exposes these gaps,
visibility evidence, hidden alternatives, effect triggers and the split between
visible pixels and hardware scanline demand.

Validation: 42 Python tests, the all-map scan, Chromium report interactions, the
ordinary walking OAM replay, and the follower interaction-shadow replay. The
original follower fixes remain in commit `466453af5b`; this task changes the audit
tool, tests and documentation, not the game or the input save.

## Manual false-positive review

The latest source review reduces the same profile from 155 to **70 flagged maps**,
3,115 to **947 positions**, and 389 to **200 exceeded peaks** (110 scanline,
46 OAM, 44 palette). The two observed Slowpoke Well palette failures remain.
Remaining bounds are candidates, not confirmed bugs.

See the [complete review and map ledger](overworld-pressure-review.md) for removed
combinations and retained uncertainties, and the
[follower mitigation proposal](follower-pressure-mitigation-plan.md) for suggested
code/map changes. The proposal has not been implemented in game code.
