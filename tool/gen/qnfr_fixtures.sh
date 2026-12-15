#!/usr/bin/env bash
# Writes the QNFR golden fixtures under test/fixtures/qnfr/.
#
#     tool/gen/qnfr_fixtures.sh
#
# The writer is an ignored test in rust/tests/qnfr_fixtures.rs. A normal
# `cargo test` only checks that those files still decode, so this script is
# the way to regenerate them.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../dev/_lib.sh"
cd "$(repo_root)"

pinned cargo test --manifest-path rust/Cargo.toml --test qnfr_fixtures -- --ignored
