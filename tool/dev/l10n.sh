#!/usr/bin/env bash
# Regenerates lib/l10n/gen/ from the ARB files.
#
#     tool/dev/l10n.sh
#
# `generate: true` in pubspec means a build does this anyway. The ARB files are
# themselves generated: to change a string, edit tool/gen/l10n/pocket/ and run
# tool/gen/l10n_from_desktop.sh --merge, which ends with this script.
source "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
cd "$(repo_root)"

pinned flutter gen-l10n
