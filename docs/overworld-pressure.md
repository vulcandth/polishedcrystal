# Overworld sprite and palette pressure

`tools/overworld_pressure.py` audits this branch's Pikachu follower implementation.
It produces portable JSON and an offline interactive HTML report, with separate
comparisons for a visible follower and no follower. It does not modify the ROM,
source maps, or input save file.

There are two complementary modes:

- **Static scan:** find potential pressure at terrain-reachable player positions,
  including NPC movement, boulder pushes, map connections, weather, and emotes.
  These are conservative candidates, not proof that every contributing object
  can occupy its maximizing position simultaneously.
- **Emulator capture:** replay gameplay through the sibling `../vibeEmu` core and
  measure actual object/palette state and emitted OAM. This can confirm a static
  warning, identify palette slot reuse, and capture scripts that are actually
  exercised by the replay.

Literal NPC movement paths, bounded callback visibility states, audited object swaps,
and possible follower path crossings are included. Full scene/script execution
and collision confirmation still require replay.
A scan below all limits does **not** certify unvisited scripts or event states.

## Quick start

Requires Python 3.10+, RGBDS (`rgbasm` on PATH), and a matching ROM and `.sym` file
built from the current source checkout. The defaults are
`polishedcrystal-debug-3.2.3.gbc` and its `.sym`. Capture additionally requires Rust
and the dependency-free `vibe-emu-core` checkout in `../vibeEmu`.

```sh
# Current saved-game issue: move north toward Proton in Slowpoke Well.
python3 tools/overworld_pressure.py scan --map SlowpokeWellB1F --at 5 3 \
  --json /tmp/well-pressure.json --html /tmp/well-pressure.html

# Every map, every object time mask, including areas accessible using Surf.
python3 tools/overworld_pressure.py scan --all --surf \
  --json /tmp/all-pressure.json --html /tmp/all-pressure.html

# Replay Continue, then walk up and wait for the trainer's shock emote.
python3 tools/overworld_pressure.py capture \
  --save polishedcrystal-debug-3.2.3.sav --input up:16,wait:120 \
  --trace /tmp/proton.jsonl --json /tmp/proton-pressure.json \
  --html /tmp/proton-pressure.html

# Re-analyze that capture without recompiling the emulator helper.
python3 tools/overworld_pressure.py trace /tmp/proton.jsonl \
  --html /tmp/proton-pressure.html
```

Open the HTML file in a current browser with `DecompressionStream` support
(tested with Chromium). It is self-contained and makes no network requests.
The embedded data is compressed to keep the all-map file manageable.

The initial view lists **only maps with exceeded limits**, sorted by pressure.
Summary cards select a resource; filters narrow follower, weather, emote and
movement-effect scenarios. Search the map list or use Previous/Next case to jump
through problem peaks without opening every map.

The overview uses the ROM's map blocks, tiles, graphics banks, flips, roofs and
representative day/clear palettes. Runtime palette swaps, animations, and scripted
block changes may differ; this is context artwork, not an emulator screenshot.
Click a red problem cell to select the retained cases at that exact location.
Case links in the URL restore the map and case when reopened.

The zoomed scenario shows:

- **Solid mint rectangle:** the 160×144-pixel / 10×9-tile screen.
- **Dashed amber rectangle:** the engine's 12×11-tile object-loading area. The
  outer ring can retain object structs, palettes and emitted OAM even when all
  of their pixels are outside the screen. Visible pixels are accounted separately.
- **P / F / numbered markers:** player, Pikachu and map object indices.
- **! / G / W / S / D:** emote, grass, splash, shadow and boulder dust.
- **Pink horizontal line:** the maximizing scanline for a scanline case.
- **Orange/purple cells:** collision-driven glow areas.

Select an actor in the details panel to highlight its possible movement cells,
resolved scripted paths, and the origin of a fading glow. OAM rectangles show the
chosen facing/effect footprint. Filled markers contribute to the selected resource;
dotted markers show other candidates. Palette witnesses can omit redundant objects
that share an already-counted identity.

Each resource has its own maximizing placements. These are independent static
witnesses, not proof of a jointly reachable frame: unresolved event states, NPC timing,
effect timing and jump height can still make a combination impossible. The report
labels this explicitly; use `capture` to confirm it. In particular, a child effect's
maximizing phase/position can differ from its parent's independent bound.

Global build options precede the subcommand:

