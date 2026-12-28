//! Execute the built game's assembly in vibeEmu; never write the supplied save.
use std::{collections::HashMap, env, fs};
use vibe_emu_core::{
    cartridge::Cartridge,
    gameboy::GameBoy,
    hardware::{CgbRevision, Model},
};

struct Machine {
    gb: GameBoy,
    symbols: HashMap<String, (usize, u16)>,
    follower_sprite: u8,
    shadow_palette: u8,
}

impl Machine {
    fn new() -> Self {
        let mut symbols = HashMap::new();
        for line in fs::read_to_string(env::var("FOLLOWER_TEST_SYM").unwrap())
            .unwrap()
            .lines()
        {
            let mut fields = line.split_whitespace();
            let (Some(address), Some(name)) = (fields.next(), fields.next()) else {
                continue;
            };
            let Some((bank, address)) = address.split_once(':') else {
                continue;
            };
            symbols.insert(
                name.to_owned(),
                (
                    usize::from_str_radix(bank, 16).unwrap(),
                    u16::from_str_radix(address, 16).unwrap(),
                ),
            );
        }
        let mut gb = GameBoy::new(Model::Cgb(CgbRevision::default()));
        gb.mmu.wram.fill([0; 0x1000]);
        gb.mmu.hram.fill(0);
        let rom = fs::read(env::var("FOLLOWER_TEST_ROM").unwrap()).unwrap();
        // Inserting ordinary sprites or palettes can move these IDs.
        let offset = |name: &str| {
            let (bank, address) = symbols[name];
            bank * 0x4000 + (address as usize & 0x3fff)
        };
        let follower_sprite = rom[offset("FollowObjTemplate")];
        let shadow_palette = rom[offset("SpawnShadow.ShadowObject") + 1];
        gb.mmu.load_cart(Cartridge::from_bytes(rom));
        Self {
            gb,
            symbols,
            follower_sprite,
            shadow_palette,
        }
    }

    fn read(&mut self, name: &str, offset: u16) -> u8 {
        let (bank, base) = self.symbols[name];
        let address = base + offset;
        match address {
            0xd000..=0xdfff => self.gb.mmu.wram[bank.max(1)][address as usize - 0xd000],
            _ => self.gb.mmu.read_byte(address),
        }
    }

    fn write(&mut self, name: &str, offset: u16, value: u8) {
        let (bank, base) = self.symbols[name];
        let address = base + offset;
        match address {
            0xd000..=0xdfff => {
                self.gb.mmu.wram[bank.max(1)][address as usize - 0xd000] = value;
            }
            _ => self.gb.mmu.write_byte(address, value),
        }
    }

    // Call a routine in an isolated fixture, with interrupts/LCD disabled and
    // a return sentinel on an otherwise unused WRAM0 stack. Not for resuming play.
    fn call(&mut self, name: &str, a: u8, bc: &str) {
        let (bank, address) = self.symbols[name];
        self.gb.mmu.write_byte(0xffff, 0);
        self.gb.mmu.write_byte(0xff40, 0);
        self.gb.mmu.write_byte(0xff70, 1);
        if bank != 0 {
            self.gb.mmu.write_byte(0x2000, bank as u8);
            self.write("hROMBank", 0, bank as u8);
        }
        self.gb.cpu.ime = false;
        self.gb.cpu.halted = false;
        self.gb.cpu.pc = address;
        self.gb.cpu.sp = 0xcffe;
        self.gb.mmu.write_byte(0xcffe, 0);
        self.gb.mmu.write_byte(0xcfff, 1);
        self.gb.cpu.a = a;
        let address = self.symbols[bc].1;
        self.gb.cpu.b = (address >> 8) as u8;
        self.gb.cpu.c = address as u8;
        for _ in 0..2_000_000 {
            if self.gb.cpu.pc == 0x100 {
                return;
            }
            self.gb.cpu.step(&mut self.gb.mmu);
        }
        panic!("{name} did not return: {}", self.gb.cpu.debug_state());
    }

    fn frames(&mut self, count: usize, keys: u8) {
        self.gb
            .mmu
            .input
            .update_state(keys, &mut self.gb.mmu.if_reg);
        for _ in 0..count {
            self.gb.mmu.ppu.clear_frame_flag();
            let mut polls = 0;
            while !self.gb.mmu.ppu.frame_ready() {
                self.gb.cpu.run_for_dots(&mut self.gb.mmu, 4096);
                polls += 1;
                assert!(polls < 10000, "frame did not complete");
            }
        }
    }

