# Follower pressure mitigation proposal

Start with the two reproduced palette failures in Slowpoke Well: Proton's shock
emote and Pikachu's interaction shadow. Both need nine palette identities while
only eight slots exist. The other static warnings are replay candidates; the
[manual review](overworld-pressure-review.md) explains which were removed and
which remain uncertain. The optional follower-shadow preflight is now implemented; denial skips the
shadow while retaining the jump. The remaining steps are proposals. See the
[follower engine review](follower-engine-audit.md) for implementation evidence
and the limits of the spawn-time check.

## 1. Give optional follower effects a safe failure path

Before `SpawnShadow` creates a follower-owned object, check that it can acquire an
object struct, its two OAM entries, and a compatible palette without displacing a
live palette. Include the current glow and any glow fade in palette compatibility.
If allocation cannot succeed, use an interaction without a jump (turn, cry, or
head movement). For a necessary catch-up/ledge jump, permit a shadowless jump;
keep movement and landing behavior intact.

This is the smallest targeted fix for the reproduced interaction failure. It
should be follower-specific initially. Player ledge shadows, trainer emotes and
NPC scene effects should retain their existing behavior. A shadow costs two OAM
entries but does not always cost another palette: another live object may already
use its exact palette. Removing a shadow also need not lower the busiest scanline,
because the raised follower body and its shadow occupy different rows.

Acceptance: replay the saved interaction repeatedly, with and without nearby glow
transitions. No live palette changes owner, no orphan shadow remains, and the
follower completes each movement even when the cosmetic effect is denied.

## 2. Handle essential emotes before allocating them

Proton's failure happens without a follower shadow, so step 1 cannot fix it.
Give essential map actors/emotes priority over the optional follower. Add a
capacity preflight before showing a trainer emote. If its new identity will not
fit, first discard follower cosmetics; if that is insufficient, temporarily stow
Pikachu and release its attached effects and palette references before allocating
the emote. A stow animation must not itself require unavailable capacity; provide
a direct-hide fallback for that situation.

Make allocation failure explicit instead of overwriting a palette used by another
live object. Count actual shared identities, including glow state, rather than
reserving a separate slot for every actor. The allocator is shared engine code;
keep this initial behavior policy confined to followers and record unrelated
allocator cases separately.

Acceptance: Proton's replay keeps the emote and all NPC colors correct, and the
follower returns after the event. Check gates/connections as well so the earlier
palette-transition fixes stay intact.

## 3. Restore the follower only when there is room

Use a temporary resource-stowed state distinct from the player's preference to
stow their follower. Wait until the script/effect has ended and a valid follower
cell and resource budget are available. Restore on a suitable step or stable
state change; avoid repeated hide/show as a particle appears or an NPC crosses a
campfire glow boundary. Never restore onto a solid NPC or an occupied boulder cell.

Consider object structs, 40 total OAM entries, 10 selected entries per scanline,
and eight object palettes separately. A palette check does not establish OAM
safety. Scanline checks must use the entries actually emitted, including loaded
objects outside the visible horizontal screen, and the current jump geometry.

## 4. Fix verified map hotspots individually

After a replay reproduces a remaining case, compare with its no-follower frame.
For scanline pressure, moving a permanent NPC to a different row may help; moving
it horizontally may leave it loaded and consuming the same scanline budget. For
palette pressure, reduce distinct compatible palettes or spread the population
outside a shared loading window. Ordinary recoloring does not guarantee palette
sharing when glow/fade states differ. For total OAM, reduce simultaneously loaded
sprite parts; large permanent doll displays could eventually use background tiles.

Prefer these small map changes over blanket follower bans. Use an explicit
area/scene stow rule only for a reproduced hotspot that cannot be addressed
acceptably with layout, palette sharing, or optional-effect suppression. Static
warnings alone should not become an area blacklist.

## Follow-up boundaries

Complete script timing and NPC/follower collision handling after this false-positive
pass. Prioritize Elm's Lab, Ilex Forest, Tin Tower, Cianwood Gym and the Rocket
scenes, where independent paths currently overstate simultaneous populations or
positions. Solve joint boulder arrangements separately. Keep failures that also
occur without the follower in a separate map/engine issue queue.
