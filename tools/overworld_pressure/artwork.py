"""ROM-native, dependency-free background previews (day/clear base layout)."""
import base64
import struct
import zlib
from functools import lru_cache
from .rom import decompress


def png(width, height, pixels):
    def chunk(kind, data):
        return struct.pack('>I', len(data)) + kind + data + struct.pack('>I', zlib.crc32(kind + data))
    rows = b''.join(b'\0' + pixels[y * width * 3:(y + 1) * width * 3] for y in range(height))
    return (b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', width, height, 8, 2, 0, 0, 0))
            + chunk(b'IDAT', zlib.compress(rows, 9)) + chunk(b'IEND', b''))


def tile_pixels(data, index, attr, colors):
    start = index * 16
    if start + 16 > len(data):
        raise ValueError(f'Missing background tile {index}')
    result = bytearray()
    for y in range(8):
        row = 7 - y if attr & 64 else y
        a, b = data[start + row * 2:start + row * 2 + 2]
        for x in range(8):
            bit = x if attr & 32 else 7 - x
            result.extend(colors[((a >> bit) & 1) | (((b >> bit) & 1) << 1)])
    return bytes(result)


class Artwork:
    def __init__(self, rom):
        self.rom = rom

    def palettes(self, m):
        r = self.rom
        pos = r.offset('EnvironmentColorsPointers') + (m.environment & 7)
        indices = r.data[pos + r.data[pos] + 8:pos + r.data[pos] + 16]  # day
        raw = [r.read('TilesetBGPalette', 8, i * 8) for i in indices]
        # Apply compiled simple map/landmark/tileset overrides; callable effects
        # and state-dependent weather/swap palettes remain explicitly approximate.
        attr = r.offset(m.name + '_MapAttributes')
        header = r.offset(f'MapGroup{m.key[0]}') + (m.key[1] - 1) * r.c['MAP_LENGTH']
        landmark = r.data[header + 4]
        pos = r.offset('SpecialBGPalettes')
        bank = r.symbols['SpecialBGPalettes'][0]
        while r.data[pos]:
            kind = r.data[pos]
            pos += 1
            match = False
            if kind == 1:
                match = tuple(r.data[pos:pos + 2]) == m.key
                pos += 2
            elif kind in (2, 3):
                match = r.data[pos] == (landmark if kind == 2 else m.tileset)
                pos += 1
            flags, pointer = r.data[pos], r.word(pos + 1)
            pos += 3
            if not match:
                continue
            mode, first, count = flags >> 6, (flags >> 3) & 7, (flags & 7) + 1
            if mode < 3 and 0x4000 <= pointer < 0x8000:
                source = r.linear(bank, pointer) + (count * 8 if mode in (1, 2) else 0)
                raw[first:first + count] = [r.data[source + i * 8:source + i * 8 + 8] for i in range(count)]
            break
        if m.environment < r.c['FIRST_INDOOR_ENV'] and m.tileset not in [r.c[k] for k in ('TILESET_SNOWTOP_MOUNTAIN', 'TILESET_FOREST', 'TILESET_FARAWAY_ISLAND')]:
            roof = r.read('RoofPals', 4, m.key[0] * 12)
            raw[6] = raw[6][:2] + roof + raw[6][6:]
        return tuple(tuple(tuple(((int.from_bytes(p[i:i + 2], 'little') >> shift) & 31) * 255 // 31
                                 for shift in (0, 5, 10)) for i in range(0, 8, 2)) for p in raw)

    @lru_cache(maxsize=None)
    def tileset(self, tileset, roof, colors):
        r = self.rom
        pos = r.offset('Tilesets') + (tileset - 1) * r.c['TILESET_LENGTH']
        meta = decompress(r.data, r.linear(r.data[pos], r.word(pos + 1)))
        attrs = decompress(r.data, r.linear(r.data[pos], r.word(pos + 5)))
        banks = [bytearray(4096), bytearray(4096)]
        for i, bank, offset in [(0, 0, 0), (1, 1, 0), (2, 1, 2048)]:
            gfx = decompress(r.data, r.far(pos + 7 + i * 3))
            banks[bank][offset:offset + len(gfx)] = gfx
        if roof != 255 and tileset < r.c['NO_ROOF_TILESETS']:
            p = r.word(r.offset('MapGroupRoofGFX') + roof * 2)
            gfx = decompress(r.data, r.linear(r.symbols['NewBarkRoofGFX'][0], p))
            banks[0][160:160 + len(gfx)] = gfx
        sand = decompress(r.data, r.offset('CoastSandTileGFX'))
        start = r.c['COAST_SAND_TILE'] * 16
        banks[1][start:start + len(sand)] = sand
        blocks = []
        for b in range(len(meta) // 16):
            pixels = bytearray(32 * 32 * 3)
            for t in range(16):
                index, a = meta[b * 16 + t], attrs[b * 16 + t]
                tile = tile_pixels(banks[bool(a & 8)], index, a, colors[a & 7])
                for y in range(8):
                    target = ((t // 4 * 8 + y) * 32 + t % 4 * 8) * 3
                    pixels[target:target + 24] = tile[y * 24:y * 24 + 24]
            blocks.append(bytes(pixels))
        return blocks

    def render(self, m):
        r = self.rom
        roof = r.read('MapGroupRoofs', 1, m.key[0])[0]
        blocks = self.tileset(m.tileset, roof, self.palettes(m))
        layout = decompress(r.data, r.far(r.offset(m.name + '_MapAttributes') + 3))
        width, height = m.width * 16, m.height * 16
        pixels = bytearray(width * height * 3)
        for i, b in enumerate(layout):
            x, y = i % (m.width // 2) * 32, i // (m.width // 2) * 32
            for line in range(32):
                start = ((y + line) * width + x) * 3
                pixels[start:start + 96] = blocks[b][line * 96:line * 96 + 96]
        return {'data': 'data:image/png;base64,' + base64.b64encode(png(width, height, pixels)).decode(),
                'width': width, 'height': height,
                'note': 'Compiled base layout, representative day/clear colors. Animated tiles, scripted block edits and runtime palette effects are not a screenshot.'}
