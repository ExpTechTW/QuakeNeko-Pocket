#!/usr/bin/env bash
# Writes the licences of what is compiled into the Rust library to
# assets/licenses/rust.json.zlib, which the licence page of the app reads.
#
#     tool/gen/rust_licenses.sh
#
# Run it after any change of rust/Cargo.lock, a bump of the QuakeNeko rev
# included: the engine's data and fonts are listed too. Commit the asset with
# the lockfile. tool/check/rust_licenses.sh fails until then.
#
# Cargo answers which crates those are, once per target, because a crate may be
# there for one system only. Cargo downloads the sources it does not have.
# tool/gen/licenses/generate.py does the rest.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../dev/_lib.sh"
cd "$(repo_root)"

# What a release is built for. The iOS simulator has the crates of the device.
targets=(
  aarch64-apple-ios
  aarch64-linux-android
  armv7-linux-androideabi
  x86_64-linux-android
)

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

for target in "${targets[@]}"; do
  step "crates for $target"
  pinned cargo metadata --locked --format-version 1 \
    --manifest-path rust/Cargo.toml --filter-platform "$target" >"$tmp/$target.json"
done

step 'licences'
python3 tool/gen/licenses/generate.py "$tmp"/*.json