    fn assert_follower_palette(&mut self) {
        let palette = self.read("wFollowerPalIndex", 0);
        let slot = self.read("wFollowerPalette", 0) & 7;
        assert_eq!(palette, 0x80, "Pikachu's yellow/red palette");
        assert_eq!(self.read("wLoadedObjPal0", slot as u16), palette);
        assert_ne!(self.read("wLoadedObjPalType", 0) & (1 << slot), 0);
        assert_eq!(self.read("wFollowerFlags", 0) & 1, 0);
    }
}

#[test]
fn reveal_allocates_follower_palette_without_opening_menu() {
    let mut m = Machine::new();
    m.write("wPlayerStruct", 0, 1);
    m.write("wPlayerPalIndex", 0, 1);
    m.write("wFollowerStruct", 0, m.follower_sprite);
    m.write("wFollowerFlags", 0, 1);
    m.write("wFollowerPalIndex", 0, 0x80);
    m.write("wFollowerStateFlags", 0, 3); // invisible for one step after warp
    m.call("ClearSavedObjPals", 0, "wPlayerStruct");
    m.call("CheckForUsedObjPals", 0, "wPlayerStruct");
    m.call("CheckFollowerInvisOneStep", 0, "wPlayerStruct");
    m.assert_follower_palette();
    assert_eq!(m.read("wFollowerStateFlags", 0), 0);
    assert_eq!(
        u16::from_be_bytes([m.gb.cpu.b, m.gb.cpu.c]),
        m.symbols["wPlayerStruct"].1,
        "the player's step must retain its object pointer"
    );
}

#[test]
fn clearing_npc_associations_stays_inside_object_array() {
    let mut m = Machine::new();
    m.write("wPlayerStruct", 1, 0);
    m.write("wFollowerStruct", 1, 1);
    for i in 0..34 {
        m.write("wObjectStructsEnd", i, 0xa5);
    }
    m.call("ClearObjectAssociations", 0, "wPlayerStruct");
    for i in 2..13 {
        assert_eq!(m.read("wObjectStructs", i * 34 + 1), 0xff);
    }
    assert_eq!(m.read("wPlayerStruct", 1), 0);
    assert_eq!(m.read("wFollowerStruct", 1), 1);
    for i in 0..34 {
        assert_eq!(m.read("wObjectStructsEnd", i), 0xa5, "overrun at {i}");
    }
}

#[test]
fn map_connection_preserves_follower_and_translates_moving_npcs() {
    let mut m = Machine::new();
    // The map setup script already moved the follower. Only NPCs need the (-20, +4) shift.
    m.write("wLastMapXCoord", 0, 22);
    m.write("wLastMapYCoord", 0, 5);
    m.write("wXCoord", 0, 2);
    m.write("wYCoord", 0, 9);
    m.write("wFollowerStruct", 0, m.follower_sprite);
    m.write("wFollowerMapObjectIndex", 0, 1);
    m.write("wFollowerMapX", 0, 5);
    m.write("wFollowerMapY", 0, 13);
    m.write("wObject2Struct", 0, 1);
    m.write("wObject2MapX", 0, 28);
    m.write("wObject2MapY", 0, 11);
    m.write("wObject2LastMapX", 0, 27);
    m.write("wObject2LastMapY", 0, 11);
    m.write("wObject2InitX", 0, 26);
    m.write("wObject2InitY", 0, 10);
    m.write("wObject3Struct", 0, 2); // no match in the destination
    // A matching sprite and origin in the reserved slot must never claim the NPC.
    for name in ["wMap1Object", "wMap20Object"] {
        for (i, byte) in [0xff, 1, 14, 6].into_iter().enumerate() {
            m.write(name, i as u16, byte);
        }
    }
    m.call("ReassociateMapObjectsOrDelete", 0, "wPlayerStruct");
    assert_eq!(m.read("wFollowerStruct", 0), m.follower_sprite);
    assert_eq!(m.read("wFollowerMapObjectIndex", 0), 1);
    assert_eq!(
        (m.read("wFollowerMapX", 0), m.read("wFollowerMapY", 0)),
        (5, 13)
    );
    assert_eq!(m.read("wMap1Object", 0), 0xff);
    assert_eq!(m.read("wMap20Object", 0), 2);
    assert_eq!(m.read("wObject2MapObjectIndex", 0), 20);
    assert_eq!(
        (m.read("wObject2MapX", 0), m.read("wObject2MapY", 0)),
        (8, 15)
    );
    assert_eq!(
        (m.read("wObject2LastMapX", 0), m.read("wObject2LastMapY", 0)),
        (7, 15)
    );
    assert_eq!(
        (m.read("wObject2InitX", 0), m.read("wObject2InitY", 0)),
        (6, 14)
    );
    assert_eq!(m.read("wObject3Struct", 0), 0);
    assert_eq!(m.read("wObject3MapObjectIndex", 0), 0xff);
}

