#!/usr/bin/env bash
# Run against a built ROM and its matching RGBDS symbols, using ../vibeEmu.
set -euo pipefail
cd "$(dirname "$0")/../.."
export FOLLOWER_TEST_ROM="${1:-polishedcrystal-debug-3.3.0.gbc}"
export FOLLOWER_TEST_SYM="${2:-${FOLLOWER_TEST_ROM%.gbc}.sym}"
export FOLLOWER_TEST_SAVE="${3:-}"
vibe_emu_root="${VIBE_EMU_ROOT:-../vibeEmu}"
follower_test_dir="$(mktemp -d)"
trap 'rm -rf "$follower_test_dir"' EXIT
cargo build --locked --release --lib --target-dir "$follower_test_dir" \
    --manifest-path "$vibe_emu_root/crates/vibe-emu-core/Cargo.toml"
rustc --edition=2024 --test -O tests/followers/regression.rs \
    -L "dependency=$follower_test_dir/release/deps" \
    --extern "vibe_emu_core=$follower_test_dir/release/libvibe_emu_core.rlib" \
    -o "$follower_test_dir/regression"
"$follower_test_dir/regression" --nocapture
