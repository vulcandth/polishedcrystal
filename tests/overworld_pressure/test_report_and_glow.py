"""Report witnesses, ROM previews and movement/glow regressions."""
import copy
from dataclasses import replace
import json
from pathlib import Path
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'tools'))
from overworld_pressure.effects import weighted_choices, palette_choices
from overworld_pressure.artwork import Artwork, png, tile_pixels
from overworld_pressure.model import Analyzer, distinct_palette_count
from overworld_pressure.rom import Rom, constants
from overworld_pressure.scripted import ScriptPaths
from overworld_pressure.trace import analyze_frame


class ScriptTests(unittest.TestCase):
    def test_scripted_npc_crosses_glow_both_ways_and_unknown_path_is_reported(self):
        with tempfile.TemporaryDirectory() as d:
            maps = Path(d) / 'maps'
            maps.mkdir()
            (maps / 'Test.asm').write_text('''object_const_def
const TEST_NPC
Scene:
 applymovement TEST_NPC, .Walk
 applymovement TEST_NPC, .Unknown
 end
.Walk:
 step_right 2
 step_left 2
 step_end
.Unknown:
 movement_from_variable
 step_end
''')
            parser = ScriptPaths(d)
            m = type('Map', (), {'name':'Test', 'objects':[type('Obj',(),{'index':2,'x':0,'y':0})()],
                                'collisions':{(x,0):0 for x in range(3)}})()
            paths, warnings = parser.paths(m)
            self.assertEqual(paths[2][0]['path'], [(0,0),(1,0),(2,0),(1,0),(0,0)])
            self.assertIn('Unresolved movement command', warnings[0])
            candidates=parser.follower_candidates(m,{(0,0),(1,0)},[0]*256,paths)
            self.assertTrue(candidates)
            for candidate in candidates:
                self.assertEqual(candidate['confidence'],'requires_script_replay')
                for crossing in candidate['crossings']:
                    self.assertNotEqual(crossing['follower'],[2,0])
                    self.assertTrue(all(abs(p[0]-crossing['follower'][0])+abs(p[1]-crossing['follower'][1])==1
                                        for p in crossing['player_candidates']))

    def test_effect_bundle_requires_parent_slot_and_only_one_boulder_push(self):
        # Each parent+effect requires two slots; no detached effect may fit in one.
        groups=(((0,0,0),(1,4,0),(2,6,0)),)
        self.assertEqual(weighted_choices(groups,1)[0],4)
        self.assertEqual(weighted_choices(groups,2)[0],6)
        dust=(((0,0,0),(2,8,1)),)*2
        self.assertEqual(weighted_choices(dust,4)[0],8)
        a,b=('normal',1,0,0),('normal',2,0,0)
        pals=(((0,(),0),(1,(a,),0),(2,(a,b),0)),)
        self.assertEqual(palette_choices(pals,(),1)[0],1)
        self.assertEqual(palette_choices(pals,(),2)[0],2)

    def test_png_and_tile_flips(self):
        palette = ((0,0,0),(255,0,0),(0,255,0),(0,0,255))
        tile = bytes([128,0] + [0]*14)
        self.assertEqual(tile_pixels(tile,0,0,palette)[:3], bytes([255,0,0]))
        self.assertEqual(tile_pixels(tile,0,32,palette)[21:24], bytes([255,0,0]))
        self.assertEqual(tile_pixels(tile,0,64,palette)[168:171], bytes([255,0,0]))
        self.assertTrue(png(8,8,tile_pixels(tile,0,0,palette)).startswith(b'\x89PNG'))


class GlowAndWitnessTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        p = ROOT / 'polishedcrystal-debug-3.2.3.gbc'
        if not p.exists():
            raise unittest.SkipTest('Build the debug ROM')
        cls.rom = Rom(p, p.with_suffix('.sym'), constants())
        cls.a = Analyzer(cls.rom)

    def test_campfire_mapping_and_fading_entry_exit(self):
        r,a = self.rom,self.a
        glow = r.c['OBJ_GLOW_DAY']
        cells = {(0,0):r.c['COLL_CAMPFIRE_GLOW'], **{(x,0):0 for x in range(1,6)}}
        self.assertEqual(r.glows[r.c['COLL_CAMPFIRE_GLOW']], glow)
        options = a.glow_options(('normal',1), {(0,0),(1,0),(3,0)}, set(cells), cells)
        self.assertIn(('normal',1,glow,0), options)
        self.assertIn(('normal',1,0,glow), options)
        # The outgoing identity persists after leaving the adjacent cell.
        far = a.glow_options(('normal',1), {(3,0)}, set(cells), cells)
        self.assertIn(('normal',1,0,glow), far)
        stable = a.glow_options(('normal',1), {(3,0)}, set(cells), cells, False)
        self.assertNotIn(('normal',1,0,glow), stable)
        self.assertEqual(distinct_palette_count([set(options)],set(),11)[0],1)
        self.assertEqual(distinct_palette_count([{('normal',1,0,0)}, {('normal',1,0,glow)}],set(),11)[0],2)

    def test_literal_script_can_carry_glow_over_a_jump(self):
        r,a=self.rom,self.a
        cells={(0,0):r.c['COLL_CAMPFIRE_GLOW'],(1,0):7,(2,0):0,(3,0):0}
        script=[{'path':[(0,0),(2,0),(3,0)]}]
        options=a.glow_options(('normal',1),{(3,0)},set(cells),cells,scripted=script)
        self.assertIn(('normal',1,0,r.c['OBJ_GLOW_DAY']),options)

    def test_player_and_follower_glow_endpoints_are_included(self):
        r,a=self.rom,self.a
        original=r.maps['SlowpokeWellB1F']
        cells={(x,y):0 for y in range(4) for x in range(5)}
        cells[0,1]=r.c['COLL_CAMPFIRE_GLOW']
        npc=replace(original.objects[0],id='fixture#2',x=3,y=1,positions={(3,1)},kind=0,scripted=[])
        a.palette_cache[npc.id]=('normal',1)
        a.shape_cache[npc.id]=r.footprints(npc)
        old=a.reachable[original.name]
        a.reachable[original.name]=set(cells)
        try:
            m=replace(original,collisions=cells,objects=[npc],reserved=())
            steady=a.evaluate(m,[npc],cells,(1,1),True,0,('none',),1,1,transitions=False)
            fading=a.evaluate(m,[npc],cells,(1,1),True,0,('none',),1,1)
            self.assertGreater(max(c['palettes'] for c in fading),max(c['palettes'] for c in steady))
            self.assertTrue(any(any(v['id']=='player' and v['palette'][2]!=v['palette'][3] for v in c['actors']) for c in fading))
            # Follower's options can independently cross the same light boundary.
            keys=a.glow_options(('mon',128),{(1,1)},set(cells),cells)
            self.assertIn(('mon',128,0,r.c['OBJ_GLOW_DAY']),keys)
        finally:
            a.reachable[original.name]=old

    def test_loading_ring_is_larger_than_screen_and_has_problem_case_links(self):
        report=self.a.scan('SlowpokeWellB1F',at=[5,3])
        case=next(c for c in report['cases'] if c['metric']=='palettes' and c['palettes']==9)
        self.assertEqual(case['screen'],{'x':1,'y':-1,'width':10,'height':9})
        self.assertEqual(case['load_window'],{'x':0,'y':-2,'width':12,'height':11})
        self.assertTrue(self.a.visible((11,3),(5,3)))
        self.assertFalse(self.a.visible((12,3),(5,3)))
        m=self.rom.maps['SlowpokeWellB1F']
        edge=replace(m.objects[0],id='offscreen#2',x=11,y=3,positions={(11,3)},kind=0,scripted=[])
        self.a.palette_cache[edge.id]=self.rom.palette(edge)
        self.a.shape_cache[edge.id]=self.rom.footprints(edge)
        at_edge=self.a.evaluate(m,[edge],m.collisions,(5,3),False,0,('none',),1,1)
        self.assertEqual(at_edge[0]['oam'],8)  # normal overworld loop emits the loaded x=160 object
        self.assertEqual(at_edge[0]['object_candidates'],1)  # still uses an object/palette slot
        edge=replace(edge,x=12,positions={(12,3)})
        outside=self.a.evaluate(m,[edge],m.collisions,(5,3),False,0,('none',),1,1)
        self.assertEqual(outside[0]['oam'],4)
        self.assertTrue(all(i<len(report['location_cases']) for h in report['hotspots'] for i in h['case_ids']))
        identities={tuple(v['palette']) for v in case['actors']}
        identities|={tuple(v['palette']) for v in case['placements'] if v['selected']}
        self.assertEqual(len(identities),case['palettes'])

    def test_scanline_witness_placements_reproduce_bound(self):
        report=self.a.scan('RuggedRoadNorth')
        for c in report['cases']:
            if c['metric']!='scanline':continue
            count=sum(v['contribution'] for v in c['placements'] if v['selected'])+c['weather_oam']
            line=c['scanline_y']
            for actor in c['actors']:
                if actor['id']=='emote':continue
                count+=actor['hardware_on_scanline']
            # This map has no trainer-emote cases.
            self.assertEqual(count,c['scanline'])

    def test_trace_deduplicates_only_after_glow_transition_finishes(self):
        frame=json.loads((ROOT/'tests/overworld_pressure/proton_frames.json').read_text())[0]
        c=self.rom.c;n=c['OBJECT_LENGTH'];frame['objects'][2*n:]=[0]*(len(frame['objects'])-2*n)
        for i in range(2):
            frame['objects'][i*n+c['OBJECT_SPRITE']]=c['SPRITE_CHRIS']
            frame['objects'][i*n+c['OBJECT_PAL_INDEX']]=1
            frame['glows'][i]=c['OBJ_GLOW_DAY']
            frame['previous_glows'][i]=0
        frame['previous_glows'][1]=128
        self.assertEqual(analyze_frame(self.rom,frame)['palettes'],2)
        frame['previous_glows'][1]=0
        self.assertEqual(analyze_frame(self.rom,frame)['palettes'],1)

    def test_grass_splash_and_shadow_eligibility_matches_spawn_rules(self):
        r,a=self.rom,self.a
        cells={(0,0):r.c['COLL_LONG_GRASS'],(1,0):r.c['COLL_PUDDLE'],(2,0):0}
        player=a.effects.eligible('player',None,set(cells),cells,(2,0))
        self.assertEqual(player['grass'],{(0,0)})
        self.assertEqual(player['splash'],{(1,0)})
        self.assertNotIn('shadow',player)  # no player jump action on ordinary floor
        ledge={(0,0):0xa0,(1,0):7,(2,0):0}
        self.assertEqual(a.effects.eligible('player',None,{(0,0)},ledge,(0,0))['shadow'],{(0,0)})
        del ledge[(2,0)]
        self.assertNotIn('shadow',a.effects.eligible('player',None,{(0,0)},ledge,(0,0)))
        follower=a.effects.eligible('follower',None,set(cells),cells,(2,0))
        self.assertNotIn('grass',follower)
        self.assertNotIn('splash',follower)
        self.assertIn('shadow',follower)
        npc=replace(r.maps['SlowpokeWellB1F'].objects[0],scripted=[])
        self.assertFalse(a.effects.eligible(npc.id,npc,set(cells),cells,(2,0)))
        npc.scripted=[{'path':[(0,0),(1,0)],'jumps':[(1,0)]}]
        scripted=a.effects.eligible(npc.id,npc,set(cells),cells,(2,0))
        self.assertIn('grass',scripted)
        self.assertIn('shadow',scripted)

    def test_follower_shadow_consumes_real_oam_and_palette_capacity(self):
        report=self.a.scan('SlowpokeWellB1F',at=[5,3])
        cases=[c for c in report['cases'] if c['effects_mode']=='movement' and c['metric']=='palettes'
               and c['follower'] and not c['emote']]
        self.assertTrue(cases)
        self.assertTrue(any('shadow' in c['temporary_effects'] for c in cases))
        self.assertGreaterEqual(max(c['palettes'] for c in cases),9)
        for c in cases:
            self.assertGreater(c['effect_structs'],0)
            self.assertTrue(all(v.get('parent') for v in c['placements'] if v.get('effect')))
            self.assertFalse(any(v.get('parent')=='player' and v.get('effect')=='shadow' for v in c['placements']))
            self.assertTrue(any(v.get('trigger','').startswith('follower interaction') for v in c['placements'] if v.get('effect')=='shadow'))

    def test_actual_rom_background_can_be_rendered(self):
        art=Artwork(self.rom).render(self.rom.maps['SlowpokeWellB1F'])
        self.assertEqual((art['width'],art['height']),(320,288))
        self.assertTrue(art['data'].startswith('data:image/png;base64,'))

if __name__=='__main__':
    unittest.main()