#[test]
fn follower_scripts_preserve_coordinates_and_explicit_freeze() {
    let mut m = Machine::new();
    m.write("wPlayerSprite", 0, 1);
    m.write("wFollowerStruct", 0, m.follower_sprite);
    m.write("wMap1Object", 0, 1);
    m.write("wFollowerMapX", 0, 18);
    m.write("wFollowerMapY", 0, 27);
    m.call("Script_savefollowercoords", 0, "wPlayerStruct");
    assert_eq!(m.read("wMap1ObjectXCoord", 0), 18);
    assert_eq!(m.read("wMap1ObjectYCoord", 0), 27);

    // RefreshFollowingCoords sets the follower movement type used by FreezeAllObjects.
    m.call("RefreshFollowingCoords", 0, "wPlayerStruct");
    m.call("FreezeAllObjects", 0, "wPlayerStruct");
    assert_eq!(m.read("wPlayerFlags", 1) & 0x20, 0x20);
    assert_eq!(m.read("wFollowerFlags", 1) & 0x20, 0);
    m.call("Script_freezefollower", 0, "wPlayerStruct");
    m.call("FreezeAllObjects", 0, "wPlayerStruct");
    assert_eq!(m.read("wFollowerFlags", 1) & 0x20, 0x20);
    m.call("Script_unfreezefollower", 0, "wPlayerStruct");
    assert_eq!(m.read("wFollowerFlags", 1) & 0x20, 0);
    assert_eq!(m.read("wFollowerStateFlags", 0) & 4, 0);
}

#[test]
fn substitute_sprite_uses_first_map_event_without_replacing_follower() {
    let mut m = Machine::new();
    m.write("wMap1ObjectSprite", 0, m.follower_sprite);
    m.write("wPlayerSprite", 0, 1);
    m.write("wXCoord", 0, 12);
    m.write("wYCoord", 0, 22);
    m.call(
        "SnowtopMountainOutsideStartPanningScript.PreparePlayerSubstitute",
        0,
        "wPlayerStruct",
    );
    assert_eq!(m.read("wMap1ObjectSprite", 0), m.follower_sprite);
    assert_eq!(m.read("wMap2ObjectSprite", 0), 1);
    assert_eq!(
        (
            m.read("wMap2ObjectXCoord", 0),
            m.read("wMap2ObjectYCoord", 0)
        ),
        (16, 26)
    );
}

#[test]
fn patched_continue_clears_both_reserved_structs_only_on_map_rebuild() {
    for (flags, expected) in [(0, 0xa5), (2, 0)] {
        let mut m = Machine::new();
        m.write("wStatusFlags3", 0, flags); // bit 1 requests a map rebuild
        m.write("wPlayerStruct", 0, 0xa5);
        m.write("wFollowerStruct", 0, 0xa5);
        m.write("wFollowerPalIndex", 0, 0xa5);
        m.write("wObject2Struct", 0, 0x5a);
        m.call("Continue.PrepareMap", 0, "wPlayerStruct");
        assert_eq!(m.read("wPlayerStruct", 0), expected);
        assert_eq!(m.read("wFollowerStruct", 0), expected);
        assert_eq!(m.read("wFollowerPalIndex", 0), expected);
        assert_eq!(m.read("wObject2Struct", 0), 0x5a);
    }
}

#[test]
fn warp_discards_old_spin_and_jump() {
    let mut m = Machine::new();
    m.write("wFollowerSpinning", 0, 4);
    m.write("wFollowerNextMovement", 0, 4);
    m.call("MapPlayerCoordWarped", 0, "wPlayerStruct");
    assert_eq!(m.read("wFollowerSpinning", 0), 0);
    assert_eq!(m.read("wFollowerNextMovement", 0), 0);
}

