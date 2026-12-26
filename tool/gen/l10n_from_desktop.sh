#!/usr/bin/env bash
# Imports the desktop's strings and writes the ARB files.
#
#     tool/gen/l10n_from_desktop.sh                      # the pinned QuakeNeko
#     tool/gen/l10n_from_desktop.sh <tree> [--rev <sha>] # another source tree
#     tool/gen/l10n_from_desktop.sh --merge              # after editing Pocket's strings
#
# Run it after bumping the QuakeNeko rev in rust/Cargo.toml. With no argument it
# reads the checkout Cargo made for that rev, so the strings are the ones of the
# engine the app is built with.
#
# The import copies the five locale files to tool/gen/l10n/desktop/ and records
# the commit. `--merge` skips it and needs no QuakeNeko source: it only puts
# tool/gen/l10n/pocket/ and the copy together again. Either way the last step
# is gen-l10n, so the getters exist when this returns.
#
# It stops, and writes no ARB, when two keys give the same getter, a language
# lacks a key or a placeholder, or a desktop text names a key or the mouse and
# Pocket has no wording for it. tool/gen/l10n/generate.py has the rules.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../dev/_lib.sh"
cd "$(repo_root)"

generate() { python3 tool/gen/l10n/generate.py "$@" >&2; }

tree='' rev='' merge=''
while (($#)); do
  case "$1" in
    --merge) merge=1 ;;
    --rev) rev="${2:?--rev needs a commit}" && shift ;;
    -*) printf 'unknown option %s\n' "$1" >&2 && exit 2 ;;
    *) tree="$1" ;;
  esac
  shift
done

if [[ -n $merge ]]; then
  step 'merge the strings'
  generate
else
  if [[ -z $tree ]]; then
    rev="$(sed -n 's/^qn-engine = .*rev = "\([0-9a-f]*\)".*/\1/p' rust/Cargo.toml)"
    # Cargo says where the checkout is: its directory name is a hash of the URL,
    # and CARGO_HOME is not always ~/.cargo.
    tree="$(pinned cargo metadata --locked --format-version 1 --manifest-path rust/Cargo.toml |
      python3 -c '
import json, pathlib, sys
packages = json.load(sys.stdin)["packages"]
manifest = next(p["manifest_path"] for p in packages if p["name"] == "qn-engine")
print(pathlib.Path(manifest).parents[2])')"
  elif [[ -z $rev ]]; then
    # The commit is what the gate compares with the pin, so it is never guessed.
    [[ -e $tree/.git ]] || {
      printf '%s is not a git checkout: say which commit it is with --rev\n' "$tree" >&2
      exit 2
    }
    rev="$(git -C "$tree" rev-parse HEAD)"
    git -C "$tree" diff --quiet HEAD -- apps crates || {
      printf '%s has uncommitted changes, so it is not %s\n' "$tree" "$rev" >&2
      exit 2
    }
  fi
  step "import the desktop strings of ${rev:0:7}"
  generate --import "$tree" --rev "$rev"
fi

step 'gen-l10n'
tool/dev/l10n.sh
