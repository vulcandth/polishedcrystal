# Manual pressure review — 2026-09-24

Reviewed the previous 155-map / 389-peak inventory by shared engine behavior,
object definitions, visibility writers and the suspicious story populations.
This pass corrects provably impossible combinations; it does not certify the
remaining independent movement/scene envelopes as playable simultaneous states.
No game code or save data changed in this pass. Script timing remains deferred.

| Same scan profile | Before | After |
| --- | ---: | ---: |
| Flagged maps | 155 | 70 |
| Flagged player positions | 3,115 | 947 |
| Exceeded resource/scenario peaks | 389 | 200 |
| Scanline peaks | 283 | 110 |
| OAM peaks | 61 | 46 |
| Palette peaks | 45 | 44 |

All 611 maps were regenerated with Surf access, four time masks, both follower
states, applicable weather, trainer emotes and movement effects. Peaks are
resource/scenario maxima, not distinct confirmed bugs. 85 formerly flagged maps
have no exceeded bound under this profile. Three maps still lack inferred entry
seeds: NationalParkBugContest, CinnabarLab and Route22Past. Their absence is not
proof of safety. Scene block edits, indirect flags and joint movement remain gaps.

## Corrections and supporting evidence

- **Follower shadow geometry:** `JumpInPlace`, `StepFunction_NPCJumpInPlace`,
  `MovementShadow` and follower `.BigStep` keep the body raised while its shadow
  is live. The saved interaction replay likewise shows offsets -4 through -12,
  with no live shadow alongside a grounded body. Coupling these footprints
  removes the common extra two sprites on the same scanline. The two shadow OAM
  entries and its palette demand remain. This rule does not cover slow NPC jumps.
- **Battle Tower 2F:** six partners replace the generic visitors at their positions.
  Auditing each hide/show transition across its pause/fade produces 64 compatible
  populations. The Pikachu accompanying a generic visitor follows that visitor's
  event; it is not double-counted with the replacement partner.
- **Navel Rock / Route 10:** one player-gender stand-in is selected. Leaf disappears
  before the Navel Rock ending stand-in appears. Do not add all avatar variants.
- **Radio Tower:** takeover, original civilians and post-takeover replacements
  obey distinct exclusions. Normal civilians may coexist with the post-takeover
  population; only proven incompatible pairs are removed.
- **Contest gate:** selection hides five of ten contestants. The results routines
  copy only the remaining five. Smaller populations are also retained to avoid
  forcing solid NPCs onto otherwise accessible player/follower positions.
- **Tin Tower:** the two Wise Trio layouts are alternatives selected in the object
  callback. Beast/Eusine timing remains unresolved.
- **Kurt's House:** callback replacements hide one Kurt before showing the other.
  The Slowpoke Well restore precedes ball-making; other external writes hide him.
- **Burned Tower:** each live beast appears five frames before its stone version
  disappears. Four beast objects can coexist, but six cannot. The new cap preserves
  overlapping pairs and all smaller populations, rather than declaring the two
  entire sets exclusive.
- **Fast Ship:** first-trip/eastbound/westbound passengers are separate cohorts.
  Port scripts choose the population before entry; the first cohort is retired
  when leaving the initial voyage at Vermilion.
- **Indigo Plateau:** weekday/final-Lyra branches select one rival visitor and
  remove it before returning control. Rival and Lyra cannot form one crowd.

Source-backed constraints and exact evidence hashes are in
[`reviewed_rules.json`](../tools/overworld_pressure/reviewed_rules.json). Source
changes or additional recorded direct map writers disable the affected constraint
with a warning. The aquarium weekday and Route 25/Cerulean Cape swap regressions
remain in place. The report displays the rule evidence and map review notes.

## Cases deliberately retained

Team Rocket Base B2F explicitly appears both bosses from the same staging cell.
Lake of Rage's result-$1 branch skips removing Gyarados before appearing Lance.
Burned Tower and Cianwood Gym have appear-before-disappear transitions. Large
Celadon dolls consist of separate permanent sprite parts. None of these can be
removed solely because coordinates or graphics look duplicated.

The ordinary walking replay also still emits fully invisible edge entries.
Those entries participate in hardware scanline selection by Y, even when their
X does not intersect the screen. The report distinguishes visible pixels from
hardware selection; this review does not discard that measured behavior.