fn trainer_fixture(x: u8, y: u8, hidden: bool, active: bool) -> Machine {
    let mut m = Machine::new();
    m.write("wPlayerMapX", 0, 10);
    m.write("wPlayerMapY", 0, 10);
    m.write(
        "wFollowerStruct",
        0,
        if active { m.follower_sprite } else { 0 },
    );
    m.write("wFollowerMapX", 0, x);
    m.write("wFollowerMapY", 0, y);
    m.write("wFollowerFlags", 0, u8::from(hidden));
    m.write("wObject2Struct", 0, 1);
    m.write("wObject2MapX", 0, 6);
    m.write("wObject2MapY", 0, 10);
    m.write("wObject2Direction", 0, 12); // facing right, towards player
    // Map object 2: active trainer with range 5 and an unbeaten flag-0 header.
    // The high nibble enables all times of day, the low nibble selects a trainer.
    let header = [2, 1, 10, 6, 0, 0, 0, 0xf2, 5, 0, 0xc1, 0xff, 0xff];
    for (i, value) in header.into_iter().enumerate() {
        m.write("wMap2Object", i as u16, value);
    }
    m.write("wMapScriptsBank", 0, 1);
    m
}

#[test]
fn trainer_only_blocked_by_visible_follower_on_sight_line() {
    // Visible in line; hidden in line; off-axis; beyond trainer; behind player;
    // inactive but with stale coordinates. Check the full encounter path too.
    for (x, y, hidden, active, blocked) in [
        (9, 10, false, true, true),
        (9, 10, true, true, false),
        (9, 9, false, true, false),
        (5, 10, false, true, false),
        (11, 10, false, true, false),
        (9, 10, false, false, false),
    ] {
        let mut m = trainer_fixture(x, y, hidden, active);
        m.call("FacingPlayerDistance", 0, "wObject2Struct");
        assert_eq!(
            m.gb.cpu.f & 0x10 == 0,
            blocked,
            "sight {x},{y}, hidden={hidden}, active={active}"
        );
        m.call("CheckTrainerBattle", 0, "wObject2Struct");
        assert_eq!(
            m.gb.cpu.f & 0x10 == 0,
            blocked,
            "encounter {x},{y}, hidden={hidden}, active={active}"
        );
    }
}

#[test]
fn trainer_sight_scan_does_not_read_past_objects() {
    let mut m = trainer_fixture(11, 10, false, true);
    // A fake blocking object in adjacent WRAM must not affect trainer sight.
    m.write("wObjectStructsEnd", 0, 1);
    m.write("wObjectStructsEnd", 16, 8);
    m.write("wObjectStructsEnd", 17, 10);
    m.call("FacingPlayerDistance", 0, "wObject2Struct");
    assert_ne!(m.gb.cpu.f & 0x10, 0);
}

#[test]
fn goldenrod_harbor_gate_saved_game() {
    let path = env::var("FOLLOWER_TEST_SAVE").unwrap_or_default();
    if path.is_empty() {
        println!("Gate replay skipped: supply the Goldenrod debug save as argument 3.");
        return;
    }
    let mut m = Machine::new();
    let save = fs::read(path).unwrap();
    let ram = &mut m.gb.mmu.cart.as_mut().unwrap().ram;
    let len = ram.len();
    ram.copy_from_slice(&save[..len]);
    for (frames, keys) in [
        (180, 0xff),
        (1, 0x7f),
        (120, 0xff),
        (2, 0x7f),
        (100, 0xff),
        (2, 0xef),
        (160, 0xff),
        (2, 0xef),
        (120, 0xff),
    ] {
        m.frames(frames, keys);
    }
    assert_eq!((m.read("wMapGroup", 0), m.read("wMapNumber", 0)), (11, 6));
    assert_eq!((m.read("wXCoord", 0), m.read("wYCoord", 0)), (4, 17));
    m.frames(40, 0xfd); // left into harbor gate
    m.frames(100, 0xff);
    assert_eq!((m.read("wMapGroup", 0), m.read("wMapNumber", 0)), (29, 2));
    m.assert_follower_palette();
    m.frames(160, 0xfd); // through gate into harbor
    m.frames(120, 0xff);
    assert_eq!((m.read("wMapGroup", 0), m.read("wMapNumber", 0)), (29, 1));
    m.frames(24, 0xfd); // first step out of the harbor doorway reveals Pikachu
    m.frames(60, 0xff);
    m.assert_follower_palette();
    m.frames(64, 0xfe); // back into gate
    m.frames(120, 0xff);
    assert_eq!((m.read("wMapGroup", 0), m.read("wMapNumber", 0)), (29, 2));
    m.frames(24, 0xfe); // leave the gate's entrance tile
    m.frames(60, 0xff);
    m.assert_follower_palette();
    m.frames(180, 0xfe); // back to Goldenrod
    m.frames(120, 0xff);
    assert_eq!((m.read("wMapGroup", 0), m.read("wMapNumber", 0)), (11, 6));
    m.frames(24, 0xfe);
    m.frames(60, 0xff);
    m.assert_follower_palette();
    m.frames(2, 0x7f); // open and close Start menu
    m.frames(60, 0xff);
    m.frames(2, 0xdf);
    m.frames(60, 0xff);
    m.assert_follower_palette();
}