```sh
python3 tools/overworld_pressure.py --rom path/to/game.gbc --sym path/to/game.sym \
  --rgbasm /path/to/rgbasm --define SOME_BUILD_FLAG scan --map GoldenrodCity
```

Use the defines for the build being inspected. Rebuild after changing source
constants or map tables. ROM and symbol hashes are recorded and checked when
reading a trace; map header pointers and block lengths are also validated.

## Resource accounting

| Resource | Limit | Accounting |
| --- | ---: | --- |
| Horizontal sprites | 10 per scanline | Actual compiled facing footprints and 8-pixel OAM entries; alternative positions/facings are maximized, not added together. Entries with off-screen X still occupy the hardware scanline budget. |
| Overall OAM | 40 entries | Demand before the renderer truncates its output, including player, follower, map objects, emote, movement effects, and weather reservation. A usual 16×16 character uses four entries, two per occupied scanline. |
| Dynamic object palettes | 8 slots | Distinct normal/monster palette identity plus current and previous glow types; weather and fixed dual-map palette reservations consume capacity too. Repeated identities can share a slot. |

The object-struct limit also bounds map-object contributions. The dedicated
follower struct stays reserved in this branch even in the no-follower comparison.
A trainer emote needs a struct in addition to its trainer's struct. Independent
NPC movement alternatives cannot make one object consume several palette slots.

The follower is deliberately Pikachu, using the compiled Pikachu icon palette.
This does not assume other species have follower graphics. The default player
palette is `BLUE` (the current debug save); rerun with `--player-palette RED` or
another `PAL_OW_` suffix to compare other player choices.

### Reachability and movable objects

Player coordinates are zero-based map tile coordinates, matching `object_event`
and warp coordinates. Floods start from inbound warp destinations and Fly/blackout
spawns, then propagate across actual reachable map connection edges. They respect
land/water permissions, directional walls, ledge direction, ice/spin momentum,
diagonal stairs, permanent stationary
object collision, and large objects' 2×2 footprints. Holes and the wall tiles
skipped by ledge jumps are not standing positions; the ledge launch tile is. `--at X Y` rejects an inaccessible location.
`--surf` enables water traversal and assumes the necessary field moves are unlocked.

NPC wandering is bounded by its movement type and radius, collision permissions,
and permanent obstacles. Horizontal/vertical step phases and bounce offsets contribute to
scanline demand. Literal `applymovement` and `applyonemovement` paths are extracted
from map source, including locally scoped movement labels, repeated steps, jumps,
and explicit `moveobject` coordinates. Their positions extend the NPC envelope.
Script branches, sequences across separate calls, runtime starts and external/shared
movement labels are not fully interpreted. Unresolved commands/actors are listed
in each map's Script and visibility coverage panel and `script_warnings`. Boulders use a push search: the player must reach the square
behind each push. The search never pulls a boulder. It relaxes other movable and
conditional objects; it is not a solver for complete multi-boulder puzzles.

Connections have separate retained-object scenarios near the border. They do not
spawn every adjacent map's NPCs into an ordinary interior view. Connection offsets,
FakeRoute36's shortened strip, and split connections come from compiled records.
Cross-map objects with the same translated anchor and sprite are merged using the
game's reassociation rule. Co-located parts on the same map remain separate objects.

### Visibility and event compatibility

The analyzer explores bounded map callback branches (`checkevent`, `checkflag`,
weekday/variable reads, comparisons, calls/jumps, and direct visibility writes).
Local labels with or without a colon and shared callback labels are resolved.
Temporary map flags start cleared. Unsupported commands or exhausted exploration
budgets discard the callback's constraints and produce a coverage warning.
Local scripts that later write a visibility flag relax that callback constraint.

Both aquarium floors use the shared weekday/weekend callback. Each report case
contains one fish from each conditional pair, never both. Co-located objects
without a proven visibility rule remain separate, preserving multi-part sprites.

Adjacent hide/show swaps are also checked against initialization and all direct
source writers before inferring an exclusion. This covers Route 25's Kevin and
other before/after objects without relying on names or shared coordinates. Shared
persistent event states must agree across connected maps, including the Kevin
aliases on Cerulean Cape. Arbitrary assembly flag changes and indirect/shared
script mutations remain a replay limitation.

Each case records `visibility`: hidden object IDs, event constraints, weekday
conditions and source evidence. The HTML displays these in **Visibility state and
evidence** and removes hidden objects from the anchor overlay. Per-map
`visibility_profiles` and `visibility_warnings` describe coverage. Unresolved
flags still default to potentially present; full story progression, conditional
obstacles along a path and simultaneous NPC positions are not solved.

