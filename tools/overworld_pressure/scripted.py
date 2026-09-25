"""Bounded literal NPC movement extraction, not a script control-flow interpreter.

Spawn/explicit moveobject coordinates seed paths. Unresolved commands and dynamic
actors are surfaced as coverage warnings rather than treated as stationary NPCs.
"""
import re
from pathlib import Path
from .rom import ROOT

DIRECTIONS = {'down': (0, 1), 'up': (0, -1), 'left': (-1, 0), 'right': (1, 0)}


def integer(value):
    value = value.strip()
    return int(value[1:], 16) if value.startswith('$') else int(value)


class ScriptPaths:
    def __init__(self, root=ROOT):
        self.root = Path(root)
        self.labels, self.sources = {}, {}
        for path in sorted((self.root / 'maps').glob('*.asm')):
            lines, scope = [], ''
            for number, raw in enumerate(path.read_text().splitlines(), 1):
                line = raw.split(';')[0].strip()
                match = re.match(r'^([.\w]+)::?$|^(\.\w+)$', line)
                if match:
                    label = match[1] or match[2]
                    if not label.startswith('.'):
                        scope = label
                    name = scope + label if label.startswith('.') else label
                    self.labels[name] = (lines, len(lines) + 1)
                lines.append((line, scope, number))
            self.sources[path.stem] = lines

    def movement(self, name):
        if name not in self.labels:
            return None, 'Movement label not resolved: ' + name
        lines, offset = self.labels[name]
        steps = []
        for line, _, _ in lines[offset:]:
            if not line or line.endswith(':'):
                continue
            command, _, argument = line.partition(' ')
            if command == 'step_end':
                return steps, None
            match = re.fullmatch(r'(slow_step|step|big_step|fast_step|run_step|slide_step|fast_slide_step|jump_step|slow_jump_step)_(down|up|left|right)', command)
            if match:
                try:
                    count = integer(argument) if argument else 1
                except ValueError:
                    return None, 'Unresolved movement repeat: ' + line
                if not 0 <= count <= 128:
                    return None, 'Movement repeat out of range: ' + line
                dx, dy = DIRECTIONS[match[2]]
                distance = 2 if 'jump' in match[1] else 1
                steps.extend([(dx * distance, dy * distance)] * count)
            elif command=='jump_in_place':
                steps.append((0,0))
            elif (command.startswith(('turn_', 'step_sleep', 'step_shake', 'step_bump', 'step_wait', 'step_object', 'step_dig', 'step_bubble', 'step_teleport'))
                  or command in ('show_object', 'hide_object', 'step_loop', 'step_resume', 'remove_sliding')):
                if command == 'step_loop':
                    return None, 'Looping movement requires replay: ' + name
            else:
                return None, 'Unresolved movement command: ' + line
            if len(steps) > 256:
                return None, 'Movement exceeds static path budget: ' + name
        return None, 'Unterminated movement: ' + name

    def paths(self, m):
        lines = self.sources.get(m.name, [])
        ids, index, defining = {}, 2, False
        for line, _, _ in lines:
            if line.startswith('object_const_def'):
                defining = True
                continue
            if defining:
                match = re.match(r'const\s+(\w+)', line)
                if match:
                    ids[match[1]] = index
                    index += 1
                elif line:
                    defining = False
        starts = {o.index: {(o.x, o.y)} for o in m.objects}
        for line, _, _ in lines:
            match = re.match(r'moveobject\s+(\w+),\s*([^,]+),\s*([^,]+)$', line)
            if match and match[1] in ids:
                try:
                    starts[ids[match[1]]].add((integer(match[2]), integer(match[3])))
                except ValueError:
                    pass
        result, warnings = {}, []
        for line, scope, number in lines:
            match = re.match(r'(applymovement|applyonemovement)\s+(\w+),\s*(\S+)(.*)$', line)
            if not match or match[2] in ('PLAYER', 'FOLLOWER'):
                continue
            source = f'maps/{m.name}.asm:{number}'
            if match[2] not in ids:
                warnings.append(source + ': dynamic/unresolved movement actor ' + match[2])
                continue
            if match[1] == 'applymovement':
                label = scope + match[3] if match[3].startswith('.') else match[3]
                steps, error = self.movement(label)
            else:
                direction = re.fullmatch(r'(?:slow_step|step|big_step|fast_step|run_step|jump_step)_(down|up|left|right)', match[3])
                steps = [tuple(v * (2 if match[3].startswith('jump') else 1) for v in DIRECTIONS[direction[1]])] if direction else []
                error = None if direction or match[3].startswith(('turn_', 'step_sleep')) else 'Unresolved one-step command: ' + match[3]
                label = match[3]
            if error:
                warnings.append(source + ': ' + error)
                continue
            for start in starts[ids[match[2]]]:
                path = [start]
                jumps = []
                for dx, dy in steps:
                    p = path[-1][0] + dx, path[-1][1] + dy
                    if p not in m.collisions:
                        warnings.append(source + ': path leaves base map from assumed start ' + str(start))
                        break
                    if abs(dx)+abs(dy)!=1:
                        jumps.extend((path[-1],p))
                    path.append(p)
                if len(path) > 1:
                    result.setdefault(ids[match[2]], []).append({'source': source, 'label': label, 'path': path, 'jumps': jumps})
        return result, sorted(set(warnings))


    def follower_candidates(self, m, reachable, permissions, paths):
        """Literal path landings that may meet a legally adjacent follower.

These are replay targets, not collision/deadlock proofs: trigger conditions and
whether a script parks/hides the follower still require execution.
"""
        candidates = []
        for index, scripts in paths.items():
            for script in scripts:
                crossings = []
                for x, y in sorted(set(script['path'][1:])):
                    if (x, y) not in reachable or permissions[m.collisions.get((x, y), 7)] & 15:
                        continue
                    from .model import neighbors
                    players = sorted(p for p in reachable if abs(p[0]-x)+abs(p[1]-y)==1
                                     and (x,y) in set(neighbors(m.collisions,permissions,p)))
                    if players:
                        crossings.append({'follower': [x,y], 'player_candidates': players})
                if crossings:
                    candidates.append({'object': f'{m.name}#{index}', 'source': script['source'],
                                       'label': script['label'], 'path': script['path'], 'crossings': crossings,
                                       'confidence': 'requires_script_replay'})
        return candidates
