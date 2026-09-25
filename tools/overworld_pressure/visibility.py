"""Bounded callback exploration and audited object-swap invariants.

Unknown commands invalidate a callback's constraints, never prove it safe. Event
flags not constrained by explored callbacks/swaps remain potentially visible.
"""
from collections import defaultdict
from dataclasses import dataclass, field
from itertools import product
import re
from .reviewed import ReviewedRules


@dataclass
class State:
    events: dict = field(default_factory=dict)
    variables: dict = field(default_factory=dict)
    value: tuple = tuple(range(256))
    register: str = ''

    def copy(self):
        return State(dict(self.events), dict(self.variables), self.value, self.register)


class Unresolved(Exception):
    pass


class Visibility:
    def __init__(self, rom, scripts):
        self.r, self.s = rom, scripts
        self.object_flags = {}
        self.owners = {id(lines): name for name, lines in scripts.sources.items()}
        for name, lines in scripts.sources.items():
            m = rom.maps.get(name)
            objects = {o.index: o for o in m.objects} if m else {}
            index, defining = 2, False
            for line, _, _ in lines:
                if line.startswith('object_const_def'):
                    defining = True
                elif defining and line.startswith('const '):
                    obj = objects.get(index)
                    if obj:
                        self.object_flags[line.split()[1]] = rom.name('EVENT_', obj.event) if obj.event != 65535 else 'object:' + obj.id
                    index += 1
                elif defining and line:
                    defining = False
        self.writers = defaultdict(set)
        for name, lines in scripts.sources.items():
            for line, _, number in lines:
                write = self.write(line)
                if write:
                    self.writers[write[0]].add((name, number))
        self.swaps = self.find_swaps()
        self.reviewed = ReviewedRules(self)
        self.scene_values = {}
        for lines in scripts.sources.values():
            index = 0
            for line, _, _ in lines:
                if line == 'def_scene_scripts':
                    index = 0
                elif line.startswith(('scene_script ', 'scene_const ')):
                    name = line.split(',')[-1].strip() if line.startswith('scene_script ') else line.split()[1]
                    if name.startswith('SCENE_'):
                        self.scene_values[name] = index
                    index += 1
        self.cache = {}

    def write(self, line):
        command, _, arg = line.partition(' ')
        arg = arg.strip()
        if command in ('setevent', 'clearevent'):
            return arg, command == 'setevent'
        if command in ('appear', 'disappear') and arg in self.object_flags:
            return self.object_flags[arg], command == 'disappear'
        return None

    def number(self, value):
        value = value.strip()
        if value in self.r.c:
            return self.r.c[value]
        if value in self.scene_values:
            return self.scene_values[value]
        days = ('SUNDAY', 'MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY')
        if value in days:
            return days.index(value)
        try:
            return int(value[1:], 16) if value.startswith('$') else int(value)
        except ValueError:
            raise Unresolved('unresolved value ' + value)

    def find_swaps(self):
        """Only infer a swap if initialization and every direct writer preserve it."""
        initial_file = self.s.root / 'data/events/initialize_events.asm'
        if not initial_file.exists():
            return []
        initial = set(re.findall(r'\bdw\s+(EVENT_\w+)', initial_file.read_text()))
        candidates = defaultdict(set)
        for name, lines in self.s.sources.items():
            code = [(line, n) for line, _, n in lines if line
                    and not re.fullmatch(r'pause\s+\d+|special Special_FadeInQuickly', line)]
            for (line, n), (following, n2) in zip(code, code[1:]):
                first, second = self.write(line), self.write(following)
                if first and second and first[1] and not second[1] and first[0] != second[0]:
                    candidates[tuple(sorted((first[0], second[0])))].update(((name, n), (name, n2)))
        result = []
        # Audit explicit event writes outside map scripts as well. Initialization
        # is the starting state; any other writer means we cannot infer this rule.
        outside = set()
        for directory in ('engine', 'data'):
            for path in (self.s.root / directory).rglob('*.asm'):
                if path == initial_file:
                    continue
                outside.update(re.findall(r'^\s*(?:setevent|clearevent)\s+(EVENT_\w+)', path.read_text(), re.M))
        for pair, sources in candidates.items():
            if (all(e.startswith('EVENT_') and 'TEMPORARY' not in e for e in pair)
                    and any(e in initial for e in pair) and not set(pair) & outside
                    and all(self.writers[e] <= sources for e in pair)):
                result.append((pair, sorted(sources)))
        return result

    def run(self, label, seeds, touched):
        if label not in self.s.labels:
            raise Unresolved('unresolved callback ' + label)
        lines, pc = self.s.labels[label]
        queue = [(lines, pc, s, (), 0) for s in seeds]
        completed = []
        while queue:
            if len(queue) + len(completed) > 128:
                raise Unresolved('callback state budget exceeded')
            lines, pc, state, stack, steps = queue.pop()
            while True:
                steps += 1
                if steps > 512 or pc >= len(lines):
                    raise Unresolved('callback loop or missing endcallback')
                line, scope, number = lines[pc]
                pc += 1
                if not line or re.fullmatch(r'[.\w]+::?', line) or re.fullmatch(r'\.\w+', line):
                    continue
                touched.add((self.owners[id(lines)], number))
                command, _, argument = line.partition(' ')
                command = command.removesuffix('fwd')
                args = [a.strip() for a in argument.split(',')]
                write = self.write(line)
                if write:
                    state.events[write[0]] = write[1]
                elif command in ('checkevent', 'checkflag'):
                    key = args[0]
                    if key not in state.events:
                        other = state.copy()
                        other.events[key], other.value, other.register = True, (1,), ''
                        queue.append((lines, pc, other, stack, steps))
                        state.events[key] = False
                    state.value, state.register = (int(state.events[key]),), ''
                elif command in ('checkkeyitem', 'checkitem', 'checktime'):
                    key = command + ':' + argument
                    state.value = state.variables.get(key, (0, 1))
                    state.register = key
                elif command in ('readvar', 'readmem', 'checkscene', 'checkmapscene'):
                    key = argument or 'scene:' + self.owners[id(lines)]
                    state.value = state.variables.get(key, tuple(range(7 if key == 'VAR_WEEKDAY' else 256)))
                    state.register = key
                elif command in ('setval', 'writebyte'):
                    state.value, state.register = (self.number(args[0]),), ''
                elif command in ('iftrue', 'iffalse', 'ifequal', 'ifnotequal', 'ifgreater', 'ifless'):
                    target = args[-1]
                    value = self.number(args[0]) if len(args) > 1 else 0
                    predicate = {'iftrue': lambda v: v != 0, 'iffalse': lambda v: v == 0,
                                 'ifequal': lambda v: v == value, 'ifnotequal': lambda v: v != value,
                                 'ifgreater': lambda v: v > value, 'ifless': lambda v: v < value}[command]
                    yes = tuple(v for v in state.value if predicate(v))
                    no = tuple(v for v in state.value if not predicate(v))
                    if yes:
                        other = state.copy()
                        other.value = yes
                        if other.register:
                            other.variables[other.register] = yes
                        label = scope + target if target.startswith('.') else target
                        if label not in self.s.labels:
                            raise Unresolved('unresolved branch ' + label)
                        ls, pos = self.s.labels[label]
                        queue.append((ls, pos, other, stack, steps))
                    if not no:
                        break
                    state.value = no
                    if state.register:
                        state.variables[state.register] = no
                elif command in ('sjump', 'scall'):
                    label = scope + args[0] if args[0].startswith('.') else args[0]
                    if label not in self.s.labels:
                        raise Unresolved('unresolved branch ' + label)
                    if command == 'scall':
                        stack += ((lines, pc),)
                    lines, pc = self.s.labels[label]
                elif command in ('endcallback', 'end', 'sreturn'):
                    if command == 'sreturn' and stack:
                        lines, pc = stack[-1]
                        stack = stack[:-1]
                    else:
                        completed.append(state)
                        break
                elif command in ('setflag', 'clearflag'):
                    state.events[args[0]] = command == 'setflag'
                elif command in ('changeblock', 'setscene', 'setmapscene', 'warpmod', 'usestonetable', 'usepaletteswap'):
                    # These do not directly change object visibility. Block edits
                    # still require replay for terrain/movement accuracy.
                    if command == 'setscene':
                        state.variables['scene:' + self.owners[id(lines)]] = (self.number(args[0]),)
                else:
                    raise Unresolved(f'{self.owners[id(lines)]}:{number}: unsupported callback command {line}')
        return completed

    def profiles(self, name):
        if name in self.cache:
            return self.cache[name]
        m = self.r.maps[name]
        relevant = {self.r.name('EVENT_', o.event) for o in m.objects if o.event != 65535}
        relevant |= {'object:' + o.id for o in m.objects}
        temporary = {e: False for e in relevant if e.startswith('EVENT_TEMPORARY_UNTIL_MAP_RELOAD_')}
        states, warnings, evidence, touched = [State(temporary)], [], [], set()
        for line, scope, number in self.s.sources.get(name, []):
            if not line.startswith('callback '):
                continue
            label = line.split(',')[-1].strip()
            if label.startswith('.'):
                label = scope + label
            try:
                states = self.run(label, [s.copy() for s in states], touched)
                evidence.append(f'maps/{name}.asm:{number}: {label}')
            except Unresolved as error:
                # A failed callback may alter previous constraints too. Restart
                # conservatively; later callbacks can still establish new ones.
                states = [State()]
                warnings.append(str(error))
        # An object's callback state is not invariant when later local scripts
        # write its flag. Relax only those flags, keeping other correlations.
        mutable = {e for e in relevant if any(n == name and (n, line) not in touched
                                               for n, line in self.writers[e])}
        for state in states:
            for e in mutable:
                state.events.pop(e, None)
        states = [State({e: v for e, v in s.events.items() if e in relevant}, s.variables) for s in states]
        for pair, sources in self.swaps:
            if relevant & set(pair):
                expanded = []
                for state, hidden in product(states, pair):
                    if state.events.get(hidden) is False:
                        continue
                    other = state.copy()
                    other.events[hidden] = True
                    for event in pair:
                        if event != hidden:
                            other.events.setdefault(event, False)
                    expanded.append(other)
                states = expanded
                evidence.append('Audited hide/show swap: ' + ', '.join(pair) + ' (' + ', '.join(f'maps/{n}.asm:{l}' for n, l in sources) + ')')
        states = self.reviewed.apply(states, relevant, evidence, warnings)
        profiles = {}
        for state in states:
            hidden = tuple(sorted(o.id for o in m.objects
                                  if state.events.get(self.r.name('EVENT_', o.event))
                                  or state.events.get('object:' + o.id)))
            condition = dict(state.events)  # retain both ends of swaps across map boundaries
            key = (hidden, tuple(sorted(condition.items())))
            if key not in profiles:
                profiles[key] = {'hidden_objects': hidden, 'events': condition, 'evidence': evidence,
                                 'conditions': []}
            days = state.variables.get('VAR_WEEKDAY')
            if days is not None:
                profiles[key]['conditions'].append('weekday=' + '/'.join(('Sun','Mon','Tue','Wed','Thu','Fri','Sat')[v] for v in days))
        result = list(profiles.values()) or [{'hidden_objects': (), 'events': {}, 'evidence': [], 'conditions': []}]
        self.cache[name] = result, sorted(set(warnings))
        return self.cache[name]

    def contexts(self, names):
        """Combine neighbor profiles only when shared persistent events agree."""
        groups = [self.profiles(n)[0] for n in names]
        for items in product(*groups):
            persistent = {}
            conflict = False
            for item in items:
                for key, value in item['events'].items():
                    if 'TEMPORARY' in key or key.startswith('object:'):
                        continue
                    if key in persistent and persistent[key] != value:
                        conflict = True
                    persistent[key] = value
            if not conflict:
                yield {'hidden_objects': sorted({o for i in items for o in i['hidden_objects']}),
                       'events': persistent, 'conditions': sorted({v for i in items for v in i['conditions']}),
                       'evidence': sorted({v for i in items for v in i['evidence']})}
