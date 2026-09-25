"""Analyze stable overworld snapshots; measure emitted OAM and pre-truncation demand."""
from .model import LIMITS


def scanlines(oam, height=8, visible_only=False):
    rows = [0] * 144
    for i in range(0, len(oam), 4):
        if visible_only and not 0 < oam[i+1] < 168:
            continue
        top = oam[i] - 16
        for y in range(max(0, top), min(144, top + height)):
            rows[y] += 1  # hardware evaluates Y even if X is off-screen
    return rows


def analyze_frame(rom, frame, follower=True):
    c = rom.c
    length = c["OBJECT_LENGTH"]
    objects = [frame["objects"][i:i + length] for i in range(0, len(frame["objects"]), length)]
    identities, refs, mismatches = set(), [], []
    requested_oam = []
    effect_types = {c['SPRITEMOVEDATA_' + name]: label for name, label in
                    [('SHADOW','shadow'),('EMOTE','emote'),('GRASS','grass'),
                     ('PUDDLE','splash'),('BOULDERDUST','dust'),
                     ('POKEBALL_OPENING','ball'),('POKEBALL_CLOSING','ball')]
                    if 'SPRITEMOVEDATA_' + name in c}
    for i, obj in enumerate(objects):
        sprite = obj[c["OBJECT_SPRITE"]]
        effect = effect_types.get(obj[c['OBJECT_MOVEMENT_TYPE']]) if obj[c['OBJECT_MAP_OBJECT_INDEX']] == 254 else None
        parent = obj[c['OBJECT_RANGE']] if effect else None
        if not follower and parent == 1:
            continue
        if not sprite or (i == 1 and not follower):
            continue
        if obj[c["OBJECT_FLAGS1"]] & 1 or obj[c["OBJECT_FLAGS2"]] & 64:
            continue
        requested = obj[c["OBJECT_PAL_INDEX"]]
        seen = set()
        while sprite >= c["SPRITE_VARS"] and sprite not in seen:
            seen.add(sprite)
            index = sprite - c["SPRITE_VARS"]
            sprite = frame["variables"][index] if index < len(frame["variables"]) else 0
        mon = sprite == c["SPRITE_FOLLOWER"] or c["SPRITE_POKEMON"] <= sprite < c["SPRITE_VARS"]
        mon &= sprite != c["SPRITE_AQUARIUM_MON"] and requested >> 4 != requested & 15
        glow = frame["glows"][i]
        prev = frame["previous_glows"][i]
        prev = prev & 127 if prev & 128 else glow
        key = ("mon" if mon else "normal", requested, glow, prev)
        identities.add(key)
        slot = obj[c["OBJECT_PALETTE"]] & 7
        loaded = ("mon" if frame["palette_types"][0] & (1 << slot) else "normal",
                  frame["palettes"][slot], frame["loaded_glows"][slot], frame["loaded_previous"][slot])
        ref = {"struct": i, "map_object": obj[c["OBJECT_MAP_OBJECT_INDEX"]],
               "sprite": obj[0], "x": obj[c["OBJECT_MAP_X"]] - 4, "y": obj[c["OBJECT_MAP_Y"]] - 4,
               "palette": key, "slot": slot, "loaded": loaded}
        if effect:
            ref.update(effect=effect, parent='follower' if parent == 1 else 'player' if parent == 0 else f'struct:{parent}')
        refs.append(ref)
        if loaded != key:
            mismatches.append(ref)
        face = obj[c["OBJECT_FACING"]]
        if face >= c["NUM_FACINGS"]:
            continue
        bank = rom.symbols["Facings"][0]
        address = rom.word(rom.offset("Facings") + face * 2)
        pos = rom.linear(bank, address)
        bg_aligned, bg_offset = bool(obj[c["OBJECT_PALETTE"]] & 16), bool(obj[c["OBJECT_FLAGS2"]] & 16)
        offset = (20 if bg_aligned else 8) if bg_offset else (16 if bg_aligned else 12)
        y = obj[c["OBJECT_SPRITE_Y"]] + obj[c["OBJECT_SPRITE_Y_OFFSET"]] + offset + frame["bg_offset"][1]
        x = obj[c["OBJECT_SPRITE_X"]] + obj[c["OBJECT_SPRITE_X_OFFSET"]] + 8 + frame["bg_offset"][0]
        for j in range(rom.data[pos]):
            dy, dx = rom.data[pos + 1 + j * 4:pos + 3 + j * 4]
            requested_oam.extend(((y + dy) & 255, (x + dx) & 255, 0, slot))
    weather = bool(frame["weather"][0] or frame["weather_cooldown"][0])
    m = rom.by_key.get(tuple(frame["map"]))
    fixed = set()
    if m:
        fixed = {(*p[:2], p[2], p[2]) for p in m.reserved}
    identities |= fixed
    palette_count = len(identities) + weather + (len(m.reserved) - len(fixed) if m else 0)
    height = 16 if frame["lcdc"] & 4 else 8
    rows = scanlines(requested_oam, height)
    actual = scanlines(frame["oam"], height)
    visible = scanlines(requested_oam, height, True)
    return {"frame": frame["frame"], "map": m.name if m else str(frame["map"]),
            "player": list(reversed(frame["player_yx"])), "follower": follower,
            "confidence": ("observed_with_weather_reserve" if weather else "observed") if follower else "counterfactual_without_follower",
            "oam": len(requested_oam) // 4 + weather, "scanline": max(rows) + weather,
            "scanline_y": rows.index(max(rows)), "palettes": palette_count,
            "offscreen_scanline_entries": max(rows) - visible[rows.index(max(rows))],
            "actual_oam_scanline": max(actual), "actual_oam_scanline_y": actual.index(max(actual)),
            "weather_minimum": int(weather), "palette_mismatches": mismatches,
            "contributors": refs, "palette_identities": sorted(identities),
            "note": "Demand is before OAM truncation; weather adds a one-particle worst-case reserve. No-follower demand also removes follower-owned temporary effects. Actual OAM is sampled separately."}


def summarize(rom, frames):
    maxima = {}
    failures = []
    counts = {"snapshots": 0, "palette_mismatch_frames": 0, "actual_scanline_overflow_frames": 0}
    for frame in frames:
        if frame.get("kind") != "frame":
            continue
        counts["snapshots"] += 1
        for follower in (False, True):
            case = analyze_frame(rom, frame, follower)
            for metric in LIMITS:
                key = (follower, metric)
                if key not in maxima or case[metric] > maxima[key][metric]:
                    maxima[key] = case
            if follower:
                if case["palette_mismatches"]:
                    counts["palette_mismatch_frames"] += 1
                    # Keep the first witness and every change in the affected objects.
                    signature = tuple((o["struct"], tuple(o["loaded"])) for o in case["palette_mismatches"])
                    if not failures or failures[-1]["signature"] != signature:
                        failures.append({"signature": signature, "case": case})
                counts["actual_scanline_overflow_frames"] += case["actual_oam_scanline"] > 10
    return {"counts": counts, "maxima": [{"metric": metric, "limit": LIMITS[metric], **case}
                                          for (_, metric), case in sorted(maxima.items())],
            "palette_failure_witnesses": [x["case"] for x in failures]}
