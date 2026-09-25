//! Read-only saved-game trace capture with the user's sibling vibeEmu core.
use std::{
    collections::HashMap,
    env, fs,
    io::{self, Write},
};
use vibe_emu_core::{
    cartridge::Cartridge,
    gameboy::GameBoy,
    hardware::{CgbRevision, Model},
};

struct Capture {
    gb: GameBoy,
    symbols: HashMap<String, (usize, u16)>,
    frame: usize,
    recording: bool,
}
impl Capture {
    fn read(&mut self, name: &str, size: usize) -> Vec<u8> {
        let (bank, start) = self.symbols[name];
        (0..size)
            .map(|i| {
                let address = start + i as u16;
                match address {
                    0xd000..=0xdfff => self.gb.mmu.wram[bank.max(1)][address as usize - 0xd000],
                    _ => self.gb.mmu.read_byte(address),
                }
            })
            .collect()
    }
    fn snapshot(&mut self) {
        let fields = [
            ("map", "wMapGroup", 2),
            ("player_yx", "wYCoord", 2),
            (
                "objects",
                "wObjectStructs",
                self.symbols["wObjectStructsEnd"].1 as usize
                    - self.symbols["wObjectStructs"].1 as usize,
            ),
            ("palettes", "wLoadedObjPal0", 8),
            ("palette_types", "wLoadedObjPalType", 1),
            (
                "glows",
                "wObjectGlowTypes",
                self.symbols["wObjectPrevGlowTypes"].1 as usize
                    - self.symbols["wObjectGlowTypes"].1 as usize,
            ),
            (
                "previous_glows",
                "wObjectPrevGlowTypes",
                self.symbols["wObjectPrevGlowTypes"].1 as usize
                    - self.symbols["wObjectGlowTypes"].1 as usize,
            ),
            ("loaded_glows", "wLoadedObjPalGlows", 8),
            ("loaded_previous", "wLoadedObjPalPrevGlows", 8),
            ("weather", "wCurWeather", 1),
            ("weather_cooldown", "wOverworldWeatherCooldown", 1),
            ("oam", "wShadowOAM", 160),
            ("variables", "wVariableSprites", 32),
            ("bg_offset", "wPlayerBGMapOffsetX", 2),
            ("follower_state", "wFollowerStateFlags", 1),
        ];
        let mut parts = vec![format!(
            "\"kind\":\"frame\",\"frame\":{},\"lcdc\":{}",
            self.frame,
            self.gb.mmu.read_byte(0xff40)
        )];
        for (key, symbol, len) in fields {
            parts.push(format!("\"{key}\":{:?}", self.read(symbol, len)));
        }
        println!("{{{}}}", parts.join(","));
    }
    fn frames(&mut self, frames: usize, buttons: u8) {
        self.gb
            .mmu
            .input
            .update_state(buttons, &mut self.gb.mmu.if_reg);
        let (bank, address) = self.symbols["DoOverworldWeather.done"];
        for _ in 0..frames {
            self.gb.mmu.ppu.clear_frame_flag();
            let mut steps = 0;
            while !self.gb.mmu.ppu.frame_ready() {
                if self.recording
                    && self.gb.cpu.pc == address
                    && self.gb.mmu.cart.as_ref().unwrap().current_rom_bank() as usize == bank
                {
                    self.snapshot();
                }
                self.gb.cpu.step(&mut self.gb.mmu);
                steps += 1;
                assert!(steps < 2_000_000, "Emulator stopped producing frames");
            }
            self.frame += 1;
        }
    }
}
fn main() {
    let args: Vec<_> = env::args().collect();
    let mut symbols = HashMap::new();
    for line in fs::read_to_string(&args[2]).unwrap().lines() {
        let fields: Vec<_> = line.split_whitespace().collect();
        if fields.len() != 2 {
            continue;
        }
        if let Some((bank, address)) = fields[0].split_once(':') {
            symbols.insert(
                fields[1].to_owned(),
                (
                    usize::from_str_radix(bank, 16).unwrap(),
                    u16::from_str_radix(address, 16).unwrap(),
                ),
            );
        }
    }
    let mut cart = Cartridge::from_bytes(fs::read(&args[1]).unwrap());
    let save = fs::read(&args[3]).unwrap();
    let size = cart.ram.len();
    cart.ram.copy_from_slice(&save[..size]); // from_bytes has no save path, so nothing can be written back
    let mut gb = GameBoy::new(Model::Cgb(CgbRevision::default()));
    gb.mmu.load_cart(cart);
    let mut c = Capture {
        gb,
        symbols,
        frame: 0,
        recording: false,
    };
    // Skip the title and select Continue; callers supply gameplay inputs afterward.
    for (frames, keys) in [
        (180, 255),
        (1, 127),
        (120, 255),
        (2, 127),
        (100, 255),
        (2, 239),
        (160, 255),
        (2, 239),
        (120, 255),
    ] {
        c.frames(frames, keys);
    }
    c.recording = true;
    c.frames(2, 255);
    for step in args[4].split(',') {
        let (keys, frames) = step.split_once(':').expect("input must be button:frames");
        let mut mask = 255;
        for key in keys.split('+') {
            mask &= match key {
                "wait" => 255,
                "right" => 254,
                "left" => 253,
                "up" => 251,
                "down" => 247,
                "a" => 239,
                "b" => 223,
                "select" => 191,
                "start" => 127,
                _ => panic!("Unknown button: {key}"),
            };
        }
        c.frames(frames.parse().unwrap(), mask);
    }
    io::stdout().flush().unwrap();
}
