#!/usr/bin/env bash
# The one place a version is decided. Everything else reads it from here.
#
# Three values, deliberately unrelated to each other:
#
#   label  what a human sees            26.1        26w14a
#   train  what Apple is told           26.1        26.1
#   code   what both stores sort by     126000298   126000299
#   date   the day the build was cut    26-08-17    26-08-17
#
# This app has never been published. SCHEME=1 is the starting generation.
# Once a store accepts a build, that ordinal is a fact: a later build must
# sort strictly above it, and deleting the build does not release the number.
# One code, not one per store — there is no earlier history to clear. See
# SCHEME below.
#
# They are separated because they answer different questions and obey
# different rules:
#
#   * `label` is the name. Minecraft-style: `<yy>.<n>` for a release, and
#     `<yy>w<week><letter>` for a snapshot. Free text; it goes in the app, in
#     the GitHub release, and in Play's `versionName`.
#
#   * `train` is the release being worked toward, and exists only because
#     Apple rejects anything else. `CFBundleShortVersionString` must be "a
#     period-separated list of at most three non-negative integers"
#     (ERROR ITMS-90060), enforced at *upload* — so TestFlight is no escape,
#     internal testing included. A snapshot therefore uploads under the number
#     of the release it precedes, which is also what Apple means by the field.
#
#   * `code` is the only thing that decides which build is newer. Monotonic,
#     integer, meaningless to read. Both stores order by it and nothing else.
#
# Because they are separate, the label can be reordered, restyled or renamed
# without a store ever noticing, and a snapshot named `26w14a` can precede a
# release named `26.1` without the number going backwards.
#
# Usage:  eval "$(tool/release/version.sh)"   → QNP_LABEL, QNP_TRAIN, QNP_CODE, QNP_DATE
#         tool/release/version.sh --json      → one JSON object
#
# Needs full history: run actions/checkout with `fetch-depth: 0`.
set -euo pipefail

# Local packaging opts in explicitly. CI never reads this override.
if [[ ${1:-} == --local ]]; then
  cd "$(dirname "${BASH_SOURCE[0]}")/../.."
  if [[ -f .local-version.json ]]; then
    python3 - <<'PY'
import json
import re
import sys
from pathlib import Path

data = json.loads(Path('.local-version.json').read_text())
for key, pattern in [('label', r'[0-9]+\.[0-9]+(?:\.[0-9]+)?'),
                     ('train', r'[0-9]+\.[0-9]+(?:\.[0-9]+)?'),
                     ('date', r'[0-9]{2}-[0-9]{2}-[0-9]{2}')]:
    if not isinstance(data.get(key), str) or not re.fullmatch(pattern, data[key]):
        sys.exit('Invalid local version metadata; run ./version.sh again.')
if type(data.get('code')) is not int or not 0 < data['code'] <= 2100000000:
    sys.exit('Invalid local build number; run ./version.sh again.')
for key in ('label', 'train', 'code', 'date'):
    print(f'QNP_{key.upper()}={data[key]}')
PY
    exit
  fi
fi

# The code is a floor plus the commit count. Nothing more: it only has to go
# up, and one per commit is the smallest step that always does.
#
# A timestamp works too and was the first draft, but it makes a nine-digit
# number whose digits mean nothing and which moves by thousands between two
# builds an hour apart. The commit count is legible — 2118 is the 2118th
# commit — and it moves by exactly as much as the work did.
#
# What it costs: a rewritten history can lower it, where a clock cannot. That
# is why the release workflow compares the code against every one it has
# already published, and refuses to build when this one is *below* — a rewrite
# stops the run instead of poisoning a store, and the fix is to raise SCHEME.
#
# It is also why a release tag does not always get the count. Every push to
# main publishes a snapshot, and a snapshot uploads to both stores, so a
# commit has spent its number by the time anyone can tag it; the workflow
# raises a tagged build past the tie rather than failing on it. A release's
# code is therefore the next free number, not necessarily its commit count.
#
# The code is `SCHEME | yy | commits-this-year`, read straight off the digits:
#
#   126000001  =  generation 1, year 2026, the 1st commit of 2026
#
# Each part earns its place. The generation says which numbering era a build
# belongs to; the year is what a support conversation starts with; the count is
# the only value anywhere that maps back to an exact revision
# (`git rev-list HEAD --since=<year start>`), which the label cannot do because
# a label names a *week*.
#
# **This year's count, not the total.** It keeps the digits comparable between
# years and it cannot drift toward the million ceiling as the repo ages.
# Monotonic all the same: it only rises within a year, and a new year adds
# 1,000,000 while the count restarts near zero, so 127,000,001 clears every
# value 2026 could reach.
#
# Ceilings: 999,999 commits in one year, and year 99 lands at 199,999,999 —
# comfortably under Android lint's 2,000,000,000.
#
# **SCHEME is 1 because nothing has shipped.** There is no earlier versionCode
# and no earlier build number underneath it. The smallest code this scheme
# emits in 2026 is 126,000,001. After a store accepts a build, raise SCHEME
# only to open a new numbering era; do not lower it, and do not reuse a code.
readonly SCHEME=1


commit_epoch() { git log -1 --format=%ct "$1"; }

