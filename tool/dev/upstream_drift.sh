#!/usr/bin/env bash
# What changed in QuakeNeko since a ported file was last compared with it.
#
#     tool/dev/upstream_drift.sh                 # against origin/main
#     tool/dev/upstream_drift.sh <rev>           # against another revision
#     tool/dev/upstream_drift.sh --diff [<rev>]  # with the whole diffs
#
# The Rust hub is a port of the desktop shell, and a port goes stale without a
# word: the desktop fixes a race, and the phone keeps it. A ported file names
# its source on its first lines:
#
#     // Upstream: <path in QuakeNeko> @ <full sha> [note]
#
# After porting a change, or deciding against it, set the sha there to the
# revision this was run with.
#
# Reads a local clone of QuakeNeko and never writes to it, not even a fetch:
# `origin/main` is as new as that clone's last one. The clone is
# `$QNP_QUAKENEKO`, or `QuakeNeko` beside this repository.
source "$(dirname "${BASH_SOURCE[0]}")/_lib.sh"
cd "$(repo_root)"

die() {
  printf '%s\n' "$*" >&2
  exit 2
}

show_diff=0
if [[ ${1:-} == --diff ]]; then
  show_diff=1
  shift
fi
target="${1:-origin/main}"

# A worktree is not beside the clone; the checkout it belongs to is.
common="$(cd "$(git rev-parse --git-common-dir)" && pwd)"
clone="${QNP_QUAKENEKO:-$(dirname "$(dirname "$common")")/QuakeNeko}"
[[ -e $clone/.git ]] ||
  die "no QuakeNeko clone at $clone — set QNP_QUAKENEKO to one"
up() { git -C "$clone" --no-optional-locks "$@"; }

new="$(up rev-parse --verify --quiet "$target^{commit}")" ||
  die "$clone has no revision $target"
printf 'against %s\n' "$(up log -1 --format='%h  %cs  %s' "$new")"

headers="$(grep -rnE '^// Upstream: ' rust/src lib --include='*.rs' --include='*.dart' || true)"
[[ -n $headers ]] || die 'no file here names its upstream'

drifted=0
same=0
ported=''
oldest=''
while IFS= read -r line; do
  here="${line%%:*}"
  rest="${line#*// Upstream: }"
  path="${rest%% @ *}"
  rest="${rest#* @ }"
  old="${rest%% *}"
  ported+="$path"$'\n'
  up cat-file -e "$old^{commit}" 2>/dev/null ||
    die "$here: $clone has no revision $old"
  if [[ -z $oldest ]] || up merge-base --is-ancestor "$old" "$oldest"; then
    oldest="$old"
  fi
  # Quiet means equal. Anything else has to be read by a person.
  if up diff --quiet "$old" "$new" -- "$path"; then
    same=$((same + 1))
    continue
  fi
  drifted=$((drifted + 1))
  printf '\n\033[1m%s\033[0m\n  %s, ported at %s\n' "$here" "$path" "${old:0:7}"
  up log --format='    %h  %cs  %s' "$old..$new" -- "$path"
  if ((show_diff)); then
    up --no-pager diff "$old" "$new" -- "$path"
  else
    up --no-pager diff --stat=100 "$old" "$new" -- "$path" | sed -n '1s/^/  /p'
  fi
done <<<"$headers"

# A new file has no header here to be found by.
others=''
while IFS= read -r path; do
  [[ -n $path ]] || continue
  grep -qxF -- "$path" <<<"$ported" || others+="    $path"$'\n'
done < <(up diff --name-only "$oldest" "$new" -- apps/desktop/src-tauri/src)
if [[ -n $others ]]; then
  printf '\nchanged in the desktop shell, and ported nowhere:\n%s' "$others"
fi

printf '\n%d ported file(s) changed upstream, %d did not\n' "$drifted" "$same"