Only the two saved-game **Slowpoke Well palette failures** are confirmed here:
Proton's emote (9 palettes with Pikachu versus 8 without), and Pikachu's interaction
shadow (9 versus 7 when Pikachu and its shadow are removed from demand). The
larger static peaks on that same map are not automatically confirmed by them.

The [mitigation proposal](follower-pressure-mitigation-plan.md) starts with those
reproductions. The table below is a review queue, not a map blacklist.

## Remaining map inventory

Each row gives the resource maxima across its scenarios. Map-specific source
findings follow the table. Outdoor rows without a special note retain possible
weather/effect alignment and NPC movement; a weather reserve is not an observed
particle on the maximizing line. Other unannotated rows have no proven population
exclusion from this pass. Their selected positions still need runtime confirmation.

| Map | Remaining peaks (limit: scanline 10, OAM 40, palettes 8) | Review |
| --- | --- | --- |
| AzaleaTown | scanline 13, oam 43, palettes 9 | also without follower |
| BattleTower2F | palettes 9 | source note below |
| BlackthornGym2F | scanline 16, oam 46 | source note below; also without follower |
| BurnedTowerB1F | scanline 12, palettes 10 | source note below |
| CeladonDeptStore3F | scanline 12, oam 42, palettes 9 | source note below |
| CeladonGym | oam 42 | source note below |
| CeladonHomeDecorStore4F | scanline 12, oam 46 | source note below |
| CeladonUniversityLibrary1F | oam 42 | source note below |
| CeruleanCape | scanline 11 | replay candidate |
| CeruleanGym | oam 42 | source note below |
| CherrygroveCity | scanline 11 | replay candidate |
| CianwoodGym | scanline 14, oam 50 | source note below; also without follower |
| CinnabarVolcano1F | scanline 12 | source note below |
| DanceTheatre | oam 42, palettes 10 | source note below |
| DimCave4F | scanline 12 | source note below |
| EcruteakCity | scanline 11, palettes 9 | replay candidate |
| EcruteakShrineInside | scanline 12 | source note below |
| ElmsLab | scanline 16 | source note below; also without follower |
| FuchsiaAquarium1F | palettes 9 | source note below |
| GiovannisCave | scanline 12 | source note below |
| GoldenrodGameCorner | oam 42 | source note below |
| GoldenrodHarbor | scanline 11 | replay candidate |
| GoldenrodPokecomCenter1F | palettes 9 | source note below |
| GoldenrodPokecomCenterOffice | scanline 12, oam 42, palettes 9 | source note below |
| GoldenrodUnderground | palettes 9 | replay candidate |
| IcePathB1F | scanline 14 | source note below; also without follower |
| IlexForest | scanline 14, oam 46 | source note below; also without follower |
| IndigoPlateauPokecenter1F | scanline 12 | source note below |
| LakeOfRage | oam 47 | source note below; also without follower |
| LuckyIsland | palettes 9 | replay candidate |
| MahoganyMart1F | scanline 12 | source note below |
| MountMoonSquare | scanline 13 | source note below; also without follower |
| NationalPark | scanline 11 | replay candidate |
| NewBarkTown | scanline 11 | replay candidate |
| OlivinePort | scanline 11 | replay candidate |
| RockTunnel2F | scanline 12 | source note below |
| Route10North | scanline 11 | source note below |
| Route11 | scanline 11, palettes 9 | replay candidate |
| Route13 | scanline 11 | replay candidate |
| Route15 | scanline 11, oam 41, palettes 9 | replay candidate |
| Route19 | scanline 11 | replay candidate |
| Route25 | scanline 11, oam 43, palettes 10 | replay candidate |
| Route27 | scanline 11 | replay candidate |
| Route29 | scanline 11 | replay candidate |
| Route3 | scanline 11 | replay candidate |
| Route30 | scanline 11, oam 43, palettes 9 | replay candidate |
| Route32 | scanline 13 | also without follower |
| Route32Coast | scanline 11 | replay candidate |
| Route34 | palettes 9 | source note below |
| Route36 | scanline 11 | replay candidate |
| Route36NationalParkGate | scanline 12 | source note below |
| Route37 | scanline 11, palettes 10 | replay candidate |
| Route39 | scanline 11, palettes 10 | replay candidate |
| Route40 | oam 43 | replay candidate |
| Route42 | palettes 10 | replay candidate |
| Route43 | scanline 11 | replay candidate |
| Route44 | scanline 11 | replay candidate |
| Route8 | scanline 11, palettes 9 | replay candidate |
| RuggedRoadNorth | scanline 11 | source note below |
| RuggedRoadSouth | scanline 11 | source note below |
| SeafoamIslandsB1F | scanline 14 | source note below; also without follower |
| SlowpokeWellB1F | oam 46, palettes 10 | source note below |
| StormyBeach | scanline 11, palettes 9 | replay candidate |
| TeamRocketBaseB1F | scanline 12 | source note below |
| TeamRocketBaseB2F | scanline 12, oam 42, palettes 9 | source note below |
| TinTower1F | scanline 12, palettes 9 | source note below |
| VermilionCity | palettes 9 | replay candidate |
| VermilionGym | oam 46 | source note below |
| VioletOutskirts | palettes 9 | replay candidate |
| ViridianCity | scanline 11 | replay candidate |

