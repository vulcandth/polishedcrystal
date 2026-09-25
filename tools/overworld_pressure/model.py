"""Terrain reachability and conservative, separately maximized resource demands.

A static warning is a candidate, not proof of a simultaneously reachable NPC state.
The trace analyzer supplies observed witnesses without those approximations.
"""
from collections import deque
from dataclasses import replace
from functools import lru_cache
from itertools import product
from .rom import Obj
from .scripted import ScriptPaths
from .effects import Effects
from .visibility import Visibility

DIRECTIONS = ((0, 1), (0, -1), (-1, 0), (1, 0))
SIDE_MASKS = (8, 4, 1, 2, 10, 6, 9, 5)
LEDGES = ((3,), (2,), (1,), (0,), (0, 3), (0, 2), (1, 3), (1, 2))
LIMITS = {"scanline": 10, "oam": 40, "palettes": 8}
TIMES = {"morn": 0, "day": 1, "nite": 2, "eve": 3}


def neighbors(cells, permissions, point, surf=False, npc=False, water=False, blocked=frozenset()):
    """Engine side walls, two-cell ledge jumps and diagonal stairs."""
    old = cells.get(point, 7)
    for direction, (dx, dy) in enumerate(DIRECTIONS):
        # Currents and door exits override the player's input. Surf assumes field
        # moves unlocked, so a waterfall can also be climbed using its field move.
        if not npc:
            forced = (3, 2, 1, 0)[old & 3] if old & 0xf0 == 0x30 else {0x71: 0, 0x73: 1, 0x7a: 0, 0x7b: 0}.get(old)
            if forced is not None and direction != forced and not (surf and old == 0x33 and direction == 1):
                continue
        dest = (point[0] + dx, point[1] + dy)
        tile = cells.get(dest, 7)
        side_wall = (old & 0xf0 == 0xb0 and SIDE_MASKS[old & 7] & (1 << (1, 0, 2, 3)[direction])
                     or tile & 0xf0 == 0xb0 and SIDE_MASKS[tile & 7] & (1 << (0, 1, 3, 2)[direction]))
        permission = permissions[tile] & 15
        walkable = permission == (1 if water else 0) or surf and permission == 1
        if not side_wall and walkable and tile != 0x60 and dest not in blocked:
            yield dest
            continue
        if npc:
            continue
        # TryJump / TryStairs run only after an ordinary step fails. The ledge
        # itself is a legal standing tile; the next tile is crossed in midair.
        if old & 0xf0 == 0xa0 and direction in LEDGES[old & 7]:
            dest = (point[0] + dx * 2, point[1] + dy * 2)
        elif old in (0xc0, 0xc1, 0xc2, 0xc3) and direction == (3 if old % 2 == 0 else 2):
            dest = (point[0] + dx * 2, point[1] + (1 if old < 0xc2 else -1))
        else:
            continue
        tile = cells.get(dest, 7)
        if tile != 0x60 and (permissions[tile] & 15) == 0 and dest not in blocked:
            yield dest


def flood(cells, permissions, starts, surf=False, npc=False, water=False, blocked=frozenset()):
    reached = {p for p in starts if p in cells and p not in blocked and cells[p] != 0x60
               and ((permissions[cells[p]] & 15) == (1 if water else 0)
                    or (surf and (permissions[cells[p]] & 15) == 1))}
    queue = deque((p, None, None) for p in reached)
    seen = set(queue)
    while queue:
        p, incoming, spin = queue.popleft()
        tile = cells[p]
        moves = list(neighbors(cells, permissions, p, surf, npc, water, blocked))
        if not npc:
            if tile == 0x80:
                spin = None
            elif 0x81 <= tile <= 0x84:
                spin = (1, 0, 2, 3)[tile - 0x81]
            forced = spin if spin is not None else incoming if tile == 0x23 else None
            if forced is not None:
                dx, dy = DIRECTIONS[forced]
                forward = [q for q in moves if (q[0] - p[0]) * dx + (q[1] - p[1]) * dy > 0]
                if forward:
                    moves = forward
                else:  # bumping ends the slide/spin and permits another direction
                    spin = None
        for q in moves:
            direction = 0 if q[1] > p[1] else 1 if q[1] < p[1] else 3 if q[0] > p[0] else 2
            state = (q, direction if cells[q] == 0x23 and not npc else None, spin if not npc else None)
            reached.add(q)
            if state not in seen:
                seen.add(state)
                queue.append(state)
    return reached


def push_positions(cells, permissions, start, player_starts, blocked=frozenset()):
    """Single-boulder push search: player must reach the square behind each push.

Other movable objects are relaxed, so multi-boulder puzzles remain upper bounds.
A player flood per boulder location/component prevents pulling around corners.
"""
    positions = {start}
    initial = []
    covered = set()
    for seed in sorted(player_starts):
        if seed in covered:
            continue
        region = flood(cells, permissions, [seed], blocked=blocked | {start})
        covered |= region
        if region:
            initial.append((start, seed))
    queue = deque(initial)
    seen = set()
    while queue:
        boulder, player = queue.popleft()
        region = flood(cells, permissions, [player], blocked=blocked | {boulder})
        if not region:
            continue
        key = (boulder, frozenset(region))
        if key in seen:
            continue
        seen.add(key)
        allowed = set(neighbors(cells, permissions, boulder, npc=True, blocked=blocked))
        for dx, dy in DIRECTIONS:
            behind, ahead = (boulder[0] - dx, boulder[1] - dy), (boulder[0] + dx, boulder[1] + dy)
            if behind in region and ahead in allowed:
                positions.add(ahead)
                queue.append((ahead, boulder))
    return positions