### Loaded objects versus rendered sprites

Normal overworld frames run `HandleMapObjects` / `HandleMapBackground`, which
call `_UpdateSprites` directly. Objects within the loaded anchor window can emit
OAM at **either** horizontal edge even when their pixels are entirely invisible.
`CheckCurSpriteCoveredByTextbox` belongs to `UpdateMapObjectDataAndSprites`, used
for menu/text/explicit refreshes; its x = -16…159 / y = -16…143 cull is **not**
applied to the normal-frame pressure bound.

A read-only vibeEmu replay from the debug save uses
`down:16,wait:12,left:16,wait:32`. The player stops at `(4,5)` in SlowpokeWellB1F.
At frame 764, two objects remain at pixel x = 160 (the right loading column):
eight OAM entries at hardware X = 168/176 and Y = 44…68 are still emitted after
waiting 32 frames. They consume two slots on each intersected scanline and draw
no screen pixels. `offscreen_oam_frame.json` preserves this ordinary gameplay
frame, with no memory relocation, as a regression fixture.

Game Boy OAM selection checks Y, not X, so horizontally invisible **emitted**
entries still consume the ten-sprite limit
([Pan Docs](https://raw.githubusercontent.com/gbdev/pandocs/master/src/OAM.md)).
The report keeps the hardware count and separately shows **entries intersecting
the screen** versus **horizontally invisible emitted entries** on the selected
line (`offscreen_scanline_entries`). A partially visible 8-pixel tile intersects
the screen only when its left edge is greater than -8 and less than 160.
All contributions share one player/camera position: moving toward one edge changes
the opposite edge's loading test too. Horizontal NPC step phases are represented;
placements from different player/camera positions are never summed.

Provide a JSON profile to narrow visibility or seed a known script-only entrance:

```json
{
  "hidden_events": ["EVENT_SLOWPOKE_WELL_ROCKETS"],
  "hidden_objects": ["SlowpokeWellB1F#2"],
  "seeds": {"NationalParkBugContest": [[35, 18]]}
}
```

Pass it with `--state profile.json`. `hidden_events` excludes objects whose event
flag is set; it accepts constant names or numeric IDs. `hidden_objects` uses the
report's `MapName#object_index` identifiers (first map NPC is index 2). Extra seeds
must themselves be traversable; use only entry positions verified from scripts or
a replay. Profile entries are assumptions, not automatic save-file extraction.
Maps with no entry seeds are explicitly skipped and are **not** declared safe.

### Weather, time, and emotes

- `--weather auto` compares clear conditions and a weather reservation only on
  maps referenced by the game's overcast/special weather rules. `off` disables
  it; `on` adds a weather stress scenario even on normally clear maps.
- `--weather-oam N` reserves N weather entries, default **1**, and one unshareable
  object palette slot. Static scanline stress puts those entries on the busiest
  row. This is a minimum weather-capacity check, not a simulation of every weather
  particle's location or lifetime. Increase N for a more demanding particle budget.
- `--time all` covers morning/day/night/evening object visibility masks (identical
  masks are evaluated once). A specific `--time day` etc. narrows the scan.
- `--emotes none,trainer` is the default: no emote plus eligible trainer sight
  emotes, respecting trainer range, fixed facing, and intervening fixed objects
  or follower. `--emotes none,any` adds a generic shock-palette emote over any
  visible NPC; it is a script stress scenario, not proof that NPC emits it.
- `--follower both` is the default; `on` and `off` narrow the comparisons.
  The static follower occupies an adjacent traversable, unoccupied land tile.
  If none exists, only the no-follower/stowed case applies.

### Glow and temporary movement effects

Palette identity includes normal/monster type, base palette ID, current glow, and
previous glow while fading. `GlowCollisions` is read from the ROM, including
`COLL_CAMPFIRE_GLOW → OBJ_GLOW_DAY`. A lit and unlit NPC may require separate slots
even if their base palette matches. Entering and leaving glow have distinct fade
identities; after a fade completes the stable identity can share a slot again.
The allocator distinguishes these identities even when a particular time-of-day
happens to produce identical RGB colors.

The static scan covers the player, follower, wandering NPCs and resolved scripted
paths. A four-step history conservatively covers the standard 15-frame fade at the
fastest four-frame walking speed. Scripted jump edges can carry a previous glow
across a non-walkable tile. Palette alternatives are maximized **one identity per
object**, never counted as multiple simultaneous slots on the same NPC. Long-lived
custom script fades and arbitrary runtime movement remain replay coverage.

`--effects auto` (default) adds movement-effect scenarios; `--effects none` keeps
the baseline without those scenarios. HTML has the corresponding Effects filter.
The analyzer reads each effect's compiled facing and normal palette identity:

| Effect | Eligible source | OAM entries |
| --- | --- | ---: |
| Shaking grass | Player or scripted NPC normal movement in long/tall grass | 2 |
| Puddle splash | Player or scripted NPC movement in puddles | 2 |
| Shadow | Player ledge jumps, resolved NPC jump paths, follower interaction/catch-up jumps | 2 |
| Boulder dust | A pushable boulder adjacent to the player with a valid next position | 4 |

`DoStepSideEffect` explicitly skips the follower. Ordinary NPC wandering uses a
separate movement path that does not call it; neither is assigned a grass/puddle
effect just for standing on those cells. The player only gets a shadow at a
reachable ledge jump, not arbitrarily on open ground. `FollowerScript` explicitly
uses `jump_in_place`, and follower catch-up uses `JumpStep`; both spawn shadows.
Each selected effect identifies its parent and trigger in the report. Script effect eligibility is a
conservative path envelope; custom slide/turn sequences need replay confirmation.

Combined effects consume object structs as well as OAM and palette slots. Budget
selection keeps an optional NPC and its effect together, permits at most one
boulder dust/push at a time, and shares identical effect palettes. Weather remains
a separate reservation. Actual traces naturally include any temporary object
that the game instantiated, including effects outside these static rules.

Follower shadows use coupled jump heights: the body is raised while the shadow
is live, so they are not added as a grounded body plus overlapping shadow. This
constraint covers follower interaction and fast catch-up jumps; slower scripted
NPC jumps retain their conservative envelope. The static effect scan does not yet
simulate other actor/effect phase coupling, every
Poké Ball/follower return animation, arbitrary simultaneous emotes, or particles
created by custom scene code. Those are additional replay/future-script cases.

## Observed traces

The Rust helper compiles against `../vibeEmu/crates/vibe-emu-core` into a temporary
directory. It loads a copy of save RAM using an in-memory cartridge with no save
path. Neither the source save nor the emulator checkout is written. Startup inputs
skip the title and choose Continue; a different menu or incompatible save may
require changing that startup sequence.

`--input` accepts comma-separated `button:frames` segments, with `+` for simultaneous
buttons: `right:16,wait:30,a:2,wait:60`. Available buttons are up/down/left/right,
a/b/start/select/wait. Inputs are limited to 100000 requested frames.

Samples are taken at `DoOverworldWeather.done`, after the overworld palette scan
and OAM generation. This avoids reporting temporary states halfway through palette
allocation. The JSONL stores object structs, palette IDs/types/glows, variable
sprites, OAM, and map/player state, plus ROM and symbol hashes. It contains no
party/save dump. A capture without a stable overworld sample fails explicitly.

Trace reports distinguish:

- **Observed object demand** reconstructed from the frame's actual facings,
  before OAM truncation; active/cooling weather adds a one-entry reserve.
- **Actual emitted OAM scanlines**, measured independently from all 40 shadow OAM
  entries. This is what catches actual hardware scanline overload.
- **Palette mismatches**, where an object's selected slot holds a different
  palette identity. The first witness and changes in affected objects are retained.
- **Without-follower counterfactual**, computed by removing struct 1 and its attached temporary effects from demand
  from that same observed frame. This does not rerun NPC behavior, trainer sight,
  or the palette allocator without the follower. Loaded slots remain the recorded
  ones, so its mismatch list is not a prediction of a fresh no-follower allocation.

The checked-in `tests/overworld_pressure/proton_frames.json` contains two minimal
snapshots from the current debug save replay, before and during Proton's emote.
The first requires 8 palettes; the second requires **9 with Pikachu / 8 without**,
and **40 OAM entries / 36 without**. This replay first shows slot 7 reused for the
emote while the boulder still requests its previous palette. The overwritten
object can differ with allocation history; the test establishes the capacity
problem, not that Pikachu is always the first affected object.

## Tests and integration

```sh
python3 -m unittest discover -s tests/overworld_pressure -v
```

An optional Chromium integration test exercises the actual HTML UI:

```sh
# Provide an existing Playwright installation through NODE_PATH if needed.
node tests/overworld_pressure/report_browser.cjs /tmp/all-pressure.html
```

Geometry/unit cases run without a ROM. Built-ROM integration cases run when the
default debug ROM exists. Coverage includes directed reachability, push access,
large-object footprints, cross-map deduplication, split/fake connections,
weather applicability, palette identity and matching, off-screen scanline behavior,
compressed data, and the observed Proton regression.

All subcommands accept `--fail-on-exceed`: exit 1 for an exceeded limit or observed
palette mismatch, 0 otherwise, and 2 for an input/build/capture error. Without this
flag, findings are reported with exit 0. Do not treat exit 0 as complete script
coverage. Reports are generated artifacts; keep them outside tracked source.

JSON schema version 2 has build hashes and limits at the root, with either `maps`
and `profile`, or `trace`. Static map records contain terrain, reachable cells,
connection records, visibility profiles/evidence, follower path replay candidates,
object/source references, per-scenario/resource peak `cases`,
and scenario-tagged `hotspots`. `location_cases` stores the exact-location witnesses
referenced by each hotspot's `case_ids`; `placements`, `actors`, `screen` and
`load_window` describe the selected scenario. Root `artwork` embeds PNG previews,
and `glow_types` labels the palette endpoints. JSONL capture format remains version 1. Trace records contain counts, maxima, and palette
failure witnesses. Each case states its confidence. Preserve that distinction in
any consuming UI.

## Follow-up work and known limits

The earlier [polished-atlas](https://github.com/vulcandth/polished-atlas) implementation
informed the scanline/movement approach. This tool uses compiled map records and
facing footprints, and adds dynamic palette accounting and observed traces. Its
JSON can feed an Atlas overlay without duplicating the analyzer in the frontend.

Future work should cover:

1. Extend bounded callback exploration to complete scene/script control flow,
   indirect flag writes, sprite/palette changes and block edits. Resolve
   script-only entrances and track trigger order and runtime positions.
2. Solve joint movement states, multiple boulder puzzles, and actual connected-map
   transition histories. Replay the new `follower_path_candidates` in vibeEmu
   to distinguish overlaps from blocked movement/deadlocks. The HTML lists literal
   NPC path landings with terrain-reachable adjacent player/follower positions;
   these are investigation targets, not confirmed collisions.
3. Resolve runtime variable sprites and arbitrary palette changes from a state
   profile. Static unresolved identities are called out in contributor notes.
4. Cover custom/long-duration fades, precise jump-height/effect phase coupling,
   custom player animation shapes, multiple simultaneous emotes, follower Poké Ball
   animations and each weather particle state. Current static coverage includes
   player/follower/NPC glow transitions and the movement effects described above.
5. Add saved replay suites for every confirmed finding and integrate the JSON into
   Atlas. Reports that occur only without a follower, or equally with and without
   one, should be tracked separately from follower regressions.

These omissions are not silently counted as zero risk. Current-map source block
data can differ from a script-modified layout; event profiles and traces are the
way to narrow a candidate until script exploration is implemented. Static movement
bounds can overestimate simultaneous pressure, while unmodeled script effects can
introduce additional pressure beyond those bounds.

## Manual false-positive review

The [review ledger](overworld-pressure-review.md) records the reviewed populations,
remaining uncertainties and before/after counts. Map-specific review notes appear
in the HTML case details. [Follower mitigation proposals](follower-pressure-mitigation-plan.md)
are separate from analyzer changes.

`reviewed_rules.json` contains source-backed event/object population limits that
the generic callback interpreter cannot yet prove. `reviewed.py` checks hashes of
the cited source files and the recorded direct map-script flag writers. Changed
evidence disables that rule and adds a coverage warning instead of silently
keeping an obsolete exclusion. Re-review the source before updating these hashes;
do not regenerate them merely to silence a warning. New indirect assembly flag
writes still require human review.

Rules enumerate compatible smaller populations too, since removing solid actors
can make additional player/follower locations accessible. Burned Tower's rule is
an object-count cap, not a false mutual-exclusion claim: live and stone versions
really do overlap during replacement. Full scene timing remains deferred.

After optional follower shadows were added to the engine, static movement-effect
cases remain **ungated demand bounds**. They show what an effect would request;
they do not simulate the runtime admission check. A denied optional shadow does
not cause the reported resource overflow. Use a new emulator capture to determine
actual post-fix behavior. Historical replay fixtures intentionally preserve the
original failures. See [the engine review](follower-engine-audit.md).