### Source notes

- **BattleTower2F:** Reviewed: six recruited partners replace their generic visitors. Remaining palette pressure is a compatible population with a follower shadow; it is not the old duplicated crowd.
- **BlackthornGym2F:** Needs joint-placement review: boulder envelopes are solved independently. A selected overlap or blocked push sequence is not proof of an achievable crowd. Only one adjacent boulder dust effect is charged; other placements still need replay or a joint push search.
- **BurnedTowerB1F:** Reviewed: the six beast records represent three replacements. At most four coexist, including a real five-frame live/stone overlap. Remaining bounds still relax scene positions and timing.
- **CeladonDeptStore3F:** Retained: clerks, customers and four game consoles are permanent objects. No event exclusion removes this crowd; confirm the selected walking positions and follower effect in a replay.
- **CeladonGym:** Retained: trainers are permanent and both twins exist. Confirm trainer emote versus follower-shadow timing before treating the combined bound as an observed overflow.
- **CeladonHomeDecorStore4F:** Retained: each large doll uses four separate, permanent object parts. These are not duplicate alternatives. The room can reach the OAM limit before adding a follower; verify the selected loading window and effect in a replay.
- **CeladonUniversityLibrary1F:** Retained: the book and NPCs are permanent objects. Movement coexistence and follower-shadow timing still need replay.
- **CeruleanGym:** Retained pending replay: current witnesses include literal Misty movement and a follower shadow. The bound does not synchronize the cutscene, player position and effect.
- **CianwoodGym:** Needs phase review: training Chuck and normal Chuck, plus moving/landed boulders, are replacements. Scripts appear the new object before hiding the old one; transient overlap must be checked before excluding it. Independent push envelopes are also relaxed.
- **CinnabarVolcano1F:** Needs joint-placement review: boulder envelopes are solved independently. A selected overlap or blocked push sequence is not proof of an achievable crowd. Only one adjacent boulder dust effect is charged; other placements still need replay or a joint push search.
- **DanceTheatre:** Retained: the five differently colored Kimono Girls, audience and Rhydon are permanent. Confirm loaded-edge actors and follower shadow; their palettes cannot be merged merely because the sprite graphic matches.
- **DimCave4F:** Needs joint-placement review: boulder envelopes are solved independently. A selected overlap or blocked push sequence is not proof of an achievable crowd. Only one adjacent boulder dust effect is charged; other placements still need replay or a joint push search.
- **EcruteakShrineInside:** Retained: the four congregation objects on row 6 are unconditional, including Furret. Player/follower placement and offscreen emitted entries need replay; there is no duplicate-event exclusion.
- **ElmsLab:** Needs scene review: starter balls, officer, Lyra and Elm paths are combined across story phases. Do not treat these maxima as confirmed crowds or choose follower stowing areas from them.
- **FuchsiaAquarium1F:** Reviewed: weekday/weekend alternatives remain exclusive. Remaining warning is palette demand with a follower shadow, not the discarded duplicate-NPC/grounded-shadow scanline case.
- **GiovannisCave:** Needs scene review: Lyra/Giovanni/Celebi staged paths are not synchronized to the player or follower interaction.
- **GoldenrodGameCorner:** Retained: most customers and all clerks are permanent; object time masks are scanned separately. Confirm the selected wandering positions and follower shadow before treating the OAM bound as an observed failure.
- **GoldenrodPokecomCenter1F:** Retained: receptionists, sign and customers use distinct palettes; the engineer can also be present. No reviewed duplicate-population rule removes this palette candidate.
- **GoldenrodPokecomCenterOffice:** Retained: eight unconditional staff/Pokémon objects use several distinct palettes. The report includes their movement envelopes; actual shared timing and glow-free palette demand need replay.
- **IcePathB1F:** Needs joint-placement review: boulder envelopes are solved independently. A selected overlap or blocked push sequence is not proof of an achievable crowd. Only one adjacent boulder dust effect is charged; other placements still need replay or a joint push search.
- **IlexForest:** Needs scene review: Farfetch’d, Kurt, Celebi and Lyra paths/effects cover different story phases. Simultaneous positions and jumps are not established.
- **IndigoPlateauPokecenter1F:** Reviewed: rival and Lyra battle branches are exclusive and end by removing the selected visitor. Remaining bounds still relax that visitor path against player position.
- **LakeOfRage:** Retained: the Gyarados battle result $1 branch skips its disappearance before Lance appears. Do not assume the two are exclusive. Flooded terrain and actual large-sprite loading need replay.
- **MahoganyMart1F:** Needs scene review: Rocket population, restored owners and Lance/Dragonite paths are relaxed. Shared event flags do not remove every already-loaded object when one actor disappears.
- **MountMoonSquare:** Needs scene review: the Clefairy dance includes slow jumps and NPC following. Do not apply the fast follower-shadow exclusion to these NPC animations.
- **RockTunnel2F:** Needs joint-placement review: boulder envelopes are solved independently. A selected overlap or blocked push sequence is not proof of an achievable crowd. Only one adjacent boulder dust effect is charged; other placements still need replay or a joint push search.
- **Route10North:** Reviewed: the ending selects one avatar stand-in. Remaining weather/path bounds still need a replay; the player is hidden during part of the camera sequence.
- **Route34:** Needs runtime confirmation: Day Care Pokémon use runtime species/palettes, and Lyra has a story path. The static palette identity bound is not a captured allocation failure.
- **Route36NationalParkGate:** Reviewed: only five of the ten possible contestants participate. Officer replacement and the locked player position during results still need phase review.
- **RuggedRoadNorth:** Retained: campfire glow and fade histories can split palette identities as actors cross the glow boundary. Remaining scanline bounds depend on actual movement/effect/weather alignment; do not treat a glow cell as a permanent NPC palette assignment.
- **RuggedRoadSouth:** Retained: campfire glow and fade histories can split palette identities as actors cross the glow boundary. Remaining scanline bounds depend on actual movement/effect/weather alignment; do not treat a glow cell as a permanent NPC palette assignment.
- **SeafoamIslandsB1F:** Needs joint-placement review: boulder envelopes are solved independently. A selected overlap or blocked push sequence is not proof of an achievable crowd. Only one adjacent boulder dust effect is charged; other placements still need replay or a joint push search.
- **SlowpokeWellB1F:** Confirmed separately by saved-game replay: Proton emote needs 9 palettes with Pikachu versus 8 without; follower interaction shadow also needs 9. Larger static OAM/palette maxima are still unverified bounds.
- **TeamRocketBaseB1F:** Needs scene review: the security grunt jump and its shadow require the actual alarm sequence and player position.
- **TeamRocketBaseB2F:** Retained: Ariana and Petrel really are both spawned from the same staging coordinate. Shared coordinates do not establish exclusivity. Their paths and Lance/Dragonite phases need replay.
- **TinTower1F:** Reviewed: the two Wise Trio layouts are alternatives. Beast/Eusine story phases and literal paths remain relaxed, so surviving cases need scene replay.
- **VermilionGym:** Retained: both electric barriers have left/right object parts; these are not duplicates. Pressure depends on barrier state, trainer sight and follower-shadow timing.

