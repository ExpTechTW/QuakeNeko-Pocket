#!/usr/bin/env bash
# Fail if rust/Cargo.lock changed and the licences of its crates were not
# collected again.
#
# Every crate in the library comes with a licence the app has to show. A new or
# newer crate builds and runs without it, so nothing else would tell. The asset
# holds the hash of the lockfile it was made from; this compares the two, and
# looks for a path of the machine it was made on. It needs python3 and nothing
# else. tool/gen/rust_licenses.sh writes the asset.
set -euo pipefail
cd "$(dirname "$0")/../.."

python3 tool/gen/licenses/generate.py --check

echo "rust licences OK — collected from the current Cargo.lock."