// Full objects/real compiled palette allocator, with simple four-entry facings.
fn shadow_fixture(objects: u16) -> Machine {
    let mut m = Machine::new();
    for i in 0..objects {
        m.write(
            "wObjectStructs",
            i * 34,
            if i == 1 { m.follower_sprite } else { 1 },
        );
        m.write("wObjectStructs", i * 34 + 16, 4);
        m.write("wObjectStructs", i * 34 + 17, 4);
        m.write("wObjectStructs", i * 34 + 33, if i == 1 { 0x80 } else { i as u8 });
    }
    m.write("wFollowerSpriteY", 0, 64);
    m.write("hMapObjectIndexBuffer", 0, 1);
    m.call("ClearSavedObjPals", 0, "wFollowerStruct");
    m
}

#[test]
fn optional_shadow_skips_ninth_palette_but_keeps_jump() {
    let mut m = shadow_fixture(8);
    m.call("CheckForUsedObjPals", 0, "wFollowerStruct");
    let before: Vec<_> = (0..8).map(|i| m.read("wLoadedObjPal0", i)).collect();
    m.call("JumpInPlace", 0, "wFollowerStruct");
    assert_eq!(m.read("wObjectStructs", 8 * 34), 0, "no shadow spawned");
    assert_eq!(m.read("wFollowerStepDuration", 0), 4, "jump still starts");
    assert_ne!(m.read("wFollowerStepType", 0), 0);
    let after: Vec<_> = (0..8).map(|i| m.read("wLoadedObjPal0", i)).collect();
    assert_eq!(before, after, "no live palette displaced");
    assert_eq!(u16::from_be_bytes([m.gb.cpu.b,m.gb.cpu.c]),m.symbols["wFollowerStruct"].1);
}

#[test]
fn optional_shadow_uses_free_or_identical_palette_but_not_a_fading_or_mon_match() {
    for (objects, gray, transition, mon, allowed) in [
        (7, false, false, false, true),
        (8, true, false, false, true),
        (8, true, true, false, false),
        (8, true, false, true, false),
    ] {
        let mut m = shadow_fixture(objects);
        if gray {
            m.write("wObjectStructs", 7 * 34 + 33, m.shadow_palette);
        }
        if transition {
            m.write("wObjectPrevGlowTypes", 7, 0x81);
        }
        if mon {
            m.write("wObjectStructs", 7 * 34, m.follower_sprite);
        }
        m.call("SpawnShadow",0,"wFollowerStruct");
        assert_eq!(m.read("wObjectStructs",objects*34)!=0,allowed,
                   "objects={objects} gray={gray} transition={transition} mon={mon}");
        if allowed {
            assert_eq!(m.read("wObjectStructs",objects*34+3),0x15);
            assert_eq!(m.read("wObjectStructs",objects*34+32),1);
        }
    }
}

