#!/usr/bin/env bash
# Format, clippy and tests for the bridge crate.
#
#     tool/dev/rust_check.sh
#
# Host only, for the crate at rust/. Cross compilation happens inside a build,
# with the same pinned toolchain: cargokit does it for Android, and
# rust_builder/hook/build.dart for iOS.
source "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
cd "$(repo_root)"

# Stay at the repo root. `repo_root` cds by a path relative to the current
# directory, and `pinned` calls it again — so this script cannot cd into
# rust/ first. `--manifest-path` is that directory.
pinned cargo fmt --check --manifest-path rust/Cargo.toml
pinned cargo clippy --manifest-path rust/Cargo.toml --all-targets -- -D warnings
pinned cargo test --manifest-path rust/Cargo.toml
