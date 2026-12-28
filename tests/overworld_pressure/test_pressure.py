"""Run with: python3 -m unittest discover -s tests/overworld_pressure -v"""
import json
from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools"))
from overworld_pressure.rom import DEBUG_ROM, Obj, Rom, constants, decompress
from overworld_pressure.model import (Analyzer, deduplicate, distinct_palette_count, flood,
                                     push_positions, row_profile)
from overworld_pressure.trace import scanlines, analyze_frame, summarize


def obj(name, map_name="A", x=0, y=0, sprite=1):
    return Obj(name, map_name, 2, x, y, sprite, 0, 0, 0, 255, 0, 0, 0, 65535, positions={(x, y)})


class GeometryTests(unittest.TestCase):
    def setUp(self):
        self.permissions = [2] * 256
        for tile in (0, 0x23, 0x80, 0x81, 0x84, 0xc0, 0xa0, 0xb0, 0xb1):
            self.permissions[tile] = 0
        self.permissions[0x29] = 1

    def test_sealed_floor_is_not_reachable(self):
        cells = {(0, 0): 0, (1, 0): 0, (4, 0): 0}
        self.assertEqual(flood(cells, self.permissions, [(0, 0)]), {(0, 0), (1, 0)})

    def test_water_requires_surf(self):
        cells = {(0, 0): 0, (1, 0): 0x29, (2, 0): 0}
        self.assertEqual(len(flood(cells, self.permissions, [(0, 0)])), 1)
        self.assertEqual(len(flood(cells, self.permissions, [(0, 0)], surf=True)), 3)

    def test_ledge_is_standing_tile_but_jumped_wall_is_not(self):
        cells = {(0, 0): 0xa0, (1, 0): 7, (2, 0): 0}
        self.assertEqual(flood(cells, self.permissions, [(0, 0)]), {(0, 0), (2, 0)})
        self.assertEqual(flood(cells, self.permissions, [(2, 0)]), {(2, 0)})
        self.assertEqual(flood(cells, self.permissions, [(0, 0)], npc=True), {(0, 0)})

    def test_ice_does_not_allow_turning_halfway_through_a_slide(self):
        # A side branch cannot be reached by turning halfway through a slide;
        # the wall permits reversing direction only at the far end.
        cells = {(x, 0): 0x23 for x in range(4)} | {(1, 1): 0, (0, 0): 0}
        self.assertNotIn((1, 1), flood(cells, self.permissions, [(0, 0)]))
        self.assertIn((3, 0), flood(cells, self.permissions, [(0, 0)]))

    def test_spin_direction_persists_until_stop_tile(self):
        cells = {(0, 0): 0x84, (1, 0): 0, (2, 0): 0x80, (1, 1): 0}
        # After reaching STOP_SPIN, walking back makes the side branch legal.
        self.assertIn((1, 1), flood(cells, self.permissions, [(0, 0)]))
        cells[(2, 0)] = 0x81
        cells[(2, -1)] = 0x81
        self.assertIn((2, -1), flood(cells, self.permissions, [(0, 0)]))

    def test_stairs_cross_two_columns_and_one_row(self):
        cells = {(0, 0): 0xc0, (2, 1): 0}
        self.assertEqual(flood(cells, self.permissions, [(0, 0)]), {(0, 0), (2, 1)})

    def test_side_walls_block_entry_and_exit(self):
        cells = {(0, 0): 0xb0, (1, 0): 0}
        self.assertEqual(flood(cells, self.permissions, [(0, 0)]), {(0, 0)})
        self.assertEqual(flood(cells, self.permissions, [(1, 0)]), {(1, 0)})

    def test_boulder_cannot_be_pulled_or_pushed_without_behind_access(self):
        corridor = {(x, 0): 0 for x in range(5)}
        positions = push_positions(corridor, self.permissions, (1, 0), [(0, 0)])
        self.assertEqual(positions, {(1, 0), (2, 0), (3, 0), (4, 0)})
        self.assertNotIn((0, 0), positions)
        self.assertEqual(push_positions(corridor, self.permissions, (0, 0), [(1, 0)]), {(0, 0)})

    def test_connection_duplicates_merge_but_same_map_parts_do_not(self):
        a, b, c = obj("A#2"), obj("B#2", "B"), obj("A#3")
        out = deduplicate([a, c, b])
        self.assertEqual(len(out), 2)
        self.assertEqual(out[0].aliases, ["B#2"])
        self.assertFalse(a.aliases)  # input metadata must not be mutated

    def test_palette_identity_includes_type_and_glow_but_not_object_count(self):
        normal = ("normal", 1, 0, 0)
        mon = ("mon", 1, 0, 0)
        glow = ("normal", 1, 2, 2)
        self.assertEqual(distinct_palette_count([{normal}, {normal}], {normal}, 11)[0], 1)
        self.assertEqual(distinct_palette_count([{normal, mon, glow}], set(), 11)[0], 1)
        self.assertEqual(distinct_palette_count([{normal, mon}, {normal, glow}], set(), 11)[0], 2)
        self.assertEqual(distinct_palette_count([{normal}, {mon}, {glow}], set(), 2)[0], 2)

    def test_four_oam_entries_are_only_two_per_scanline(self):
        footprint = ((0, 0), (8, 0), (0, 8), (8, 8))
        rows = row_profile((footprint,), (60,))
        self.assertEqual(max(rows), 2)
        self.assertEqual(sum(rows), 32)
        self.assertEqual(max(row_profile((footprint, footprint), (60, 61))), 2)

    def test_offscreen_x_still_consumes_scanline_budget(self):
        oam = [20, 0, 0, 0] * 11
        self.assertEqual(max(scanlines(oam)), 11)
        self.assertEqual(max(scanlines([0, 80, 0, 0] * 40)), 0)
        self.assertEqual(sum(scanlines([20, 0, 0, 0], height=16)), 16)

    def test_lz_extended_literals_and_overlapping_copy(self):
        self.assertEqual(decompress(bytes([0xfc, 2, 0x12, 0x30, 255])), bytes([0x10, 0x20, 0x30]))
        self.assertEqual(decompress(bytes([0xfd, 2, 0x12, 0x30, 255])), bytes([255, 1, 2]))
        self.assertEqual(decompress(bytes([0xfe, 2, 0x12, 0x30, 255])), bytes([1, 2, 3]))
        self.assertEqual(decompress(bytes([0, 42, 0x83, 0xff, 255])), bytes([42] * 5))
        literals = bytes(range(128))
        self.assertEqual(decompress(bytes([0xe0, 127]) + literals + bytes([0x81, 0x80, 255])),
                         literals + literals[:2])


class BuiltRomTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        rom = DEBUG_ROM
        if not rom.exists():
            raise unittest.SkipTest("Build the debug ROM for integration tests")
        cls.rom = Rom(rom, rom.with_suffix(".sym"), constants())
        cls.analyzer = Analyzer(cls.rom)

    def test_every_map_decodes_and_split_connections_are_preserved(self):
        self.assertGreater(len(self.rom.maps), 600)
        for m in self.rom.maps.values():
            self.assertLessEqual(len(m.objects), self.rom.c["MAX_OBJECT_EVENTS"], m.name)
        connections = self.rom.maps["Route13"].connections
        self.assertIn(("Route14", 0, 20, "south", 0, 18), connections)
        self.assertIn(("LuckyIsland", 18, 20, "south", 18, 256), connections)
        self.assertIn(("Route36", -18, -16, "north", 0, 256), self.rom.maps["RuinsOfAlphOutside"].connections)

    def test_packed_object_time_and_type_after_reserved_slots(self):
        substitute, skier, boarder = self.rom.maps["SnowtopMountainOutside"].objects[:3]
        self.assertEqual((substitute.index, substitute.time), (2, 255))
        self.assertEqual((skier.index, skier.sprite, skier.time), (3, self.rom.c["SPRITE_SKIER"], 3))
        self.assertEqual((boarder.index, boarder.sprite, boarder.time), (4, self.rom.c["SPRITE_BOARDER"], 12))
        for obj in (skier, boarder):
            self.assertEqual((obj.kind, obj.event), (self.rom.c["OBJECTTYPE_SCRIPT"], 65535))
            self.assertEqual(obj.script, self.rom.symbols["SnowtopMountainOutsideSightseerScript"][1])

    def test_big_objects_exclude_the_entire_two_by_two_footprint(self):
        large = next(o for m in self.rom.maps.values() for o in m.objects
                     if self.rom.movement(o)[5] & self.rom.c["BIG_OBJECT"])
        self.assertEqual(self.analyzer.occupied(large, (4, 5)), {(4, 5), (5, 5), (4, 6), (5, 6)})
        large = next(o for o in self.analyzer.prepare(large.map_name) if o.id == large.id)
        m = self.rom.maps[large.map_name]
        self.assertEqual(self.analyzer.evaluate(m, [large], m.collisions,
                         (large.x + 1, large.y + 1), False, 0, ("none",), 1, 1), [])

    def test_weather_is_not_assumed_for_every_map(self):
        self.assertTrue(self.rom.maps["GoldenrodCity"].weather)
        self.assertTrue(self.rom.maps["SnowtopMountainInside"].weather)
        self.assertFalse(self.rom.maps["SlowpokeWellB1F"].weather)
        self.assertFalse(self.rom.maps["GoldenrodHarborGate"].weather)

    def test_known_proton_emote_palette_overflow_and_follower_comparison(self):
        report = self.analyzer.scan("SlowpokeWellB1F", at=[5, 3])
        cases = {c["scenario"]: c for c in report["cases"] if c["metric"] == "palettes"}
        self.assertEqual(cases["follower=on,weather=0,emote=on"]["palettes"], 9)
        self.assertEqual(cases["follower=off,weather=0,emote=on"]["palettes"], 8)
        self.assertEqual(cases["follower=on,weather=0,emote=off"]["palettes"], 8)
        self.assertEqual(cases["follower=on,weather=0,emote=on"]["emote"], "SlowpokeWellB1F#2")

    def test_observed_emote_frame_requires_nine_palettes_and_exposes_slot_reuse(self):
        frames = json.loads((ROOT / "tests/overworld_pressure/proton_frames.json").read_text())
        # Keep the 3.2.3 captures intact. Sprite $da now belongs to the cable car.
        for frame in frames:
            frame["objects"][self.rom.c["OBJECT_LENGTH"]] = self.rom.c["SPRITE_FOLLOWER"]
        before, during = [analyze_frame(self.rom, f) for f in frames]
        without = analyze_frame(self.rom, frames[1], follower=False)
        self.assertEqual(before["palettes"], 8)
        self.assertFalse(before["palette_mismatches"])
        self.assertEqual(during["palettes"], 9)
        self.assertEqual(without["palettes"], 8)
        self.assertEqual(during["oam"], 40)
        self.assertEqual(without["oam"], 36)
        self.assertTrue(any(o["slot"] == 7 and o["loaded"][1] == 29 for o in during["palette_mismatches"]))
        self.assertEqual(summarize(self.rom, frames)["counts"]["palette_mismatch_frames"], 1)

    def test_state_profile_rejects_typoed_events_and_wall_seeds(self):
        with self.assertRaisesRegex(ValueError, "Unknown event"):
            Analyzer(self.rom, state={"hidden_events": ["EVENT_NOT_A_REAL_FLAG"]})
        wall = next(p for p, tile in self.rom.maps["SlowpokeWellB1F"].collisions.items()
                    if self.rom.permissions[tile] & 15 == 2)
        with self.assertRaisesRegex(ValueError, "entry seed"):
            Analyzer(self.rom, state={"seeds": {"SlowpokeWellB1F": [list(wall)]}})

    def test_inaccessible_player_position_is_rejected(self):
        with self.assertRaisesRegex(ValueError, "not reachable"):
            self.analyzer.scan("SlowpokeWellB1F", at=[0, 0])

    def test_emote_and_weather_consume_distinct_palette_slots(self):
        report = self.analyzer.scan("SlowpokeWellB1F", at=[5, 3], weather_mode="on")
        cases = [c for c in report["cases"] if c["metric"] == "palettes" and c["scenario"] == "follower=on,weather=1,emote=on"]
        self.assertEqual(cases[0]["palettes"], 10)
        self.assertEqual(cases[0]["weather_oam"], 1)


if __name__ == "__main__":
    unittest.main()
