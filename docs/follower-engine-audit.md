# Follower engine review

This pass follows the optional-shadow change. It focuses on Pikachu's existing
movement and visibility lifecycle; adding other follower species is outside scope.

## Confirmed and fixed

| Trigger | Previous behavior | Fix / regression |
| --- | --- | --- |
| Interact with Pikachu in the crowded Slowpoke Well save | Shadow allocation requested a ninth palette and recolored an existing object | Deny the optional shadow when object/OAM/scanline/palette checks fail; the three jumps still complete. Natural replay: 101 snapshots, zero mismatches (previously 21). |
| Try to dismount where biking is forced | `BikeFunction.GetOffBike` started follower release before rejecting dismount | Check forced biking first. The refusal fixture retains the stowed state, allocates no ball and changes no script delay. |
| Release Pikachu with all 13 object structs occupied | Ball allocation silently failed, leaving no animation to clear invisibility | Finish release without its cosmetic ball. Both fallback and normal animation share state cleanup and refresh palette ownership. |
| Take the first step after a warp while still biking | Doorway reveal spawned a release animation despite the Bicycle's stowed state | Consume the doorway reveal flag while retaining the stowed state; the normal dismount path handles release. |

The latter three failures were reproduced by executing the old assembly in
vibeEmu fixtures before applying each fix. They are routine-level reproductions,
not claims of complete gameplay replays for every trigger. Each fix has its own
commit and regression. The original gate replay needs the older Goldenrod save;
the current save is in Slowpoke Well, so that optional replay is skipped.

## Remaining follower review targets

- **Essential effect palettes:** Proton's trainer emote can still require nine
  identities. Optional shadow suppression does not fix an emote-only overflow.
  Poké Ball animations also need a capacity policy beyond the object-allocation
  fallback. See [the mitigation proposal](follower-pressure-mitigation-plan.md).
- **Changes after shadow spawn:** the scanline check examines the current emitted
  frame; it does not reserve capacity against NPC movement or essential effects
  later in the shadow's lifetime. Per-frame cosmetic admission would be a separate
  improvement. The static report still shows ungated resource-demand envelopes;
  a denied optional effect must not be interpreted as an observed overflow.
- **NPC interactions:** `GetNextTile` still has its `HideFollowerIfNPCBump` call
  commented out. That is a review target, not proof that every reported literal
  path collision occurs. Confirm scripted crossings before enabling that helper;
  its behavior and coordinate assumptions need their own tests.
- **Interrupted/repeated ball animations:** the trainer recovery hook recreates
  animations from ENTERING/EXITING flags. Review idempotence when a corresponding
  temporary object survives, and when a second stow/release request interrupts
  the first. The full-object fallback fixes the proved missing-object case only.
- **Explicit freeze across warps:** `MapPlayerCoordWarped` resets spin/queued
  movement but retains the explicit follower-freeze flag. Determine whether any
  scripts intentionally rely on that before changing its lifetime.

## Separate non-follower follow-up

`ApplyMovementToFollower` appends to the five-byte `wFollowMovementQueue` without
an explicit capacity check. This is the scripted NPC-follow queue; ordinary
Pikachu movement uses `MoveFollowNotExact`. Audit producer/consumer timing and
queue overflow separately before changing unrelated scene behavior.

The Makefile also shares object filenames between debug and normal builds.
Switching targets alone can reuse the previous configuration's objects; force
reassembly when validating both configurations. No build-system change is part
of this follower task.