# The RELEASE tag on HEAD, if this build is one.
#
# `v[0-9]*` and not `git describe --tags --exact-match`. Every published
# snapshot is tagged too (`26w33c`), and describe answers with whichever tag it
# likes — so the run after the first snapshot would take the release branch and
# set `train=26w33c`. That is not a number, and Flutter does not reject it: it
# strips the letters and ships `2633.0.0` to Apple, where a marketing version
# can never go down again. The whole `26.x` range would be gone.
#
# The `v` prefix is therefore the only thing that makes a build a release, and
# it is the one part a human types.
exact_tag="$(git tag --points-at HEAD --list 'v[0-9]*' --sort=-v:refname | head -n 1 || true)"

# The newest release tag anywhere in history, for working out what comes next.
last_tag="$(git tag --list 'v[0-9]*' --sort=-v:refname | head -n 1 || true)"

commit_ts="$(commit_epoch HEAD)"

# Two-digit year and ISO week of the commit, so a build is named after when it
# was made rather than when it was published.
#
# **Asia/Taipei, not UTC.** A week here is the week the people who read the
# label are living in, and they are eight hours ahead: computed in UTC, every
# Monday between 00:00 and 08:00 Taipei falls in the *previous* ISO week. A
# build at 07:47 on Monday 2026-08-17 is week 34 in Taipei and week 33 in UTC,
# so two consecutive snapshots would be a week apart by name.
readonly TZONE='Asia/Taipei'
stamp() { # <format>
  TZ="$TZONE" date -r "$commit_ts" "+$1" 2>/dev/null ||
    TZ="$TZONE" date -d "@$commit_ts" "+$1"
}
year="$(stamp %y)"
week="$(stamp %V)"
# %V has a leading zero; the label does not want one.
week=$((10#$week))

# Commits since this year began, on the same clock the year came from. Needs
# the full history — a shallow clone counts only what it fetched.
year_start="$(stamp %Y)-01-01T00:00:00+08:00"
commits="$(git rev-list --count HEAD --since="$year_start")"
code=$((SCHEME * 100000000 + 10#$year * 1000000 + commits))

# The day this build was cut, `yy-MM-dd` in the same zone the label comes
# from — so the date shown beside the label always matches the week the label
# names.
date="$(stamp %y-%m-%d)"

if [ -n "$exact_tag" ]; then
  # A release: the tag is the label. Apple is told a marketing version without
  # the patch — `26.2.1` advertises as `26.2` — and the hero card's big number
  # is the same `major.minor`, because that is the number a user compares
  # against the store page. A two-part label (`26.1`) is its own train.
  label="${exact_tag#v}"
  if [[ "$label" =~ ^([0-9]+)\.([0-9]+)(\..*)?$ ]]; then
    train="${BASH_REMATCH[1]}.${BASH_REMATCH[2]}"
  else
    train="$label"
  fi
else
  # A snapshot. The letter counts the snapshots already *published* this week,
  # so this build is the next one: the first is `a`, the second `b`.
  #
  # Published, not committed. Counting commits looked equivalent and is not —
  # a push carries several commits but produces one build, and any build that
  # is filtered out or fails leaves a hole. This repo saw 143 commits in one
  # week; the letters would have run to `ej` while a tester could download
  # perhaps five things, none of them named consecutively.
  prefix="${year}w$(printf '%02d' "$week")"
  # Both namespaces. A snapshot is tagged with its bare label — `26w33a` — and
  # `v[0-9]*` is what makes a build a release, so the two never collide. Early
  # runs published `snapshot/26w33a` instead, and counting only the bare form
  # missed them: every run then computed `a`, and the release step died on a
  # tag that already existed. Counting both is what lets those keep their place
  # in the sequence rather than being handed out twice.
  n=$(($(git tag --list "${prefix}*" "snapshot/${prefix}*" |
    wc -l | tr -d ' ') + 1))
  letter=""
  i=$((n - 1))
  while :; do
    letter="$(printf "\\$(printf '%03o' $((97 + i % 26)))")$letter"
    i=$((i / 26 - 1))
    [ "$i" -lt 0 ] && break
  done
  label="${prefix}${letter}"

  # Count and tag can disagree — a run whose publish step failed after tagging,
  # a tag deleted by hand. Walking forward past whatever exists costs nothing
  # and keeps the name unique, which is what actually matters: a duplicate tag
  # fails the release at the last step, after both platforms have been built.
  while git rev-parse -q --verify "refs/tags/$label" >/dev/null ||
    git rev-parse -q --verify "refs/tags/snapshot/$label" >/dev/null; do
    n=$((n + 1))
    letter=""
    i=$((n - 1))
    while :; do
      letter="$(printf "\\$(printf '%03o' $((97 + i % 26)))")$letter"
      i=$((i / 26 - 1))
      [ "$i" -lt 0 ] && break
    done
    label="${prefix}${letter}"
  done

  # The train is the release this snapshot precedes: the next number after the
  # newest tag, or the year's first release if there is not one yet.
  # Its second number, whatever follows: 26.3 comes after `v26.2.1`, not 26.2.
  if [[ $last_tag =~ ^v([0-9]+)\.([0-9]+) && ${BASH_REMATCH[1]} == "$year" ]]; then
    train="${year}.$((10#${BASH_REMATCH[2]} + 1))"
  else
    train="${year}.1"
  fi
fi

if [ "${1:-}" = "--json" ]; then
  printf '{"label":"%s","train":"%s","code":%s,"date":"%s"}\n' \
    "$label" "$train" "$code" "$date"
else
  printf 'QNP_LABEL=%s\nQNP_TRAIN=%s\nQNP_CODE=%s\nQNP_DATE=%s\n' \
    "$label" "$train" "$code" "$date"
fi
