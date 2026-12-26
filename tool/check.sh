#!/usr/bin/env bash
# Everything .github/workflows/ci.yml runs, in one command.
#
#     tool/check.sh                 # cached where it is safe to cache
#     QNP_NO_CACHE=1 tool/check.sh # run everything, trusting nothing
#
# A green run here means a green CI. The list below is the authority for that
# claim — when a step is added to ci.yml it has to be added here too, or this
# starts lying and the next person finds out from a red PR on a branch that was
# green.
#
# Ordered by how fast it fails. Format and the analyzer come first because they
# fail on files you did not touch; the shell gates are cheap and need no
# toolchain; the tests are last because they are the only part measured in
# minutes.
#
# Five steps are content-hash cached (see `cached` in dev/_lib.sh): the
# analyzer, Dart codegen, the bridge bindings, the Rust crate check, and the
# test suite. Together they are almost all of the
# wall-clock, and all three depend only on files — so a second run over an
# unchanged tree is free, and a one-byte edit anywhere in their inputs re-runs
# them. The cheap gates are never cached: they finish in about a second each,
# and a stale answer from a cache is worth less than that.
#
# Not run here, and on purpose:
#   - `pub get`. CI installs dependencies; a developer already has them, and
#     `check/pubspec_lock.sh` is what catches a lockfile that disagrees.
#   - the "rebased onto the base, no merge commit" check. ci.yml runs it on a
#     pull request; `tool/commit.sh --push` runs it before a push. Being behind
#     blocks a merge, not this command.
#
# The commit-message range differs from CI's only in where the endpoints come
# from. CI passes the push or pull-request range; here the range is the commits
# on this branch since the base. Both call tool/check/commits.sh.
#
# Codegen differs the same way, and for the reason in the step below: CI's
# checkout is clean, so it runs `tool/dev/codegen.sh` and `git diff --exit-code`
# (excluding lib/core/build_info.g.dart). A developer running this has
# uncommitted work, so the local step hashes the generated files before and
# after instead of diffing against HEAD. The bridge bindings
# (`tool/dev/frb_codegen.sh`) are checked the same way, on their own files.
source "$(dirname "${BASH_SOURCE[0]}")/dev/_lib.sh"
cd "$(repo_root)"

step 'format + analyze'
cached analyze "$(cache_key "${CODE_INPUTS[@]}")" tool/dev/analyze.sh

step 'commit messages'
base='origin/main'
if ! git rev-parse --verify --quiet "$base" >/dev/null; then
  base='main'
fi
if git rev-parse --verify --quiet "$base" >/dev/null; then
  tool/check/commits.sh "$base..HEAD"
else
  tool/check/commits.sh
fi

# Most of these finish in under a quarter of a second and are run every time:
# hashing their inputs would cost as much as running them, and a cache that
# saves nothing is a cache that can only be wrong. The two workflow gates
# download their linter on the first run in a clone, and take a few hundredths
# of a second on every run after that.
for gate in workflows workflow_security tooling l10n pubspec_lock swift_packages build_info rust_toolchain rust_licenses; do
  step "check/$gate"
  "tool/check/$gate.sh"
done

# These walk every .dart file in lib/. Each reads lib/ and nothing else, so the
# key is narrow and invalidates exactly when it should.
for gate in layering storage wall_clock; do
  step "check/$gate"
  cached "$gate" "$(cache_key lib "tool/check/$gate.sh")" "tool/check/$gate.sh"
done

step 'codegen is up to date'
# A stale *.freezed.dart / *.g.dart compiles and ships, so CI regenerates and
# fails if anything moved. CI can do that with `git diff --exit-code` because
# its checkout is clean; here it cannot — a developer running this has
# uncommitted work by definition, and diffing against HEAD would report their
# own edits as stale codegen.
#
# So compare the generated files against *themselves*, before and after. That
# asks the real question — does a fresh run produce what is already on disk —
# and it is indifferent to everything else in the tree.
#
# build_info.g.dart is excluded because it can never match: it holds the hash
# of the commit it is committed in.
generated_hashes() {
  require_sha256 || return
  git ls-files -co --exclude-standard -- '*.g.dart' '*.freezed.dart' |
    grep -v '^lib/core/build_info\.g\.dart$' |
    LC_ALL=C sort | tr '\n' '\0' | xargs -0 "${SHA256[@]}"
}

codegen_check() {
  local before after
  before="$(generated_hashes)"
  tool/dev/codegen.sh
  after="$(generated_hashes)"
  [[ $before == "$after" ]] && return 0

  printf 'Generated files changed — the committed codegen is stale:\n' >&2
  diff <(printf '%s\n' "$before") <(printf '%s\n' "$after") |
    sed -n 's/^[<>] *[0-9a-f]*  */  /p' | LC_ALL=C sort -u >&2
  return 1
}
cached codegen "$(cache_key "${CODE_INPUTS[@]}")" codegen_check

step 'bridge bindings are up to date'
# Same question as the Dart codegen step, for a different generator. CI diffs
# a clean checkout; here the tree is dirty, so the generated files are hashed
# before and after. The cache key includes those files, so a hand edit of the
# bindings still re-runs the generator.
frb_hashes() {
  require_sha256 || return
  git ls-files -co --exclude-standard -- \
    lib/core/engine/bridge rust/src/frb_generated.rs |
    LC_ALL=C sort | tr '\n' '\0' | xargs -0 "${SHA256[@]}"
}

frb_check() {
  local before after
  before="$(frb_hashes)"
  tool/dev/frb_codegen.sh
  after="$(frb_hashes)"
  [[ $before == "$after" ]] && return 0

  printf 'Bridge bindings changed — the committed codegen is stale:\n' >&2
  diff <(printf '%s\n' "$before") <(printf '%s\n' "$after") |
    sed -n 's/^[<>] *[0-9a-f]*  */  /p' | LC_ALL=C sort -u >&2
  return 1
}
cached frb "$(cache_key rust lib/core/engine/bridge flutter_rust_bridge.yaml mise.toml tool/dev/frb_codegen.sh)" frb_check

step 'rust fmt, clippy, test'
cached rust_check "$(cache_key rust mise.toml tool/dev/rust_check.sh)" tool/dev/rust_check.sh

step 'test (with coverage)'
# The suite as CI runs it: one `tool/dev/coverage.sh`, not a different command.
# It caches itself on the same inputs the suite reads, and a run leaves the
# report in coverage/ current as a side effect.
tool/dev/coverage.sh --if-changed

step 'all gates passed'
