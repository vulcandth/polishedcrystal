"""Source-guarded visibility constraints established by manual review.

Changed evidence or additional direct flag writers disable a rule and produce a
coverage warning. Unknown conditions are never silently converted into safety.
"""
import hashlib
import json
from itertools import combinations
from pathlib import Path


class ReviewedRules:
    def __init__(self, visibility, path=None):
        self.v = visibility
        path = Path(path) if path else Path(__file__).with_name('reviewed_rules.json')
        self.rules = json.loads(path.read_text()) if path.exists() else []
        self.validity = {}
        for rule in self.rules:
            changes = []
            for name, digest in rule['sources'].items():
                source = visibility.s.root / name
                if not source.exists() or hashlib.sha256(source.read_bytes()).hexdigest() != digest:
                    changes.append(name)
            for event, sites in rule['writers'].items():
                if sorted(map(tuple, sites)) != sorted(visibility.writers[event]):
                    changes.append(event + ' writers')
            self.validity[rule['id']] = changes

    def apply(self, states, relevant, evidence, warnings):
        for rule in self.rules:
            events = rule['events']
            if len(set(events) & relevant) <= rule['max_visible']:
                continue
            changes = self.validity[rule['id']]
            if changes:
                warnings.append('Reviewed rule disabled: ' + rule['id'] + '; changed evidence: ' + ', '.join(changes))
                continue
            expanded = {}
            # Keep smaller populations too: extra solid actors can obstruct the
            # player/follower, so a maximal population need not bound every
            # accessible location in a smaller one.
            alternatives = [group for size in range(rule['max_visible'] + 1)
                            for group in combinations(events, size)]
            for state in states:
                for visible in alternatives:
                    hidden = set(events) - set(visible)
                    if any(state.events.get(e) is False for e in hidden):
                        continue
                    other = state.copy()
                    other.events.update({e: True for e in hidden})
                    key = tuple(sorted(other.events.items())), tuple(sorted(other.variables.items()))
                    expanded[key] = other
            if expanded:
                states = list(expanded.values())
                evidence.append('Manual review: ' + rule['id'] + ' — ' + rule['reason'])
            else:
                warnings.append('Reviewed rule conflicts with callback states: ' + rule['id'] + '; constraint not applied')
        return states
