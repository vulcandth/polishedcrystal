"""Read compiled game data; use RGBDS itself to evaluate source constants."""
from dataclasses import dataclass, field
from pathlib import Path
import hashlib
import re
import subprocess
import tempfile
from functools import lru_cache

ROOT = Path(__file__).resolve().parents[2]
DEBUG_ROM = ROOT / 'polishedcrystal-debug-3.3.0.gbc'


def signed(n):
    return n - 256 if n > 127 else n


def decompress(data, start=0):
    """Polished LZ, including extended packed literals and overlapping copies."""
    out = bytearray()
    pos = start
    dictionary = (0, 255, 1, 2, 3, 254, 128, 7, 192, 127, 4, 15, 31, 63, 8, 252)
    while True:
        head = data[pos]
        pos += 1
        if head == 255:
            return bytes(out)
        if head >= 252:
            count = data[pos] + 1
            pos += 1
            for i in range(count):
                nibble = (data[pos + i // 2] >> (0 if i % 2 else 4)) & 15
                out.append(dictionary[nibble] if head == 253 else nibble << (4 if head == 252 else 0))
            pos += (count + 1) // 2
            continue
        if head >= 224:
            command, count = (head >> 2) & 7, ((head & 1) << 8) | data[pos]
            pos += 1
        else:
            command, count = head >> 5, head & 31
        count += (1, 2, 3, 1, 1, 1, 1)[command]
        if command == 0:
            out.extend(data[pos:pos + count])
            pos += count
        elif command in (1, 2):
            width = command
            out.extend(data[pos + i % width] for i in range(count))
            pos += width
        elif command == 3:
            out.extend(bytes(count))
        else:
            offset = data[pos]
            pos += 1
            if offset >= 128:
                source = len(out) + signed(offset)
            else:
                source = (offset << 8) | data[pos]
                pos += 1
            for i in range(count):
                index = source + (-i if command == 6 else i)
                if not 0 <= index < len(out):
                    raise ValueError("Invalid LZ backreference; ROM/symbol mismatch?")
                value = out[index]
                out.append(int(f"{value:08b}"[::-1], 2) if command == 5 else value)
        if len(out) > 65536:
            raise ValueError("Unterminated LZ stream")


def constants(rgbasm="rgbasm", defines=()):
    names = set()
    strings = set()
    for path in (ROOT / "constants").glob("*.asm"):
        text = path.read_text()
        strings.update(re.findall(r"^\s*DEF\s+(\w+)\s+EQUS", text, re.M))
        names.update(re.findall(r"^\s*(?:DEF|const|shift_const)\s+([A-Z][A-Z_0-9]*)", text, re.M))
        names.update("PAL_OW_" + x for x in re.findall(r"^\s*ow_npc_pal_const\s+(\w+)", text, re.M))
    names = {n for n in names - strings if "_" in n or n in {"PIKACHU", "SWIMMING"}}
    names.update(("OAM_COUNT", "OBJECT_LENGTH", "MAPOBJECT_LENGTH"))
    with tempfile.TemporaryDirectory(prefix="overworld-constants-") as directory:
        source = Path(directory) / "constants.asm"
        source.write_text('INCLUDE "includes.asm"\n' + '\n'.join(
            f'if DEF({name})\nPRINTLN "{name}={{d:{name}}}"\nendc' for name in sorted(names)
        ) + '\nSECTION "constants", ROM0\n db 0\n')
        command = [rgbasm, *["-D" + x for x in defines], "-o", str(source.with_suffix(".o")), str(source)]
        result = subprocess.run(command, cwd=ROOT, capture_output=True, text=True, check=True)
    return {name: int(value) for name, value in re.findall(r"^(\w+)=(-?\d+)$", result.stdout, re.M)}


@dataclass
class Obj:
    id: str
    map_name: str
    index: int
    x: int
    y: int
    sprite: int
    movement: int
    radius: int
    palette: int
    time: int
    kind: int
    sight: int
    script: int
    event: int
    source: str = ""
    positions: set = field(default_factory=set)
    aliases: list = field(default_factory=list)
    notes: list = field(default_factory=list)
    scripted: list = field(default_factory=list)


@dataclass
class Map:
    name: str
    key: tuple
    tileset: int
    environment: int
    width: int
    height: int
    collisions: dict
    objects: list
    warps: list
    connections: list
    seeds: set = field(default_factory=set)
    weather: bool = False
    reserved: tuple = ()
    callbacks: int = 0
    scenes: int = 0


class Rom:
    def __init__(self, path, symbols, values):
        self.path = Path(path)
        self.data = self.path.read_bytes()
        self.sha256 = hashlib.sha256(self.data).hexdigest()
        self.symbols_sha256 = hashlib.sha256(Path(symbols).read_bytes()).hexdigest()
        self.c = values
        self.symbols = {}
        for line in Path(symbols).read_text().splitlines():
            match = re.match(r"([\da-fA-F]+):([\da-fA-F]+) (\S+)", line)
            if match:
                bank, address, name = match.groups()
                self.symbols[name] = (int(bank, 16), int(address, 16))
        self.maps = {}
        self.by_key = {}
        self._faces = {}
        self._collisions = {}
        self.permissions = self.read("CollisionPermissionTable", 256)
        self.glows = {}
        pos = self.offset("GlowCollisions")
        while self.data[pos]:
            self.glows[self.data[pos]] = self.data[pos + 1]
            pos += 2
        self._read_maps()

    @staticmethod
    def linear(bank, address):
        return address if address < 0x4000 else bank * 0x4000 + address - 0x4000

    def offset(self, name):
        return self.linear(*self.symbols[name])

    def read(self, name, length, offset=0):
        pos = self.offset(name) + offset
        return self.data[pos:pos + length]

    def word(self, pos):
        return int.from_bytes(self.data[pos:pos + 2], "little")

    def far(self, pos):
        return self.linear(self.data[pos], self.word(pos + 1))

    @lru_cache(maxsize=None)
    def name(self, prefix, value):
        return next((k for k, v in self.c.items() if k.startswith(prefix) and v == value), f"{prefix}${value:02x}")

    def face(self, name):
        if name not in self._faces:
            pos = self.offset(name)
            self._faces[name] = tuple((signed(self.data[pos + 2 + i * 4]), signed(self.data[pos + 1 + i * 4]))
                                     for i in range(self.data[pos]))  # (x,y), tile offsets
        return self._faces[name]

    def movement(self, obj):
        return self.read("SpriteMovementData", 6, obj.movement * 6)

    def footprints(self, obj):
        action = self.name("OBJECT_ACTION_", self.movement(obj)[2]).removeprefix("OBJECT_ACTION_")
        fixed = {
            "EMOTE": ["FacingEmote"], "SHADOW": ["FacingShadow"],
            "FISHING": ["FacingFishDown", "FacingFishUp", "FacingFishLeft", "FacingFishRight"],
            "GRASS_SHAKE": ["FacingGrass1", "FacingGrass2"],
            "PUDDLE_SPLASH": ["FacingSplash1", "FacingSplash2"],
            "BOULDER_DUST": ["FacingBoulderDust1", "FacingBoulderDust2"],
            "BIG_SNORLAX": ["FacingBigDollSym"], "BIG_DOLL": ["FacingBigDollSym", "FacingBigDollAsym"],
            "BIG_GYARADOS": ["FacingBigGyarados1", "FacingBigGyarados2"],
            "BIG_HO_OH": ["FacingBigHoOh1", "FacingBigHoOh2"],
            "BIG_LUGIA": ["FacingBigLugia1", "FacingBigLugia2"],
            "SAILBOAT_TOP": ["FacingSailboatTop"], "SAILBOAT_BOTTOM": ["FacingSailboatBottom"],
            "ALOLAN_EXEGGUTOR": [f"FacingAlolanExeggutor{i}" for i in range(4)],
            "TINY_WINDOWS": [f"FacingTinyWindows{obj.radius}"],
            "FRUIT": ["FacingApricorn", "FacingBerry", "FacingPickedFruit"],
            "MUSEUM_DRILL": [["FacingMuseumDrillDown", "FacingMuseumDrillUp", "FacingArchTreeLeft", "FacingArchTreeRight"][self.movement(obj)[1]]],
        }
        names = fixed.get(action, ["FacingStepDown0"])
        if any(n not in self.symbols for n in names):
            obj.notes.append("Unresolved special facing; using largest compiled facing as an upper bound")
            names = [n for n in self.symbols if n.startswith("Facing") and "." not in n and n != "Facings"]
        return tuple(self.face(n) for n in names)

    def palette(self, obj):
        sprite = obj.sprite
        if obj.palette:
            value = obj.palette - 1
        elif sprite == self.c["SPRITE_FOLLOWER"]:
            value = (self.read("OverworldMonIconColors", 1, (self.c["PIKACHU"] - 1) * 2)[0] - 1) & 255
        elif sprite == self.c["SPRITE_MON_ICON"]:
            species, form = obj.radius, obj.sight & self.c["SPECIESFORM_MASK"]
            index = species - 1 + (256 if form & (1 << self.c["MON_EXTSPECIES_F"]) else 0)
            pos = self.offset("CosmeticSpeciesAndFormTable")
            i = 0
            while self.data[pos + i * 2]:
                if tuple(self.data[pos + i * 2:pos + i * 2 + 2]) == (species, form):
                    index = self.c["NUM_SPECIES"] + i
                    break
                i += 1
            value = (self.read("OverworldMonIconColors", 1, index * 2)[0] - 1) & 255
        elif sprite < self.c["SPRITE_POKEMON"]:
            value = self.read("SpriteHeaders", 4, (sprite - 1) * 4)[3] & 63
        else:
            # Identity is deliberately opaque, never silently merged with a known palette.
            obj.notes.append("Runtime/variable sprite palette unresolved")
            return ("unknown", obj.id)
        mon = sprite == self.c["SPRITE_FOLLOWER"] or self.c["SPRITE_POKEMON"] <= sprite < self.c["SPRITE_VARS"]
        mon &= sprite != self.c["SPRITE_AQUARIUM_MON"]
        return ("mon" if mon and value >> 4 != value & 15 else "normal", value)

    def collision_data(self, tileset):
        if tileset not in self._collisions:
            pos = self.offset("Tilesets") + (tileset - 1) * self.c["TILESET_LENGTH"]
            self._collisions[tileset] = decompress(self.data, self.linear(self.data[pos], self.word(pos + 3)))
        return self._collisions[tileset]

    def _read_maps(self):
        group = 0
        index = 0
        for line in (ROOT / "data/maps/maps.asm").read_text().splitlines():
            match = re.match(r"MapGroup(\d+):", line)
            if match:
                group, index = int(match[1]), 0
            match = re.match(r"\s*map (\w+),", line)
            if not match:
                continue
            index += 1
            name = match[1]
            # Source supplies names only; records, object macros, and layouts come from the ROM.
            header = self.offset(f"MapGroup{group}") + (index - 1) * self.c["MAP_LENGTH"]
            tileset, environment = self.data[header], self.data[header + 1] & 15
            attr = self.offset(name + "_MapAttributes")
            if self.word(header + 2) != self.symbols[name + "_MapAttributes"][1]:
                raise ValueError(f"Map pointer mismatch for {name}; rebuild matching ROM and symbols")
            height, width = self.data[attr + 1], self.data[attr + 2]
            if not width or not height or tileset > self.c["NUM_TILESETS"]:
                raise ValueError(f"Invalid header for {name}; rebuild ROM and symbols together")
            blocks = decompress(self.data, self.far(attr + 3))
            if len(blocks) != width * height:
                raise ValueError(f"Invalid block length for {name}: {len(blocks)} != {width * height}")
            collision = self.collision_data(tileset)
            cells = {(x, y): collision[blocks[(y // 2) * width + x // 2] * 4 + (y % 2) * 2 + x % 2]
                     for y in range(height * 2) for x in range(width * 2)}
            pos = self.far(attr + 6)
            scenes = self.data[pos]
            pos += 1 + scenes * 2
            callbacks = self.data[pos]
            pos += 1 + callbacks * 3
            warps = []
            for i in range(self.data[pos]):
                record = self.data[pos + 1 + i * 5:pos + 6 + i * 5]
                warps.append((record[1], record[0], record[3], record[4], record[2]))
            pos += 1 + self.data[pos] * 5
            pos += 1 + self.data[pos] * 5  # coord events
            pos += 1 + self.data[pos] * 5  # bg events
            objects = []
            source = ROOT / "maps" / (name + ".asm")
            lines = []
            if source.exists():
                lines = [i for i, line in enumerate(source.read_text().splitlines(), 1)
                         if re.match(r"\s*(object_event|\w+_event)\s", line) and not re.match(r"\s*(warp|coord|bg)_event", line)]
            size = self.c["OBJECT_EVENT_SIZE"]
            for i in range(self.data[pos]):
                start = pos + 1 + i * size
                r = self.data[start:start + size]
                # object_event packs time and type together. The analyzer uses 255 for all times.
                time_mask = r[6] >> 4
                slot = i + self.c["FIRST_MAP_OBJECT"]
                obj = Obj(f"{name}#{slot}", name, slot, signed((r[2] - 4) & 255), signed((r[1] - 4) & 255),
                          r[0], r[3], r[4], r[5], 255 if time_mask == 15 else time_mask, r[6] & 15,
                          r[7], self.word(start + 8), self.word(start + 10),
                          f"maps/{name}.asm:{lines[i] if i < len(lines) else 1}")
                objects.append(obj)
            m = Map(name, (group, index), tileset, environment, width * 2, height * 2,
                    cells, objects, warps, [], callbacks=callbacks, scenes=scenes)
            self.maps[name] = m
            self.by_key[m.key] = m
        # Decode connection records, including the shortened FakeRoute36 strip.
        def connection(record, direction, current, low=0, high=256):
            target = self.by_key[tuple(record[:2])]
            y, x = record[8:10]
            dx, dy = {"north": (-signed(x), -(y + 1)), "south": (-signed(x), current.height),
                      "west": (-(x + 1), -signed(y)), "east": (current.width, -signed(y))}[direction]
            return (target.name, dx, dy, direction, low, high)

        for m in self.maps.values():
            attr = self.offset(m.name + "_MapAttributes")
            flags, pos = self.data[attr + 9], attr + 10
            for mask, direction in [(8, "north"), (4, "south"), (2, "west"), (1, "east")]:
                if flags & mask:
                    m.connections.append(connection(self.data[pos:pos + 12], direction, m))
                    pos += 12
        pos = self.offset("DualMapConnections")
        while self.data[pos]:
            m = self.by_key[tuple(self.data[pos:pos + 2])]
            direction = ("south", "north", "west", "east")[self.data[pos + 2]]
            split = self.data[pos + 5]
            m.connections = [c for c in m.connections if c[3] != direction]
            m.connections += [connection(self.data[pos + 8:pos + 20], direction, m, 0, split),
                              connection(self.data[pos + 20:pos + 32], direction, m, split, 256)]
            pos += 32
        # Only inbound warps, Fly/blackout spawns, and actual connection edges seed access.
        for m in self.maps.values():
            for _, _, group, number, warp in m.warps:
                destination = self.by_key.get((group, number))
                if destination and 1 <= warp <= len(destination.warps):
                    destination.seeds.add(destination.warps[warp - 1][:2])
        spawns = self.read("SpawnPoints", (self.c["NUM_SPAWNS"] + 1) * 4)
        for i in range(0, len(spawns), 4):
            group, number, x, y = spawns[i:i + 4]  # macro emits argument 2 then 3 (x,y in table)
            if (group, number) in self.by_key:
                self.by_key[group, number].seeds.add((x, y))
        self._weather()
        pos = self.offset("DualObjectPalettes")
        while self.data[pos] != 255:
            group, number, a, b = self.data[pos:pos + 4]
            self.by_key[group, number].reserved = (("normal", a, 0), ("normal", b, 0))
            pos += 4

    def _weather(self):
        text = (ROOT / "data/maps/overcast_maps.asm").read_text()
        aliases = {m[1]: [x.strip() for x in m[2].split(",")]
                   for m in re.finditer(r"^\s*overcast_area (\w+), ([^\n;]+)", text, re.M)}
        ids = set()
        for name in re.findall(r"^\s*overcast_map (\w+)", text, re.M):
            ids.update(aliases.get(name, [name]))
        # Fixed/special weather branches supplement the random-overcast tables.
        for path in ("engine/overworld/weather.asm", "engine/events/overcast.asm"):
            ids.update(re.findall(r"\bMAP_([A-Z][A-Z0-9_]+)", (ROOT / path).read_text()))
        mapping = dict(re.findall(r"^\s*map_attributes (\w+), (\w+),", (ROOT / "data/maps/attributes.asm").read_text(), re.M))
        for m in self.maps.values():
            m.weather = mapping[m.name] in ids
