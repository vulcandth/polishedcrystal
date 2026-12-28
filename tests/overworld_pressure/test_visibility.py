"""Visibility/culling regressions: mutually exclusive objects cannot sum."""
from dataclasses import replace
from pathlib import Path
import sys
import json
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'tools'))
from overworld_pressure.rom import DEBUG_ROM, Rom, constants
from overworld_pressure.model import Analyzer, emitted_profile
from overworld_pressure.scripted import ScriptPaths
from overworld_pressure.visibility import State, Unresolved, Visibility
from overworld_pressure.reviewed import ReviewedRules
from overworld_pressure.effects import follower_shadow_rows
from overworld_pressure.trace import analyze_frame, scanlines


class EmissionTests(unittest.TestCase):
    def test_culling_and_partial_pixel_visibility_are_separate(self):
        shape = (((0,0),(8,0),(0,8),(8,8)),)
        for origin in ((160,64),(-17,64),(64,144),(64,-17)):
            n,rows = emitted_profile(shape,(origin,),refresh_cull=True)
            self.assertEqual((n,max(rows)),(0,0))
            self.assertEqual(emitted_profile(shape,(origin,))[0],4)  # normal loop does not run refresh culling
        for x,visible in ((-16,0),(-8,1),(-7,2),(152,1),(159,1)):
            self.assertEqual(emitted_profile(shape,((x,64),))[0],4)
            self.assertEqual(max(emitted_profile(shape,((x,64),))[1]),2)
            self.assertEqual(max(emitted_profile(shape,((x,64),),visible_only=True)[1]),visible)


class VisibilityTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        p = DEBUG_ROM
        if not p.exists():
            raise unittest.SkipTest('Build the debug ROM')
        cls.r = Rom(p,p.with_suffix('.sym'),constants())
        cls.a = Analyzer(cls.r)

    def test_reviewed_populations_never_sum_replacements(self):
        for name in ('FastShipB1F', 'IndigoPlateauPokecenter1F', 'KurtsHouse', 'TinTower1F', 'NavelRockRoof', 'Route10North', 'RadioTower1F', 'RadioTower2F',
                     'RadioTower3F', 'RadioTower4F', 'RadioTower5F', 'Route36NationalParkGate'):
            profiles, warnings = self.a.visibility.profiles(name)
            objects = self.r.maps[name].objects
            relevant = {self.r.name('EVENT_', o.event) for o in objects}
            for rule in self.a.visibility.reviewed.rules:
                if len(relevant & set(rule['events'])) <= rule['max_visible']: continue
                self.assertFalse(self.a.visibility.reviewed.validity[rule['id']])
                for profile in profiles:
                    visible = {self.r.name('EVENT_', o.event) for o in objects
                               if o.id not in profile['hidden_objects']}
                    self.assertLessEqual(len(visible & set(rule['events'])), rule['max_visible'],
                                         (name, rule['id']))
        profiles, _ = self.a.visibility.profiles('BattleTower2F')
        self.assertEqual(len(profiles), 64)
        for profile in profiles:
            objects = [o for o in self.r.maps['BattleTower2F'].objects
                       if o.id not in profile['hidden_objects']]
            self.assertEqual(len({(o.x,o.y) for o in objects}), len(objects))

    def test_burned_tower_preserves_a_live_and_stone_pair_but_not_six_beasts(self):
        profiles, _ = self.a.visibility.profiles('BurnedTowerB1F')
        beasts={f'BurnedTowerB1F#{i}' for i in range(2,8)}
        populations=[beasts-set(p['hidden_objects']) for p in profiles]
        self.assertEqual(set(map(len,populations)),set(range(5)))
        self.assertTrue(any({'BurnedTowerB1F#2','BurnedTowerB1F#5'} <= p for p in populations))

    def test_changed_evidence_disables_reviewed_exclusion(self):
        import hashlib
        with tempfile.TemporaryDirectory() as directory:
            root=Path(directory); (root/'maps').mkdir()
            source=root/'maps/Test.asm'; source.write_text('Test:\n end\n')
            v=Visibility(self.r,ScriptPaths(directory))
            rule={'id':'test','events':['EVENT_A','EVENT_B'],'max_visible':1,
                  'reason':'test alternatives','writers':{},
                  'sources':{'maps/Test.asm':hashlib.sha256(source.read_bytes()).hexdigest()}}
            path=root/'rules.json'; path.write_text(json.dumps([rule]))
            reviewed=ReviewedRules(v,path); evidence=[]; warnings=[]
            states=reviewed.apply([State()],set(rule['events']),evidence,warnings)
            self.assertEqual(len(states),3)
            self.assertTrue(evidence); self.assertFalse(warnings)
            source.write_text('Test:\n clearevent EVENT_A\n end\n')
            reviewed=ReviewedRules(v,path); evidence=[]; warnings=[]
            states=reviewed.apply([State()],set(rule['events']),evidence,warnings)
            self.assertEqual(states[0].events,{})
            self.assertFalse(evidence); self.assertTrue(warnings)

    def test_live_follower_shadow_does_not_overlap_grounded_body(self):
        body=self.r.face('FacingStepDown0'); shadow=self.r.face('FacingShadow')
        _,ground=emitted_profile((body,),((64,64),),-4)
        delta=follower_shadow_rows(body,shadow,(64,64),(12,14))
        self.assertEqual(max(a+b for a,b in zip(ground,delta)),2)
        self.assertTrue(any(d>0 for d in delta))  # raised body can affect higher rows
        frame=json.loads((ROOT/'tests/overworld_pressure/follower_shadow_frame.json').read_text())
        offset=frame['objects'][self.r.c['OBJECT_LENGTH']+self.r.c['OBJECT_SPRITE_Y_OFFSET']]
        self.assertGreaterEqual(offset,244)  # signed -12..-4
        self.assertLessEqual(offset,252)

    def test_aquarium_callback_keeps_both_weekend_branches_and_shared_second_floor(self):
        for name,pairs in [('FuchsiaAquarium1F',((2,3),(6,7))),('FuchsiaAquarium2F',((4,5),(6,7)))]:
            profiles,warnings = self.a.visibility.profiles(name)
            self.assertFalse(warnings)
            self.assertEqual(len(profiles),2)
            for profile in profiles:
                for pair in pairs:
                    self.assertEqual(sum(f'{name}#{i}' in profile['hidden_objects'] for i in pair),1)
            conditions = ' '.join(c for p in profiles for c in p['conditions'])
            self.assertIn('Sun',conditions)
            self.assertIn('Sat',conditions)
            self.assertIn('Mon/Tue/Wed/Thu/Fri',conditions)

    def test_aquarium_report_never_counts_both_alternatives(self):
        report = self.a.scan('FuchsiaAquarium1F',at=[5,6])
        for case in report['location_cases']:
            ids = {v['id'] for v in case['contributors']} | {v['id'] for v in case['actors']}
            for pair in ((2,3),(6,7)):
                self.assertLessEqual(sum(f'FuchsiaAquarium1F#{i}' in ids for i in pair),1)
            self.assertTrue(case['visibility']['evidence'])

    def test_route25_swap_matches_connected_cape_state(self):
        profiles = list(self.a.visibility.contexts(['Route25','CeruleanCape']))
        self.assertEqual(len(profiles),2)
        for p in profiles:
            hidden = p['hidden_objects']
            self.assertEqual('Route25#2' in hidden,'CeruleanCape#14' in hidden)
            self.assertEqual('Route25#3' in hidden,'CeruleanCape#15' in hidden)
            self.assertNotEqual('Route25#2' in hidden,'Route25#3' in hidden)

    def test_local_callback_labels_without_colons_and_unknown_commands(self):
        with tempfile.TemporaryDirectory() as directory:
            maps=Path(directory)/'maps';maps.mkdir()
            (maps/'Test.asm').write_text('''Test:
 readvar VAR_WEEKDAY
 ifequalfwd SUNDAY, .weekend
 setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
 endcallback
.weekend
 setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
 endcallback
Unknown:
 setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
 special ChangesVisibility
 endcallback
''')
            scripts=ScriptPaths(directory)
            visibility=Visibility(self.r,scripts)
            states=visibility.run('Test',[State()],set())
            self.assertEqual(len(states),2)
            with self.assertRaises(Unresolved):
                visibility.run('Unknown',[State()],set())

    def test_unknown_callback_and_later_flag_writer_cannot_prove_hidden(self):
        with tempfile.TemporaryDirectory() as directory:
            maps=Path(directory)/'maps';maps.mkdir()
            file=maps/'FuchsiaAquarium1F.asm'
            file.write_text('Header:\n callback MAPCALLBACK_OBJECTS, Test\nTest:\n setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1\n special UnmodeledVisibility\n endcallback\n')
            v=Visibility(self.r,ScriptPaths(directory))
            profiles,warnings=v.profiles('FuchsiaAquarium1F')
            self.assertTrue(warnings)
            self.assertFalse(profiles[0]['hidden_objects'])
            file.write_text('Header:\n callback MAPCALLBACK_OBJECTS, Test\nTest:\n setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1\n endcallback\nLater:\n clearevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1\n end\n')
            v=Visibility(self.r,ScriptPaths(directory))
            profiles,warnings=v.profiles('FuchsiaAquarium1F')
            self.assertFalse(warnings)
            self.assertFalse(profiles[0]['hidden_objects'])

    def test_observed_interaction_shadow_belongs_to_follower_not_player(self):
        frame=json.loads((ROOT/'tests/overworld_pressure/follower_shadow_frame.json').read_text())
        # Translate the follower sprite ID from the 3.2.3 capture.
        frame['objects'][self.r.c['OBJECT_LENGTH']] = self.r.c['SPRITE_FOLLOWER']
        with_follower=analyze_frame(self.r,frame)
        without=analyze_frame(self.r,frame,follower=False)
        shadows=[o for o in with_follower['contributors'] if o.get('effect')=='shadow']
        self.assertEqual(len(shadows),1)
        self.assertEqual(shadows[0]['parent'],'follower')
        self.assertEqual(with_follower['player'],[5,4])
        self.assertEqual(with_follower['palettes'],9)
        self.assertEqual(with_follower['oam']-without['oam'],6)  # Pikachu + its two shadow entries
        self.assertFalse(any(o.get('parent')=='follower' for o in without['contributors']))
        self.assertTrue(with_follower['palette_mismatches'])

    def test_natural_walking_retains_fully_invisible_right_edge_entries(self):
        # Read-only Continue replay: down:16,wait:12,left:16,wait:32.
        frame=json.loads((ROOT/'tests/overworld_pressure/offscreen_oam_frame.json').read_text())
        self.assertEqual(list(reversed(frame['player_yx'])),[4,5])
        n=self.r.c['OBJECT_LENGTH']
        objects=[frame['objects'][i:i+n] for i in range(0,len(frame['objects']),n)]
        at_edge=[o for o in objects if o[0] and
                 (o[self.r.c['OBJECT_SPRITE_X']]+o[self.r.c['OBJECT_SPRITE_X_OFFSET']]+frame['bg_offset'][0]) & 255 == 160]
        self.assertEqual(len(at_edge),2)
        self.assertTrue(all(not (o[self.r.c['OBJECT_FLAGS2']] & self.r.c['OFF_SCREEN']) for o in at_edge))
        entries=[frame['oam'][i:i+4] for i in range(0,160,4) if frame['oam'][i+1] in (168,176)]
        self.assertEqual(len(entries),8)
        raw=[v for entry in entries for v in entry]
        self.assertEqual(max(scanlines(raw)),2)
        self.assertEqual(max(scanlines(raw,visible_only=True)),0)

    def test_right_loading_column_emits_but_only_becomes_visible_when_entering_screen(self):
        a=self.a
        o=replace(a.prepare('SlowpokeWellB1F')[0],id='moving-edge',positions={(6,0)},x=6,y=0,scripted=[])
        a.shape_cache[o.id]=(((0,0),(8,0),(0,8),(8,8)),)
        self.assertEqual(a.contribution(o,{(6,0)},(0,0),True)[0],4)
        self.assertEqual(a.placement(o,{(6,0)},(0,0),'scanline',64)['visible_on_scanline'],0)
        o=replace(o,positions={(6,0),(5,0)})
        # Same object id and cell with a changed domain must not reuse stale cache.
        self.assertEqual(a.contribution(o,{(6,0)},(0,0),True)[0],4)
        placement=a.placement(o,{(6,0)},(0,0),'scanline',64)
        self.assertLess(placement['phase_x'],0)
        self.assertGreater(placement['visible_on_scanline'],0)
        # Shared player position: moving right unloads the opposite left anchor.
        self.assertTrue(a.visible((-5,0),(0,0)))
        self.assertFalse(a.visible((-5,0),(1,0)))
        self.assertEqual(a.contribution(o,{(6,0)},(1,0),False)[0],4)

if __name__ == '__main__':
    unittest.main()