#[test]
fn optional_shadow_respects_oam_weather_and_struct_capacity() {
    for (objects, weather_bytes, allowed) in [(9,0,true),(10,0,false),(9,8,false),(13,0,false)] {
        let mut m=shadow_fixture(objects);
        // Share the NPC palettes so this test isolates OAM/struct capacity.
        for i in 2..objects {m.write("wObjectStructs",i*34+33,0);}
        m.write("hUsedWeatherSpriteIndex",0,weather_bytes);
        m.call("SpawnShadow",0,"wFollowerStruct");
        let active=(0..13).filter(|i| m.read("wObjectStructs",i*34)!=0).count();
        assert_eq!(active,objects as usize+usize::from(allowed),"objects={objects}, weather={weather_bytes}");
    }
}

#[test]
fn optional_shadow_counts_invisible_horizontal_oam_on_its_scanlines() {
    for (entries,y,allowed) in [(8,88,true),(9,88,false),(10,40,true)] {
        let mut m=shadow_fixture(2);
        for i in 0..entries {
            m.write("wShadowOAM",i*4,y);
            m.write("wShadowOAM",i*4+1,0); // invisible X still selects on hardware
        }
        m.call("SpawnShadow",0,"wFollowerStruct");
        assert_eq!(m.read("wObject2Struct",0)!=0,allowed,"entries={entries}, y={y}");
    }
}

#[test]
fn player_shadows_keep_existing_behavior_when_follower_shadow_is_denied() {
    let mut m=shadow_fixture(8);
    m.write("hMapObjectIndexBuffer",0,0);
    m.call("SpawnShadow",0,"wPlayerStruct");
    assert_ne!(m.read("wObjectStructs",8*34),0);
    assert_eq!(m.read("wObjectStructs",8*34+32),0);
}

#[test]
fn rejected_bicycle_dismount_does_not_release_follower() {
    let mut m=shadow_fixture(2);
    m.write("wFollowerFlags",0,1);
    m.write("wFollowerStateFlags",0,9); // invisible, in ball
    m.write("wOWState",0,1<<1); // OWSTATE_BIKING_FORCED
    m.write("wScriptDelay",0,0);
    m.call("BikeFunction.GetOffBike",0,"wFollowerStruct");
    assert_eq!(m.read("wFollowerStateFlags",0),9);
    assert_eq!(m.read("wObject2Struct",0),0,"no release animation for a denied dismount");
    assert_eq!(m.read("wScriptDelay",0),0);
}

#[test]
fn full_object_table_cannot_strand_follower_inside_ball() {
    let mut m=shadow_fixture(13);
    for i in 2..13 {m.write("wObjectStructs",i*34+33,0);}
    m.write("wFollowerFlags",0,1);
    m.write("wFollowerStateFlags",0,9 | 32); // release interrupted, no room to restart
    m.call("SpawnPokeballOpening",0,"wFollowerStruct");
    assert_eq!(m.read("wFollowerFlags",0)&1,0,"must finish release without the cosmetic object");
    assert_eq!(m.read("wFollowerStateFlags",0)&(1|2|8|16|32),0);
    m.assert_follower_palette();
}

#[test]
fn successful_ball_animation_and_fallback_finish_the_same_release_state() {
    let mut m=shadow_fixture(2);
    m.write("wFollowerFlags",0,1);
    m.write("wFollowerStateFlags",0,9 | 2 | 4); // also preserve explicit freeze
    m.call("SpawnPokeballOpening",0,"wFollowerStruct");
    assert_ne!(m.read("wObject2Struct",0),0);
    m.call("StepFunction_FromMovement",0,"wObject2Struct");
    for _ in 0..12 {m.call("StepFunction_PokeballOpening",0,"wObject2Struct");}
    assert_eq!(m.read("wObject2Struct",0),0,"ball object cleaned up");
    assert_eq!(m.read("wFollowerStateFlags",0),4,"only explicit freeze survives");
    m.assert_follower_palette();
}

#[test]
fn warp_reveal_keeps_follower_stowed_while_player_is_biking() {
    let mut m=shadow_fixture(2);
    m.write("wPlayerState",0,2); // PLAYER_BIKE
    m.write("wFollowerFlags",0,1);
    m.write("wFollowerStateFlags",0,11); // invisible, one step, in ball
    m.call("CheckFollowerInvisOneStep",0,"wPlayerStruct");
    assert_eq!(m.read("wObject2Struct",0),0,"no release while still biking");
    assert_eq!(m.read("wFollowerStateFlags",0),9);
    assert_eq!(m.read("wFollowerFlags",0)&1,1);
}
