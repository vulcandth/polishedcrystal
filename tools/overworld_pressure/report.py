"""Portable JSON and a self-contained interactive HTML report."""
import json
import gzip
import base64
from pathlib import Path
from .artwork import Artwork

HERE = Path(__file__).parent


def write_report(report, json_path=None, html_path=None, rom=None):
    review_notes = json.loads((HERE / 'review_notes.json').read_text())
    for m in report.get('maps', []):
        if m['map'] in review_notes:
            m['manual_review'] = review_notes[m['map']]
    if rom is not None and (json_path or html_path):
        names = {m['map'] for m in report.get('maps', [])}
        names |= {c[0] for m in report.get('maps', []) for c in m['connections']}
        names |= {c['map'] for c in report.get('trace', {}).get('maxima', [])}
        renderer = Artwork(rom)
        report['artwork'] = {n: renderer.render(rom.maps[n]) for n in sorted(names) if n in rom.maps}
        report['glow_types'] = {str(v): rom.name('OBJ_GLOW_', v).removeprefix('OBJ_GLOW_')
                                for v in {0, *rom.glows.values()}}
    if json_path:
        Path(json_path).parent.mkdir(parents=True, exist_ok=True)
        Path(json_path).write_text(json.dumps(report, indent=2) + '\n')
    if html_path:
        Path(html_path).parent.mkdir(parents=True, exist_ok=True)
        data = base64.b64encode(gzip.compress(json.dumps(report, separators=(',', ':')).encode())).decode()
        template = (HERE / 'report.html').read_text().replace('__REPORT_SCRIPT__', (HERE / 'report.js').read_text())
        Path(html_path).write_text(template.replace('__REPORT_DATA__', data))