def palette_assignment(options, base, budget):
    """Maximum bipartite matching: one identity per object, one object per new slot.

Multiple glow positions of ONE wandering NPC must not consume multiple slots.
"""
    owners = {}
    def assign(i, seen):
        for key in sorted(options[i], key=str):
            if key in base or key in seen:
                continue
            seen.add(key)
            if key not in owners or assign(owners[key], seen):
                owners[key] = i
                return True
        return False
    for i in range(len(options)):
        assign(i, set())
    return {i: key for key, i in list(owners.items())[:budget]}


def distinct_palette_count(options, base, budget):
    assigned = palette_assignment(options, base, budget)
    return len(base) + len(assigned), sorted(base | set(assigned.values()), key=str)


def deduplicate(objects):
    """Match repeated *cross-map* objects at the same world anchor and sprite.

Keep co-located same-map parts (e.g. sailboat halves), and preserve aliases.
This matches ReassociateMapObjectsOrDelete's sprite+coordinate identity.
"""
    result = []
    for obj in objects:
        found = next((p for p in result if p.map_name != obj.map_name
                      and (p.x, p.y, p.sprite) == (obj.x, obj.y, obj.sprite)
                      and not any(a.split("#")[0] == obj.map_name for a in p.aliases)), None)
        if found:
            found.aliases.append(obj.id)
            found.positions |= obj.positions
            found.scripted.extend(obj.scripted)
            if (found.movement, found.palette, found.event) != (obj.movement, obj.palette, obj.event):
                found.notes.append("Connection alias has differing metadata; transition state requires trace verification")
        else:
            result.append(replace(obj, positions=set(obj.positions), aliases=list(obj.aliases), notes=list(obj.notes), scripted=list(obj.scripted)))
    return result


@lru_cache(maxsize=16384)
def row_profile(footprints, tops):
    """Maximum of alternative facings/positions, not a sum of alternatives."""
    rows = [0] * 144
    for top in tops:
        for footprint in footprints:
            local = [0] * 144
            for _, y in footprint:
                # Hardware Y wraps at 256; X-offscreen sprites still count on a scanline.
                y = ((top + y + 16) & 255) - 16
                for line in range(max(0, y), min(144, y + 8)):
                    local[line] += 1
            rows = [max(a, b) for a, b in zip(rows, local)]
    return tuple(rows)


@lru_cache(maxsize=16384)
def emitted_profile(footprints, origins, y_offset=0, visible_only=False, refresh_cull=False):
    """Measure normal-frame emission, optionally applying menu/refresh culling.

HandleMapBackground calls _UpdateSprites directly. CheckCurSpriteCoveredByTextbox
only runs through UpdateMapObjectDataAndSprites (text/menu/explicit refreshes).
Normal loaded objects can emit invisible tiles at either horizontal edge. The
hardware selects by Y; visible_only separately measures pixel intersection.
"""
    if refresh_cull:
        origins = tuple((left, top) for left, top in origins if -16 <= left < 160 and -16 <= top < 144)
    if not visible_only:
        return (max(map(len, footprints)) if origins else 0,
                row_profile(footprints, tuple(sorted({top + y_offset for _, top in origins}))))
    rows = [0] * 144
    oam = 0
    for left, top in origins:
        for shape in footprints:
            oam = max(oam, len(shape))
            local = [0] * 144
            for dx, dy in shape:
                x = ((left + dx + 8) & 255) - 8
                if visible_only and not -8 < x < 160:
                    continue
                y = ((top + y_offset + dy + 16) & 255) - 16
                for line in range(max(0, y), min(144, y + 8)):
                    local[line] += 1
            rows = [max(a, b) for a, b in zip(rows, local)]
    return oam, tuple(rows)