## Formerly flagged maps now below the modeled limits

This is the complete disposition of the other original map warnings. “Jump”
means the corrected follower body/shadow envelope; “visibility” means the
reviewed population constraints also apply. It is not a whole-map safety claim.

| Map | Previous exceeded peaks | Correction |
| --- | ---: | --- |
| BattleTower1F | 1 | Jump |
| BattleTowerOutside | 1 | Jump + visibility |
| BlackthornCity | 1 | Jump |
| CeladonCity | 1 | Jump |
| CeladonDeptStore5F | 1 | Jump |
| CeladonHomeDecorStore1F | 1 | Jump |
| CeladonUniversityClassroom1 | 1 | Jump |
| CeruleanCity | 1 | Jump |
| CharcoalKiln | 1 | Jump |
| CherrygroveBay | 1 | Jump |
| CianwoodCity | 1 | Jump |
| CopycatsHouse2F | 1 | Jump |
| DarkCaveVioletEntrance | 1 | Jump |
| DimCave3F | 2 | Jump |
| DimCave5F | 2 | Jump + visibility |
| DragonShrine | 1 | Jump |
| EcruteakShrineOutside | 1 | Jump |
| FastShipB1F | 3 | Jump + visibility |
| FastShipCabins_NNW_NNE_NE | 1 | Jump + visibility |
| FuchsiaAquarium2F | 1 | Jump |
| FuchsiaCity | 1 | Jump |
| GoldenrodBillsHouse | 1 | Jump |
| GoldenrodCity | 3 | Jump + visibility |
| GoldenrodDeptStore5F | 1 | Jump |
| KurtsHouse | 2 | Jump + visibility |
| LavenderTown | 1 | Jump |
| MahoganyPokeCenter1F | 1 | Jump |
| MahoganyTown | 1 | Jump |
| MrFujisHouse | 1 | Jump |
| MystriStage | 1 | Jump |
| NavelRockRoof | 3 | Jump + visibility |
| OlivineCafe | 1 | Jump |
| OlivineCity | 1 | Jump |
| PewterCity | 1 | Jump |
| PlayersHouse2F | 1 | Jump |
| PokeCenter2F | 1 | Jump |
| RadioTower1F | 1 | Jump + visibility |
| RadioTower2F | 5 | Jump + visibility |
| RadioTower3F | 2 | Jump + visibility |
| RadioTower4F | 3 | Jump + visibility |
| RadioTower5F | 2 | Jump + visibility |
| Route1 | 2 | Jump |
| Route10South | 2 | Jump |
| Route12South | 1 | Jump |
| Route14 | 2 | Jump |
| Route16North | 1 | Jump |
| Route16West | 2 | Jump |
| Route18East | 2 | Jump |
| Route20 | 1 | Jump |
| Route22 | 1 | Jump |
| Route23North | 1 | Jump |
| Route26 | 1 | Jump |
| Route2North | 2 | Jump |
| Route2South | 1 | Jump |
| Route31 | 3 | Jump |
| Route33 | 1 | Jump |
| Route34IlexForestGate | 1 | Jump |
| Route35 | 2 | Jump |
| Route35CoastSouth | 2 | Jump |
| Route38 | 1 | Jump |
| Route39Barn | 1 | Jump |
| Route4 | 2 | Jump |
| Route43Gate | 1 | Jump |
| Route45 | 1 | Jump |
| Route46 | 2 | Jump |
| Route47 | 2 | Jump |
| Route48 | 1 | Jump |
| Route49 | 1 | Jump |
| Route6 | 2 | Jump |
| Route7 | 1 | Jump |
| Route9 | 2 | Jump |
| RuinsOfAlphOutside | 1 | Jump |
| SaffronCity | 1 | Jump |
| ShamoutiShrineRuins | 1 | Jump |
| SilverCaveOutside | 1 | Jump |
| SilverCaveRoom3 | 1 | Jump |
| SnowtopMountainInside | 1 | Jump |
| UnionCaveB1FNorth | 1 | Jump |
| UnionCaveB1FSouth | 1 | Jump |
| VermilionPort | 1 | Jump |
| VioletCity | 1 | Jump |
| VioletPokeCenter1F | 1 | Jump |
| WarmBeach | 1 | Jump |
| WarmBeachHouse | 1 | Jump |
| YellowForestGate | 1 | Jump |

## Separate non-follower queue

AzaleaTown, BlackthornGym2F, CianwoodGym, ElmsLab, IcePathB1F, IlexForest, LakeOfRage, MountMoonSquare, Route32, SeafoamIslandsB1F.

These remain static candidates, several with unresolved scene or boulder states.
Confirm them before filing unrelated map/engine bugs; they are not part of the
follower-fix implementation scope.

Validation: 46 Python regressions, all-map generation, every displayed scanline
peak checked against its actor footprints, and Chromium report interaction checks.
