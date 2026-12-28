#!/usr/bin/env python3
"""Audit map sprite and palette pressure; see docs/overworld-pressure.md."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

from overworld_pressure.rom import DEBUG_ROM, ROOT, Rom, constants
from overworld_pressure.model import Analyzer, TIMES, LIMITS
from overworld_pressure.report import write_report
from overworld_pressure.trace import summarize


def parser():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--rom", type=Path, default=DEBUG_ROM)
    p.add_argument("--sym", type=Path, help="matching RGBDS symbols (default: ROM basename.sym)")
    p.add_argument("--rgbasm", default=os.environ.get("RGBASM", "rgbasm"))
    p.add_argument("--define", action="append", default=[], help="RGBDS build define for constant extraction")
    subs = p.add_subparsers(dest="command", required=True)
    scan = subs.add_parser("scan", help="static reachable-position audit")
    scan.add_argument("--map", action="append", help="map label; repeatable, or use --all")
    scan.add_argument("--all", action="store_true")
    scan.add_argument("--at", nargs=2, type=int, metavar=("X", "Y"))
    scan.add_argument("--follower", choices=("both", "on", "off"), default="both")
    scan.add_argument("--weather", choices=("auto", "off", "on"), default="auto")
    scan.add_argument("--weather-oam", type=int, default=1, help="minimum desired weather entries (default 1)")
    scan.add_argument("--emotes", default="none,trainer", help="comma-separated none,trainer,any (any is a generic shock-palette emote)")
    scan.add_argument("--effects", choices=("auto", "none"), default="auto", help="include eligible movement effects (default auto)")
    scan.add_argument("--time", choices=(*TIMES, "all"), default="all")
    scan.add_argument("--player-palette", default="BLUE", help="PAL_OW_ suffix, default BLUE; rerun for other player palettes")
    scan.add_argument("--surf", action="store_true", help="allow water traversal (assumes unlocked field moves)")
    scan.add_argument("--state", type=Path, help="JSON hidden_events, hidden_objects, extra entry seeds")
    capture = subs.add_parser("capture", help="read-only vibeEmu replay with actual-frame snapshots")
    capture.add_argument("--save", type=Path, required=True)
    capture.add_argument("--input", default="up:16,wait:120", help="button:frames sequence; + combines buttons")
    capture.add_argument("--vibe-emu", type=Path, default=ROOT.parent / "vibeEmu")
    capture.add_argument("--trace", type=Path, required=True)
    trace = subs.add_parser("trace", help="analyze an existing JSONL capture")
    trace.add_argument("trace", type=Path)
    for command in (scan, capture, trace):
        command.add_argument("--json", type=Path)
        command.add_argument("--html", type=Path)
        command.add_argument("--fail-on-exceed", action="store_true", help="exit 1 if limits exceeded or palette mismatches observed")
    return p


def capture(args, rom):
    core = args.vibe_emu.resolve() / "crates/vibe-emu-core/Cargo.toml"
    if not core.exists():
        raise ValueError(f"vibeEmu core not found: {core}")
    # Validate inputs before invoking the runner, including bounded total work.
    frames = 0
    for step in args.input.split(","):
        keys, count = step.split(":")
        count = int(count)
        if count < 0 or any(k not in ("wait", "up", "down", "left", "right", "a", "b", "start", "select") for k in keys.split("+")):
            raise ValueError("Invalid input sequence")
        frames += count
    if frames > 100000:
        raise ValueError("Capture is limited to 100000 requested frames")
    with tempfile.TemporaryDirectory(prefix="overworld-capture-") as directory:
        directory = Path(directory)
        lib = directory / "release/libvibe_emu_core.rlib"
        binary = directory / "capture"
        subprocess.run(["cargo", "build", "--locked", "--release", "--lib", "--target-dir", str(directory),
                        "--manifest-path", str(core)], check=True)
        subprocess.run(["rustc", "--edition=2024", "-O", str(ROOT / "tools/overworld_pressure/capture.rs"),
                        "-L", f"dependency={lib.parent / 'deps'}",
                        "--extern", f"vibe_emu_core={lib}", "-o", str(binary)], check=True)
        args.trace.parent.mkdir(parents=True, exist_ok=True)
        with args.trace.open("w") as out:
            out.write(json.dumps({"kind": "metadata", "schema": 1, "rom_sha256": rom.sha256, "symbols_sha256": rom.symbols_sha256,
                                  "input": args.input, "sample": "DoOverworldWeather.done"}) + "\n")
            out.flush()
            subprocess.run([str(binary), str(args.rom.resolve()), str(args.sym.resolve()), str(args.save.resolve()), args.input], stdout=out, check=True)
    return args.trace


def main(argv=None):
    args = parser().parse_args(argv)
    args.sym = args.sym or args.rom.with_suffix(".sym")
    try:
        rom = Rom(args.rom, args.sym, constants(args.rgbasm, args.define))
        report = {"schema": 2, "rom": str(args.rom), "rom_sha256": rom.sha256, "symbols_sha256": rom.symbols_sha256,
                  "limits": LIMITS, "atlas_reference": "https://github.com/vulcandth/polished-atlas",
                  "scope": "Reachable-position candidate scan plus observed-frame diagnostics; full scene/script interpretation deferred."}
        exceeded = False
        if args.command == "scan":
            if bool(args.map) == bool(args.all):
                raise ValueError("Choose --map NAME (repeatable) or --all")
            if args.weather_oam < 1 or args.weather_oam > 40:
                raise ValueError("--weather-oam must be between 1 and 40")
            emotes = args.emotes.split(",")
            if not set(emotes) <= {"none", "trainer", "any"}:
                raise ValueError("--emotes accepts none,trainer,any")
            palette = rom.c.get("PAL_OW_" + args.player_palette.upper())
            if palette is None:
                raise ValueError("Unknown player palette")
            names = list(rom.maps) if args.all else args.map
            if any(n not in rom.maps for n in names):
                raise ValueError("Unknown map: " + ", ".join(n for n in names if n not in rom.maps))
            state = json.loads(args.state.read_text()) if args.state else {}
            analyzer = Analyzer(rom, args.surf, state)
            analyzer.effects_enabled = args.effects == "auto"
            report["profile"] = {"surf": args.surf, "player_palette": args.player_palette, "state": state,
                                 "follower": args.follower, "emotes": emotes, "effects": args.effects, "at": args.at,
                                 "times": args.time, "weather": args.weather, "weather_oam": args.weather_oam,
                                 "assumptions": ["Bounded callbacks and audited hide/show swaps constrain visibility; unresolved flags remain potentially visible",
                                                 "Movement/palette/scanline maxima are independent upper bounds",
                                                 "One-boulder push search relaxes other movable objects",
                                                 "Neighbor objects model retention near a crossed border; duplicates merge by anchor+sprite",
                                                 "Literal paths and follower crossing candidates are explored; arbitrary script execution still requires replay"]}
            report["maps"] = []
            for n in names:
                result = analyzer.scan(n, followers=(False, True) if args.follower == "both" else (args.follower == "on",),
                                       weather_mode=args.weather, weather_oam=args.weather_oam, emotes=emotes,
                                       times=tuple(TIMES.values()) if args.time == "all" else (TIMES[args.time],),
                                       player_palette=palette, at=args.at)
                report["maps"].append(result)
                bad = [c for c in result["cases"] if c["severity"] == "exceeds"]
                exceeded |= bool(bad)
                print(f"{n}: {result['reachable_cells']} reachable cells; {len(bad)} peak scenarios exceed limits", flush=True)
                for warning in result["warnings"]:
                    print("  warning: " + warning, flush=True)
                if not args.all:
                    for c in bad:
                        print(f"  {c['metric']} {c[c['metric']]}/{c['limit']} at {c['player']} ({c['scenario']}; {c['context']})")
        else:
            path = capture(args, rom) if args.command == "capture" else args.trace
            frames = [json.loads(line) for line in path.read_text().splitlines() if line.strip()]
            meta = next((f for f in frames if f.get("kind") == "metadata"), None)
            if not meta or meta.get("rom_sha256") != rom.sha256 or meta.get("symbols_sha256") != rom.symbols_sha256:
                raise ValueError("Trace ROM/symbol hashes do not match the supplied build")
            report["capture"] = meta
            report["trace"] = summarize(rom, frames)
            counts = report["trace"]["counts"]
            if not counts["snapshots"]:
                raise ValueError("No stable overworld snapshots; check the save/Continue replay")
            print(json.dumps(counts, indent=2))
            for c in report["trace"]["maxima"]:
                print(f"{c['map']} {c['player']} frame {c['frame']} follower={c['follower']}: {c['metric']} {c[c['metric']]}/{c['limit']}")
            exceeded = bool(counts["palette_mismatch_frames"] or counts["actual_scanline_overflow_frames"] or
                            any(c[c["metric"]] > c["limit"] for c in report["trace"]["maxima"]))
        write_report(report, args.json, args.html, rom=rom)
        return int(args.fail_on_exceed and exceeded)
    except (ValueError, KeyError, OSError, subprocess.CalledProcessError) as error:
        print(f"error: {error}", file=sys.stderr)
        if isinstance(error, subprocess.CalledProcessError) and error.stderr:
            print(error.stderr, file=sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