class Analyzer:
    def __init__(self, rom, surf=False, state=None):
        self.rom, self.surf = rom, surf
        self.state = state if state is not None else {}
        if not isinstance(self.state, dict) or set(self.state) - {"hidden_events", "hidden_objects", "seeds"}:
            raise ValueError("State must be an object containing hidden_events, hidden_objects, and/or seeds")
        events, objects, seeds = (self.state.get("hidden_events", []), self.state.get("hidden_objects", []),
                                  self.state.get("seeds", {}))
        if not isinstance(events, list) or not isinstance(objects, list) or not isinstance(seeds, dict):
            raise ValueError("State hidden_events/hidden_objects must be lists and seeds must be a map")
        if any(not isinstance(e, (str, int)) or isinstance(e, str) and e not in rom.c for e in events):
            raise ValueError("Unknown event name in state hidden_events")
        known_objects = {o.id for m in rom.maps.values() for o in m.objects}
        if any(not isinstance(o, str) or o not in known_objects for o in objects):
            raise ValueError("Unknown object ID in state hidden_objects")
        for name, positions in seeds.items():
            if name not in rom.maps or not isinstance(positions, list):
                raise ValueError("Unknown map or invalid coordinate list in state seeds")
            for p in positions:
                if (not isinstance(p, list) or len(p) != 2 or any(not isinstance(n, int) for n in p)
                        or tuple(p) not in rom.maps[name].collisions
                        or not flood(rom.maps[name].collisions, rom.permissions, [tuple(p)], surf)):
                    raise ValueError(f"Invalid or non-traversable entry seed for {name}: {p}")
        self.hidden_events = {rom.c.get(str(e), e) for e in events}
        self.hidden_objects = set(self.state.get("hidden_objects", []))
        self.reachable = {}
        self.entry_seeds = {}
        self.hard = {}
        self.prepared = {}
        self.scripts = ScriptPaths()
        self.script_cache = {m.name: self.scripts.paths(m) for m in rom.maps.values()}
        self.visibility = Visibility(rom, self.scripts)
        self.glow_history_cache = {}
        self.glow_domain_cache = {}
        self._glow_context_cells = None
        self.palette_cache = {}
        self.shape_cache = {}
        self.contribution_cache = {}
        self._reachability()
        self.effects = Effects(self)
        self.effects_enabled = True

    def active(self, obj, time=None):
        return (obj.event not in self.hidden_events and obj.id not in self.hidden_objects
                and (time is None or obj.time == 255 or obj.time & (1 << time)))

    def moving(self, obj):
        name = self.rom.name("SPRITEMOVEDATA_", obj.movement)
        return any(x in name for x in ("WANDER", "WALK_", "SWIM_", "STRENGTH_BOULDER"))

    def obstacle(self, obj):
        flags = self.rom.movement(obj)[3]
        return not (flags & (self.rom.c["EMOTE_OBJECT"] | self.rom.c["NOCLIP_OBJS"]))

    def occupied(self, obj, anchor=None):
        x, y = anchor if anchor is not None else (obj.x, obj.y)
        size = 2 if self.rom.movement(obj)[5] & self.rom.c["BIG_OBJECT"] else 1
        return {(x + dx, y + dy) for dx in range(size) for dy in range(size)}

    def _reachability(self):
        r = self.rom
        for m in r.maps.values():
            hard = set().union(*(self.occupied(o) for o in m.objects
                                 if self.active(o) and o.event == 65535 and o.time == 255
                                 and not self.moving(o) and o.index not in self.script_cache[m.name][0] and self.obstacle(o)))
            # Removable trees/rocks and big dolls do not permanently sever access.
            for o in m.objects:
                if any(x in r.name("SPRITEMOVEDATA_", o.movement) for x in ("CUTTABLE", "SMASHABLE", "BIGDOLL")):
                    hard -= self.occupied(o)
            self.hard[m.name] = hard
            seeds = m.seeds | {tuple(p) for p in self.state.get("seeds", {}).get(m.name, [])}
            self.entry_seeds[m.name] = set(seeds)
            self.reachable[m.name] = flood(m.collisions, r.permissions, seeds, self.surf, blocked=hard)
        # Cross only real, reachable boundary cells. Never seed every floor island.
        changed = True
        while changed:
            changed = False
            for m in r.maps.values():
                seeds = set()
                for other, dx, dy, direction, low, high in m.connections:
                    neighbor = r.maps[other]
                    if direction in ("north", "south"):
                        edges = ((x, 0 if direction == "north" else m.height - 1) for x in range(max(0, low), min(m.width, high)))
                        step = (0, -1 if direction == "north" else 1)
                    else:
                        edges = ((0 if direction == "west" else m.width - 1, y) for y in range(max(0, low), min(m.height, high)))
                        step = (-1 if direction == "west" else 1, 0)
                    for p in edges:
                        q = (p[0] + step[0] - dx, p[1] + step[1] - dy)
                        if q in self.reachable[neighbor.name]:
                            outside = (p[0] + step[0], p[1] + step[1])
                            crossing = {outside: neighbor.collisions[q], p: m.collisions[p]}
                            if p in neighbors(crossing, r.permissions, outside, self.surf,
                                              blocked=self.hard[m.name]):
                                seeds.add(p)
                self.entry_seeds[m.name] |= seeds
                old = self.reachable[m.name]
                new = flood(m.collisions, r.permissions, self.entry_seeds[m.name], self.surf, blocked=self.hard[m.name])
                if len(new) > len(old):
                    self.reachable[m.name] = new
                    changed = True

    def prepare(self, name):
        if name in self.prepared:
            return self.prepared[name]
        r, m = self.rom, self.rom.maps[name]
        output = []
        for original in m.objects:
            if not self.active(original):
                continue
            obj = replace(original, positions={(original.x, original.y)}, notes=[])
            movement = r.name("SPRITEMOVEDATA_", obj.movement)
            if "STRENGTH_BOULDER" in movement:
                obj.positions = push_positions(m.collisions, r.permissions, (obj.x, obj.y),
                                               self.entry_seeds[name], self.hard[name] - {(obj.x, obj.y)})
                obj.notes.append("Push envelope relaxes other movable/conditional objects")
            elif self.moving(obj):
                rx, ry = obj.radius & 15, obj.radius >> 4
                if "UP_DOWN" in movement:
                    rx = 0
                if "LEFT_RIGHT" in movement:
                    ry = 0
                cells = {p: t for p, t in m.collisions.items() if abs(p[0] - obj.x) <= rx and abs(p[1] - obj.y) <= ry}
                obj.positions = flood(cells, r.permissions, [(obj.x, obj.y)], npc=True,
                                      water=bool(r.movement(obj)[5] & r.c["SWIMMING"]),
                                      blocked=self.hard[name] - {(obj.x, obj.y)}) or {(obj.x, obj.y)}
                obj.notes.append("NPC positions are independent movement envelopes, not a joint schedule")
            obj.scripted = self.script_cache[name][0].get(obj.index, [])
            if obj.scripted:
                obj.positions |= {p for path in obj.scripted for p in path['path']}
                obj.notes.append("Literal scripted paths from spawn/moveobject starts; branch order, start state and event conditions require replay")
            if obj.event != 65535:
                obj.notes.append("Visibility follows explored callback/swap state; unresolved flags remain potentially present")
            self.palette_cache[obj.id] = r.palette(obj)
            self.shape_cache[obj.id] = r.footprints(obj)
            output.append(obj)
        self.prepared[name] = output
        return output

    def neighborhood(self, name, connection=None):
        m = self.rom.maps[name]
        objects = self.prepare(name)
        cells = dict(m.collisions)
        if connection:
            other, dx, dy, _, _, _ = connection
            neighbor = self.rom.maps[other]
            cells = {(x + dx, y + dy): tile for (x, y), tile in neighbor.collisions.items()} | cells
            objects = objects + [replace(o, x=o.x + dx, y=o.y + dy,
                                         positions={(x + dx, y + dy) for x, y in o.positions},
                                         scripted=[{**p, 'path': [(x+dx,y+dy) for x,y in p['path']],
                                                    'jumps': [(x+dx,y+dy) for x,y in p.get('jumps',[])]} for p in o.scripted])
                                 for o in self.prepare(other)]
        return deduplicate(objects), cells

    def glow_options(self, base, positions, domain, cells, transitions=True, scripted=()):
        options = {}
        # Cache within a context by cell/domain contents. Ordinary maps have no
        # glow and take the fast path. Four steps conservatively cover a 15-frame
        # fade at the fastest supported four-frame walking speed.
        if cells is not self._glow_context_cells:
            self._glow_context_cells = cells
            self.glow_history_cache.clear()
            self._context_glows = frozenset((p, self.rom.glows[t]) for p,t in cells.items() if t in self.rom.glows)
        glow_cells = self._context_glows
        if not glow_cells:
            p = min(positions)
            return {(*base, 0, 0): (p, p)}
        glow_map = dict(glow_cells)
        entry = self.glow_domain_cache.get(id(domain))
        if entry is None or entry[0] is not domain:
            if len(self.glow_domain_cache) > 1024:
                self.glow_domain_cache.clear()
            entry = (domain, frozenset(domain))
            self.glow_domain_cache[id(domain)] = entry
        domain_key = entry[1]
        for p in sorted(positions):
            glow = glow_map.get(p, 0)
            options.setdefault((*base, glow, glow), (p, p))
            if transitions:
                cache_key = (glow_cells, domain_key, p)
                if cache_key not in self.glow_history_cache:
                    origins, seen, queue = {}, {p}, deque([(p, 0)])
                    while queue:
                        current, distance = queue.popleft()
                        if distance >= 4:
                            continue
                        for dx,dy in DIRECTIONS:
                            old = current[0]+dx, current[1]+dy
                            if old in seen or old not in domain:
                                continue
                            if current not in neighbors(cells, self.rom.permissions, old, surf=True):
                                continue
                            seen.add(old)
                            previous = glow_map.get(old, 0)
                            if previous != glow:
                                origins.setdefault(previous, old)
                            else:
                                queue.append((old, distance+1))
                    if len(self.glow_history_cache) > 16384:
                        self.glow_history_cache.clear()
                    self.glow_history_cache[cache_key] = origins
                for previous, old in self.glow_history_cache[cache_key].items():
                    options.setdefault((*base, glow, previous), (p, old))
        if transitions:
            for script in scripted:
                previous, old, origin, remaining = None, None, None, 0
                for p in script['path']:
                    glow = glow_map.get(p, 0)
                    if old is not None and glow != previous:
                        origin, old_glow, remaining = old, previous, 4
                    if remaining and p in positions:
                        options.setdefault((*base, glow, old_glow), (p, origin))
                    old, previous, remaining = p, glow, max(0, remaining-1)
        return options

    def options(self, obj, positions, cells, transitions):
        return set(self.glow_options(self.palette_cache[obj.id], positions, obj.positions, cells, transitions, obj.scripted))

    def visible(self, p, player):
        return -5 <= p[0] - player[0] <= 6 and -5 <= p[1] - player[1] <= 5

    def sprite_samples(self, obj, positions, player, subpixel=True):
        data = self.rom.movement(obj)
        bounce = data[2] == self.rom.c.get("OBJECT_ACTION_BOUNCE")
        for p in sorted(positions, key=lambda p: (abs(p[0]-obj.x)+abs(p[1]-obj.y), p)):
            phases = {(0, 0)}
            if bounce:
                phases.update((0, y) for y in range(-8, 1))
            if subpixel:
                for dx, dy in DIRECTIONS:
                    if (p[0]+dx, p[1]+dy) in obj.positions:
                        phases.update((dx*n, dy*n) for n in range(1, 16))
            for px, py in sorted(phases, key=lambda p: (abs(p[0])+abs(p[1]), p)):
                yield p, px, py, (64+16*(p[0]-player[0])+px, 64+16*(p[1]-player[1])+py)

    def contribution(self, obj, positions, player, subpixel):
        cache_key = (obj.id, tuple(sorted(positions)), player, subpixel, frozenset(obj.positions))
        if cache_key in self.contribution_cache:
            return self.contribution_cache[cache_key]
        data = self.rom.movement(obj)
        bg_aligned, bg_offset = bool(data[5] & 16), bool(data[4] & 16)
        y_offset = (4 if bg_aligned else -8) if bg_offset else (0 if bg_aligned else -4)
        origins = tuple(sorted({origin for _, _, _, origin in self.sprite_samples(obj, positions, player, subpixel)}))
        value = emitted_profile(self.shape_cache[obj.id], origins, y_offset)
        if len(self.contribution_cache) > 32768:
            self.contribution_cache.clear()
        self.contribution_cache[cache_key] = value
        return value

    def trainer_positions(self, obj, positions, player, obstacles, follower):
        if obj.kind not in (2, 3):
            return []
        movement = self.rom.name("SPRITEMOVEDATA_", obj.movement)
        facing = self.rom.movement(obj)[1]
        result = []
        for p in positions:
            dx, dy = player[0] - p[0], player[1] - p[1]
            if (dx and dy) or not 0 < abs(dx) + abs(dy) <= obj.sight:
                continue
            direction = 0 if dy > 0 else 1 if dy < 0 else 3 if dx > 0 else 2
            if "STANDING" in movement and direction != facing:
                continue
            sx, sy = DIRECTIONS[direction]
            gap = {(p[0] + sx * n, p[1] + sy * n) for n in range(1, abs(dx) + abs(dy))}
            if not gap & (obstacles | ({follower} if follower else set())):
                result.append(p)
        return result

    def evaluate(self, m, objects, cells, player, follower, weather, emotes, time,
                 player_palette, subpixel=True, transitions=True):
        fixed_obstacles = set().union(*(self.occupied(o, next(iter(o.positions))) for o in objects
                                        if self.active(o, time) and len(o.positions) == 1 and self.obstacle(o)))
        if player in fixed_obstacles:
            return []
        nearby = [(o, {p for p in o.positions if self.visible(p, player)
                             and (not self.obstacle(o) or player not in self.occupied(o, p))})
                  for o in objects if self.active(o, time)]
        nearby = [(o, ps) for o, ps in nearby if ps]
        follower_positions = [None]
        if follower:
            follower_positions = [p for p in neighbors(cells, self.rom.permissions, player)
                                  if p not in fixed_obstacles and abs(p[0]-player[0]) + abs(p[1]-player[1]) == 1]
            if not follower_positions:  # hidden/stowed follower, no invented wall placement
                return []
        results = []
        for fp in follower_positions:
            scenarios = [(None, None)] if "none" in emotes else []
            for o, ps in nearby:
                eligible = self.trainer_positions(o, ps, player, fixed_obstacles - {(o.x, o.y)}, fp)
                if "any" in emotes:
                    eligible = sorted(ps)
                if ("trainer" in emotes or "any" in emotes) and eligible:
                    # Same-map moving trainers can have different palette glows: keep every eligible cell.
                    scenarios.extend((o, p) for p in eligible)
            for host, host_pos in scenarios:
                base = {("normal", player_palette, self.rom.glows.get(cells.get(player, 0), 0),
                         self.rom.glows.get(cells.get(player, 0), 0))}
                rows = list(row_profile((self.rom.face("FacingStepDown0"),), (60,)))
                total = 4
                if fp:
                    glow = self.rom.glows.get(cells.get(fp, 0), 0)
                    pal = (self.rom.read("OverworldMonIconColors", 1, (self.rom.c["PIKACHU"] - 1) * 2)[0] - 1) & 255
                    base.add(("mon", pal, glow, glow))
                    fr = row_profile((self.rom.face("FacingStepDown0"),), (60 + 16 * (fp[1] - player[1]),))
                    rows = [a + b for a, b in zip(rows, fr)]
                    total += 4
                reserved = {(*p[:2], p[2], p[2]) for p in m.reserved}
                base |= reserved
                extra_reserved = len(m.reserved) - len(reserved) + bool(weather)
                if host:
                    base |= self.options(host, {host_pos}, cells, False)
                    base.add(("normal", self.rom.c["PAL_OW_EMOTE_BLACK"],
                              self.rom.glows.get(cells.get(host_pos, 0), 0),
                              self.rom.glows.get(cells.get(host_pos, 0), 0)))
                    n, host_rows = self.contribution(host, {host_pos}, player, False)
                    emote_shape = self.rom.face("FacingEmote")
                    emote_n, emote_rows = emitted_profile((emote_shape,), ((64 + 16 * (host_pos[0] - player[0]),
                                                                          48 + 16 * (host_pos[1] - player[1])),), -4)
                    total += n + emote_n
                    rows = [a + b + c for a, b, c in zip(rows, host_rows, emote_rows)]
                # The Pikachu slot remains reserved in this branch even for no-follower comparisons.
                budget = self.rom.c["NUM_OBJECT_STRUCTS"] - 2 - (2 if host else 0)
                contributions, palettes, refs = [], [], []
                for obj, ps in nearby:
                    if host and obj.id == host.id:
                        continue
                    if fp and self.obstacle(obj):
                        ps = {p for p in ps if fp not in self.occupied(obj, p)}
                    if not ps:
                        continue
                    contributions.append(self.contribution(obj, ps, player, subpixel))
                    palettes.append(self.options(obj, ps, cells, transitions))
                    refs.append({"id": obj.id, "source": obj.source, "aliases": obj.aliases,
                                 "anchor": [obj.x, obj.y], "candidate_cells": len(ps),
                                 "palette_options": sorted(palettes[-1], key=str), "notes": sorted(set(obj.notes))})
                # One identity per actor: old/new glow endpoints are alternatives,
                # not extra slots on the same object. Include player and follower.
                actor_options = [self.glow_options(("normal", player_palette), {player},
                                 self.reachable[m.name], cells, transitions)]
                if fp:
                    actor_options.append(self.glow_options(("mon", pal), {fp},
                                         cells, cells, transitions))
                if host:
                    actor_options.append(self.glow_options(self.palette_cache[host.id], {host_pos},
                                         host.positions, cells, transitions, host.scripted))
                    actor_options.append({("normal", self.rom.c["PAL_OW_EMOTE_BLACK"],
                                          self.rom.glows.get(cells.get(host_pos, 0), 0),
                                          self.rom.glows.get(cells.get(host_pos, 0), 0)): (host_pos, host_pos)})
                palette_count, identities, chosen = -1, [], None
                for keys in product(*(sorted(o, key=str) for o in actor_options)):
                    count, ids = distinct_palette_count(palettes, reserved | set(keys), budget)
                    if count > palette_count:
                        palette_count, identities, chosen = count, ids, keys
                actors = []
                actor_ids = ["player"] + (["follower"] if fp else []) + ([host.id, "emote"] if host else [])
                for identity, options, actor_id in zip(chosen, actor_options, actor_ids):
                    position, previous = options[identity]
                    actors.append({"id": actor_id, "position": position, "previous": previous, "palette": identity})
                fixed_oam = total
                total += sum(sorted((c[0] for c in contributions), reverse=True)[:budget]) + weather
                scan = [rows[i] + sum(sorted((c[1][i] for c in contributions), reverse=True)[:budget]) + weather for i in range(144)]
                results.append({"player": list(player), "follower": list(fp) if fp else None,
                                "weather_oam": weather, "emote": host.id if host else None,
                                "emote_cell": list(host_pos) if host_pos else None, "time": time,
                                "scanline": max(scan), "scanline_y": scan.index(max(scan)), "oam": total,
                                "palettes": palette_count + extra_reserved,
                                "object_candidates": len(contributions) + (2 if host else 0),
                                "object_capacity": self.rom.c["NUM_OBJECT_STRUCTS"] - 2,
                                "palette_options": identities, "contributors": refs, "actors": actors,
                                "reserved_palettes": sorted(reserved),
                                "confidence": "static_upper_bound", "effects_mode": "none"})
                with_effects = self.effects.augment(results[-1], nearby, cells, player, fp, host, budget, fixed_oam, rows, actor_options) if self.effects_enabled else None
                if with_effects:
                    results.append(with_effects)
        return results

    def placement(self, obj, positions, player, metric, line, subpixel=True):
        shapes = self.shape_cache[obj.id]
        data = self.rom.movement(obj)
        aligned, offset = bool(data[5] & 16), bool(data[4] & 16)
        yoffset = (4 if aligned else -8) if offset else (0 if aligned else -4)
        best = None
        for p, px, py, origin in self.sprite_samples(obj, positions, player, subpixel):
            for shape in shapes:
                count, rows = emitted_profile((shape,), (origin,), yoffset)
                value = rows[line] if metric == 'scanline' else count
                _, visible = emitted_profile((shape,), (origin,), yoffset, True)
                if (best is None or value > best['contribution'] or metric == 'scanline'
                        and value == best['contribution'] and visible[line] > best['visible_on_scanline']):
                    best = {'position': list(p), 'phase_x': px, 'phase_y': py, 'shape': shape,
                            'y_offset': yoffset, 'contribution': value, 'oam_entries': count,
                            'visible_on_scanline': visible[line], 'hardware_on_scanline': rows[line]}
        return best

    def decorate_actors(self, case, objects):
        candidates = {o.id: o for o in objects}
        player, line = tuple(case['player']), case['scanline_y']
        for actor in case['actors']:
            identity, p = actor['id'], tuple(actor['position'])
            if identity in candidates:
                actor.update(self.placement(candidates[identity], {p}, player, case['metric'], line, False))
            else:
                shape = self.rom.face('FacingEmote' if identity == 'emote' else 'FacingStepDown0')
                extra = -16 if identity == 'emote' else actor.get('jump_offset', 0)
                origin = (64+16*(p[0]-player[0]),64+16*(p[1]-player[1])+extra)
                n, rows = emitted_profile((shape,), (origin,), -4)
                _, visible = emitted_profile((shape,), (origin,), -4, True)
                actor.update(shape=shape,y_offset=-4+extra,phase_y=0,phase_x=0,oam_entries=n,
                             hardware_on_scanline=rows[line],visible_on_scanline=visible[line])
        if case['metric'] == 'scanline':
            selected = [*case['actors'], *(p for p in case['placements'] if p['selected'])]
            case['offscreen_scanline_entries'] = sum(p['hardware_on_scanline']-p['visible_on_scanline'] for p in selected)

    def decorate(self, case, objects, cells):
        if case.get('effects_mode') == 'movement':
            self.glow_options(('normal',0),{tuple(case['player'])},cells,cells,False)
            self.effects.decorate(case)
            self.decorate_actors(case, objects)
            player=case['player']
            case['screen']={'x':player[0]-4,'y':player[1]-4,'width':10,'height':9}
            case['load_window']={'x':player[0]-5,'y':player[1]-5,'width':12,'height':11}
            return
        player, fp = tuple(case['player']), tuple(case['follower']) if case['follower'] else None
        metric = case['metric']
        candidates = {o.id: o for o in objects}
        optional, keys = [], []
        for ref in case['contributors']:
            obj = candidates[ref['id']]
            positions = {p for p in obj.positions if self.visible(p, player)
                         and (not self.obstacle(obj) or player not in self.occupied(obj,p)
                              and (not fp or fp not in self.occupied(obj,p)))}
            options = self.glow_options(self.palette_cache[obj.id], positions, obj.positions, cells, scripted=obj.scripted)
            placement = self.placement(obj, positions, player, metric, case['scanline_y'])
            optional.append({**ref, **placement, 'domain': sorted(positions), 'scripted_paths': obj.scripted, 'selected': False})
            keys.append(options)
        budget = case['object_capacity'] - (2 if case['emote'] else 0)
        base = {tuple(a['palette']) for a in case['actors']} | {tuple(p) for p in case['reserved_palettes']}
        if metric == 'palettes':
            chosen = palette_assignment(keys, base, budget)
            for i, identity in chosen.items():
                p, previous = keys[i][identity]
                optional[i].update(self.placement(candidates[optional[i]['id']], {p}, player, 'oam', 0))
                optional[i].update(position=p, previous=previous, palette=identity, contribution=1, selected=True)
        else:
            for i in sorted(range(len(optional)), key=lambda i: optional[i]['contribution'], reverse=True)[:budget]:
                optional[i]['selected'] = True
        case['placements'] = optional
        self.decorate_actors(case, objects)
        case['screen'] = {'x': player[0]-4, 'y': player[1]-4, 'width': 10, 'height': 9}
        case['load_window'] = {'x': player[0]-5, 'y': player[1]-5,
                               'width': self.rom.c['MAPOBJECT_SCREEN_WIDTH'], 'height': self.rom.c['MAPOBJECT_SCREEN_HEIGHT']}
        case['witness_note'] = 'Independent maximizing placements; overlapping actors and unresolved script/event states require replay verification.'

    def scan(self, name, followers=(False, True), weather_mode="auto", weather_oam=1,
             emotes=("none", "trainer"), times=(1,), player_palette=1, at=None):
        m = self.rom.maps[name]
        accessible = self.reachable[name]
        if at is not None and tuple(at) not in accessible:
            raise ValueError(f"{name} {at} is not reachable under this traversal profile; use --surf or explicit --state seeds where appropriate")
        positions = [tuple(at)] if at is not None else sorted(accessible, key=lambda p: (p[1], p[0]))
        # Only current-map definitions exist normally. Neighbor objects are a separate
        # retained-after-connection scenario, not fresh spawns across every border.
        contexts = [None] + m.connections
        best = {}
        hotspots = {}
        for connection in contexts:
            objects, cells = self.neighborhood(name, connection)
            context = "local" if connection is None else "retained:" + connection[0]
            variants, signatures = [], set()
            names = [name] + ([connection[0]] if connection else [])
            for visibility in self.visibility.contexts(names):
                hidden = set(visibility['hidden_objects'])
                active_objects = [o for o in objects if o.id not in hidden
                                  and not any(alias in hidden for alias in o.aliases)]
                for time in times:
                    signature = tuple(o.id for o in active_objects if self.active(o, time))
                    if signature not in signatures:
                        signatures.add(signature)
                        variants.append((time, active_objects, visibility))
            for player in positions:
                if connection:
                    _, dx, dy, direction, low, high = connection
                    along = player[0] if direction in ("north", "south") else player[1]
                    distance = {"north": player[1], "south": m.height - 1 - player[1],
                                "west": player[0], "east": m.width - 1 - player[0]}[direction]
                    if distance > 5 or not low - 5 <= along < high + 5:
                        continue
                weather_values = [0]
                if weather_mode == "on" or weather_mode == "auto" and m.weather:
                    weather_values.append(weather_oam)
                for follow in followers:
                    for weather in weather_values:
                        for time, active_objects, visibility in variants:
                            for case in self.evaluate(m, active_objects, cells, player, follow, weather, emotes, time, player_palette):
                                case["context"] = context
                                case["visibility"] = visibility
                                scenario = f"follower={'on' if follow else 'off'},weather={weather},emote={'on' if case['emote'] else 'off'}"
                                if case['effects_mode']=='movement':
                                    scenario += ',effects=movement'
                                for metric in LIMITS:
                                    key = (scenario, metric)
                                    if key not in best or case[metric] > best[key][metric]:
                                        best[key] = case
                                severe = [k for k, v in LIMITS.items() if case[k] > v]
                                if severe:
                                    coord = (tuple(player), scenario)
                                    score = max(case[k] / LIMITS[k] for k in severe)
                                    if coord not in hotspots:
                                        hotspots[coord] = {"x": player[0], "y": player[1], "score": score, "scenario": scenario,
                                                           "metrics": {k: case[k] for k in LIMITS},
                                                           "witnesses": {k: case for k in severe}}
                                    else:
                                        spot = hotspots[coord]
                                        spot["score"] = max(spot["score"], score)
                                        spot["metrics"] = {k: max(spot["metrics"][k], case[k]) for k in LIMITS}
                                        for metric in severe:
                                            if metric not in spot["witnesses"] or case[metric] > spot["witnesses"][metric][metric]:
                                                spot["witnesses"][metric] = case
        case_rows, lookup = [], {}
        def register(scenario, metric, case):
            key = (scenario, metric, tuple(case["player"]), case["context"], case["time"],
                   tuple(case["follower"] or ()), case["emote"], tuple(case["emote_cell"] or ()),
                   tuple(case["visibility"]["hidden_objects"]))
            if key not in lookup:
                item = {"scenario": scenario, "metric": metric, "limit": LIMITS[metric],
                        "severity": "exceeds" if case[metric] > LIMITS[metric] else "at_limit" if case[metric] == LIMITS[metric] else "below_limit",
                        **case, "id": len(case_rows)}
                conn = next((c for c in contexts if c and 'retained:' + c[0] == case['context']), None)
                objects, cells = self.neighborhood(name, conn)
                self.decorate(item, objects, cells)
                lookup[key] = len(case_rows)
                case_rows.append(item)
            return lookup[key]
        peaks = [register(s, metric, case) for (s, metric), case in sorted(best.items())]
        for spot in hotspots.values():
            spot['case_ids'] = [register(spot['scenario'], metric, case)
                                for metric, case in spot.pop('witnesses').items()]
        return {"map": name, "map_id": m.key, "width": m.width, "height": m.height,
                "reachable_cells": len(accessible), "evaluated_cells": len(positions),
                "weather_applicable": m.weather, "connections": m.connections,
                "scene_count": m.scenes, "callback_count": m.callbacks,
                "coverage": "bounded callback/swap visibility; unresolved scripts and simultaneous movement require replay",
                "warnings": (["No reachable entry seeds: map skipped, not certified safe"] if not accessible else []),
                "script_warnings": self.script_cache[name][1],
                "visibility_warnings": self.visibility.profiles(name)[1],
                "visibility_profiles": self.visibility.profiles(name)[0],
                "follower_path_candidates": self.scripts.follower_candidates(m, accessible, self.rom.permissions, self.script_cache[name][0]),
                "cases": [case_rows[i] for i in peaks], "location_cases": case_rows,
                "glow_cells": [[x, y, self.rom.glows[t]] for (x, y), t in m.collisions.items() if t in self.rom.glows],
                "hotspots": list(hotspots.values()),
                "terrain": [[m.collisions[x, y] for x in range(m.width)] for y in range(m.height)],
                "reachable": sorted(accessible),
                "objects": [{"id": o.id, "x": o.x, "y": o.y, "source": o.source} for o in m.objects]}
