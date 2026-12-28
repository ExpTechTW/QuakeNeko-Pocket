#!/usr/bin/env bash
# Convenience entry point; the workflow lives under tool/.
set -euo pipefail
exec "$(dirname "$0")/tool/dev/version.sh" "$@"
