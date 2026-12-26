# Working in this repository

QuakeNeko Pocket is the landscape phone and tablet app for QuakeNeko, the
seismic waveform tool. Phase 0 is the skeleton: a Flutter shell, the gates,
and the version scheme. The Rust engine is not in the tree yet — what it will
look like is [ROADMAP.md](ROADMAP.md).

The toolchain, the gates, the commit format and the version scheme follow
DPIP. This file describes only what this repository contains.

## Where things are written down

Each topic has exactly one home. Nothing below is repeated elsewhere — the
other files point here, and this file points at them.

| File | Owns |
|---|---|
| **[ROADMAP.md](ROADMAP.md)** | Phases, default decisions, and the planned Rust bridge |
| **[ARCHITECTURE.md](ARCHITECTURE.md)** | Folder layout, layer rules, and the contracts that exist today: logging, state, routing, calibrated time, persistence |
| **[DESIGN.md](DESIGN.md)** | Landscape layout, theme, icons, localization |
| **[commit.md](commit.md)** | Commit format, in full (中文) |
| **[pr.md](pr.md)** | Pull request title and description format (中文) |
| **[README.md](README.md)** | What the app is, for people who do not work on it |
| this file | Toolchain, running, verification, versions |

## Toolchain

**mise is required.** Not preferred — required. Without it the scripts refuse to
run and tell you how to install it, because there is nothing to pin against and
a build off the wrong SDK looks exactly like a build off the right one.

Flutter is pinned in `mise.toml` (3.50.3). **Every workflow has a script under
`tool/`.** Never type the toolchain yourself — not `flutter`, not `dart`, and
not `mise exec`. A shell's PATH is resolved once and `mise activate` caches it,
so a toolchain bump leaves the old SDK on PATH until the session is replaced,
and a run against the wrong SDK announces nothing: it builds, it runs, its
tests pass.

| Where | What it refuses |
|---|---|
| `require_mise` in `tool/dev/_lib.sh` | no mise, no `mise.toml`, or a flutter that resolves outside mise's own installs |
| `pinned` in `tool/dev/_lib.sh` | the only place a script may invoke the toolchain: it clears `GIT_*` and runs `mise exec` |
| `tool/check/tooling.sh` | a bare toolchain command in a fenced doc block or in CI; and, for every script in `tool/`, one that does not parse, is not executable, has no shebang, or reaches the toolchain without going through `pinned` |
| `tool/run.sh` | runs `require_mise` and `tool/check/tooling.sh` before it starts anything |

`require_mise` also runs `tool/internal/apply_sdk_patches.sh`. That script
applies `tool/patches/*.patch` when the directory exists. **It does not.**
There is no patch in this repo, and a missing directory is a no-op. The hook
stays so a future SDK fix has one place to live.

## iOS dependencies

The iOS app gets its plugins as Swift packages. There is no Podfile, and
CocoaPods need not be installed. A plugin without a Swift package makes Flutter
write a Podfile back into `ios/` and go on; `tool/check/swift_packages.sh`
refuses it. Take a version or a fork that ships one.

The Rust library is not a plugin there. `rust_builder/hook/build.dart` compiles
it with the version it reads from `mise.toml`, and Flutter bundles it as
`qnp_bridge.framework`. Android's comes from cargokit, below.

## Cargokit toolchain pin

`rust_builder/cargokit` builds the library for Android. It is a copy, not a package. Integrate recopies it from
the flutter_rust_bridge release, and that copy
only accepts the toolchain names `stable`, `beta` and `nightly`. The build
then runs `rustup run` with `stable`. That is a different compiler from the
`1.100.1` `mise.toml` pins, and a machine with no toolchain of that name
cannot build.

The copy is patched. Every change is marked `// QNP patch:`:

- `rust_builder/cargokit/build_tool/lib/src/options.dart` — `toolchain:` in
  `rust/cargokit.yaml` may be a version such as `1.100.1`
- `rust_builder/cargokit/build_tool/lib/src/rustup.dart` — an installed
  toolchain named `1.100.1-<host>` counts as that version, and `rustup run`
  is given the bare version. A toolchain whose manifest is missing is skipped
- `rust_builder/cargokit/build_tool/lib/src/builder.dart` — the build log
  prints that `rustup run` line. The stock copy only records it at a level
  Flutter does not show
- `rust_builder/cargokit/gradle/plugin.gradle` — a debug build does not
  add `android-x86` and `android-x64` on top of `-Ptarget-platform`

`rust/cargokit.yaml` sets that version for debug, release and profile.
Git dependencies are fetched with the git CLI (`net.git-fetch-with-cli`), because a global `insteadOf` that rewrites `https://github.com/` to SSH makes Cargo's libgit2 fail authentication. `tool/dev/rust_check.sh` runs from the repo root, so `.cargo/config.toml` applies; Cargokit builds from a temp directory and passes the same setting as `extra_flags` on each profile.
`tool/check/rust_toolchain.sh` refuses a mismatch with `mise.toml`, and
refuses a tree whose `// QNP patch:` markers are gone. Re-running integrate
overwrites the copy, and adds a podspec for iOS; the gates are what says so.

```sh
tool/dev/analyze.sh
```

| Do this | Run |
|---|---|
| Start the app | `tool/run.sh` (see [Running](#running)) |
| Start the app on Windows | `tool/run.ps1` |
| Run the tests | `tool/dev/test.sh` |
| Test coverage, into `coverage/` | `tool/dev/coverage.sh` (see [Coverage](#coverage)) |
| Format + analyze | `tool/dev/analyze.sh` |
| Reformat in place | `tool/dev/format.sh` |
| Resolve dependencies | `tool/dev/deps.sh` (`--offline` when pub.dev stalls) |
| Regenerate after `@freezed` / `@JsonSerializable` edits | `tool/dev/codegen.sh` |
| Regenerate the Rust bridge bindings | `tool/dev/frb_codegen.sh` |
| Format, clippy and test the bridge crate | `tool/dev/rust_check.sh` |
| Regenerate the QNFR frame fixtures | `tool/gen/qnfr_fixtures.sh` |
| See what changed in the desktop files the bridge is ported from | `tool/dev/upstream_drift.sh` (`--diff`, and a revision, are optional) |
| Import the desktop's strings, after bumping the QuakeNeko rev | `tool/gen/l10n_from_desktop.sh` |
| Add or change a Pocket string (edit `tool/gen/l10n/pocket/` first) | `tool/gen/l10n_from_desktop.sh --merge` |
| Collect the licences of the Rust crates, after any change of `rust/Cargo.lock` | `tool/gen/rust_licenses.sh` |
| Regenerate the l10n getters by hand (a build does it anyway) | `tool/dev/l10n.sh` |
| Throw away the build output | `tool/dev/clean.sh` |
| Release build | `tool/dev/build.sh {android\|android-debug\|android-profile\|bundle\|ios\|ios-sim}` |
| Everything CI runs, plus the local commit-message range | `tool/check.sh` |
| Before writing any commit | `tool/commit.sh` — and `.githooks/pre-commit` runs it whether you do or not (see [commit.md](commit.md)) |
| One-time git-hook setup | `tool/dev/setup.sh` (`tool/run.sh` does it for you) |
| Version label, train, code, date | `tool/release/version.sh` |
| Release note from commit messages | `tool/release/notes.sh` (nothing in CI calls it yet) |
| Refresh `lib/core/build_info.g.dart` | `tool/release/build_info.sh` (the git hooks do this) |

`tool/` is organised by what a script is for: `dev/` daily workflows, `check/`
the CI gates, `release/` versioning and notes, `gen/` fixture and code
generators, `internal/` pieces other scripts call and nobody runs by hand.

| Script | What it is |
|---|---|
| `tool/dev/_lib.sh` | sourced, not launched: `repo_root`, `require_mise`, `pinned`, the content-hash cache (`QNP_NO_CACHE=1` bypasses it; stamps live in `$GIT_DIR/qnp-checks`) |
| `tool/dev/frb_codegen.sh` | regenerates the flutter_rust_bridge bindings |
| `tool/dev/rust_check.sh` | format, clippy and tests for `rust/` |
| `tool/dev/upstream_drift.sh` | reads the `// Upstream:` line of each ported file and compares that revision with `origin/main` of the QuakeNeko clone beside this repository (`QNP_QUAKENEKO` names another). It never writes there, not even a fetch. Run it before moving the engine revision, and set the sha in the file once its changes are ported or turned down |
| `tool/gen/qnfr_fixtures.sh` | rewrites `test/fixtures/qnfr/` with `qn-engine`'s own `encode_frame` (the ignored test in `rust/tests/qnfr_fixtures.rs`); `tool/dev/rust_check.sh` only checks that the committed fixtures still `decode_frame`, so run this after bumping the QuakeNeko rev |
| `tool/gen/l10n_from_desktop.sh` | copies the desktop's five locale files at the rev `rust/Cargo.toml` pins to `tool/gen/l10n/desktop/`, merges them with Pocket's own strings, and writes `lib/l10n/`; run it after bumping the QuakeNeko rev (see [DESIGN.md](DESIGN.md#localization)) |
| `tool/gen/rust_licenses.sh` | writes `assets/licenses/rust.json.zlib`: the licences of the crates in the library, on iOS and Android, and of the engine's data and fonts. Needs Python 3.11. A crate without a licence file needs the text of its licence in `tool/gen/licenses/` |
| `tool/check/commits.sh` | commit-message gate |
| `tool/check/workflows.sh` | actionlint, via `tool/internal/pinned_tool.sh` |
| `tool/check/workflow_security.sh` | zizmor `--offline`, via `tool/internal/pinned_tool.sh` |
| `tool/check/layering.sh` | import-direction gate |
| `tool/check/l10n.sh` | the ARB files match their sources, in all five languages, and those are from the pinned QuakeNeko commit; no hardcoded UI strings |
| `tool/check/storage.sh` | no `shared_preferences`; SQLite only from the allowlist |
| `tool/check/wall_clock.sh` | every `DateTime.now()` in `lib/` needs a `// wall-clock:` reason |
| `tool/check/pubspec_lock.sh` | no absolute path in `pubspec.lock` |
| `tool/check/swift_packages.sh` | every iOS plugin ships a Swift package, and nothing of CocoaPods is in `ios/` |
| `tool/check/tooling.sh` | no bare toolchain command |
| `tool/check/build_info.sh` | the committed stub and `tool/release/build_info.sh` declare the same names |
| `tool/check/rust_toolchain.sh` | `mise.toml`'s rust version equals every cargokit toolchain, and the `// QNP patch:` markers are still in the vendored copy |
| `tool/check/rust_licenses.sh` | the licence asset was made from the current `rust/Cargo.lock` |
| `tool/internal/colorize_logs.sh` | colours log tags; `tool/run.sh` pipes into it |
| `tool/internal/merge_lcov.sh` | merges lcov reports. CI does not shard, so nothing there calls it |
| `tool/internal/pinned_tool.sh` | downloads a checksummed actionlint or zizmor into the git directory |
| `tool/internal/apply_sdk_patches.sh` | SDK patch hook; no-op while `tool/patches/` is absent |

## Running

```sh
tool/run.sh -d "iPhone 17 Pro"
```

On Windows, `tool\run.ps1 -d "Pixel 9"` — or `bash tool/run.sh` under Git Bash
or WSL, which is the one that colours the log. `run.ps1` deliberately does not
pipe: `$LASTEXITCODE` is unreliable when a native command feeds a cmdlet, and a
wrapper that reports a failed build as a success is worse than an uncoloured
one.

**This is the only supported way to start the app.** A debug build started any
other way refuses to run. `bootstrap` reads `QNP_RUN_SH` (`tool/run.sh` and
`tool/run.ps1` pass `--dart-define=QNP_RUN_SH=true`) and, in debug only, exits
if it is missing. A release build is produced without the define and is not
blocked.

Arguments pass through untouched, and hot reload still works: the tool reads
`supportsColor` from stdout and its keystrokes from stdin, and a pipe only
touches the first.

Select the device with `-d <name|id>`. A bare launch with no device, once
piped, cannot draw the interactive picker.

- `tool/run.sh` runs the pinned toolchain and pipes it through
  `tool/internal/colorize_logs.sh`. Colour is added by the pipe, not by the
  app: on iOS an escape sequence cannot survive the platform log path.
- The first launch installs `.githooks` via `tool/dev/setup.sh` when
  `core.hooksPath` is not already `.githooks`.
- On macOS it also deletes leaked simulator DevFS directories named
  `QuakeNeko-Pocket` plus six characters, and only when no run is live.
- If a launch stalls at **Downloading packages**, resolve from the local cache
  first with `tool/dev/deps.sh --offline`, then re-run.
- The visible simulator window in Xcode 26+ is **DeviceHub.app** — it replaced
  `Simulator.app`, and `open -a Simulator` no longer works. `tool/run.sh` boots
  the simulator headless, so open it separately to see or touch anything:

  ```sh
  open "$(xcode-select -p)/../Applications/DeviceHub.app"
  ```

## Coverage

```sh
tool/dev/coverage.sh
```

It runs the test suite with coverage and writes `coverage/lcov.info`, plus
`coverage/html/` where `genhtml` is installed. `tool/check.sh` calls it with
`--if-changed`, which skips when the inputs have not changed. `--shard K/N` is
implemented; CI does not use it.

Generated code is left out by the `// coverage:ignore-file` comment.
`build.yaml` has source_gen add it to every `.g.dart`, and `l10n.yaml` has
gen-l10n add it to the localizations.

**CI does not upload to Codecov.** The `test` job in
`.github/workflows/ci.yml` runs `tool/dev/coverage.sh` once and uploads
`coverage/lcov.info` as the `lcov` artifact (kept 7 days). There is no second
job that merges shards.

## Commits

The full specification, with examples, is **[commit.md](commit.md)**. The parts
worth knowing before writing one:

```
<type>(<scope>): <English summary>

New(zh-Hant): <一行，使用者感覺得到的事>
New(en-US): <the same, in English>
```

- **Each `Category(locale):` line is one changelog entry**, extracted by
  `tool/release/notes.sh`. Categories are `New` / `Optimization` / `Fix`.
  `zh-Hant` and `en-US` are required. `zh-Hans` and `ja-JP` are optional.
  No other locale is accepted.
- **There is no prose body.** Why it was done goes in a code comment.
- `feat` / `fix` / `perf` need at least one entry line; everything else needs
  none and does not appear in a note.
- The category is **declared, not inferred from the type**.
- **Rebase, never merge.** CI refuses a merge commit and a branch that is
  behind its base (`ci.yml`, pull requests only). `tool/check.sh` does not
  repeat that check; `tool/commit.sh --push` does, before the push.
- **One thing per commit.** No gate can check this.
- **Never** add a tool attribution: `Generated with …`, 🤖, a model name, or
  an agent's name in a trailer. The gate rejects those. Do not add a
  `Co-Authored-By:` of your own either.

## Before pushing

Everything the local gate runs, in order. All of it must be clean:

```sh
tool/check.sh
```

That list is what `.github/workflows/ci.yml` runs, with two differences that
are on purpose. CI passes the push or pull-request range to
`tool/check/commits.sh`; locally the range is commits since `origin/main`
(or `main`). CI's codegen step diffs a clean checkout and excludes
`lib/core/build_info.g.dart`; locally the generated files are hashed before
and after `tool/dev/codegen.sh`. The bridge bindings are the same split:
CI diffs `lib/core/engine/bridge` and `rust/src/frb_generated.rs` after
`tool/dev/frb_codegen.sh`, and locally those files are hashed. And the
"rebased, no merge commit" check
runs in CI on pull requests only — `tool/check.sh` does not run it.

Individually, if you want to fail faster:

```sh
tool/check/commits.sh origin/main..HEAD
tool/check/workflows.sh
tool/check/workflow_security.sh
tool/check/layering.sh
tool/check/l10n.sh
tool/check/storage.sh
tool/check/wall_clock.sh
tool/check/pubspec_lock.sh
tool/check/tooling.sh
tool/check/build_info.sh
tool/check/rust_toolchain.sh
tool/check/rust_licenses.sh
tool/dev/analyze.sh
tool/dev/codegen.sh
tool/dev/frb_codegen.sh
tool/dev/rust_check.sh
tool/dev/test.sh
```

The bash gates need only bash and python3, so they fail fast without the
toolchain. The two workflow gates download their linters, each at a pinned
release with a pinned checksum, the first time they run in a clone.
`.github/workflows/ci.yml` is the workflow that has to be green. It has two
jobs, `checks` and `test`. `android.yml` and `ios.yml` only build; they do
not run tests. `ios.yml` is limited to the paths that change the device
build, because macOS minutes on a private repository are the expensive ones.

## Versions

Nobody edits a version by hand. `tool/release/version.sh` derives all three
values from git state:

| | | |
|---|---|---|
| `label` | what a human sees | `26.1` · `26w33a` |
| `train` | what Apple is told | `26.1` |
| `code` | what both stores sort by | `126000298` |

`SCHEME=1` (`tool/release/version.sh`). This app has never been published, so
there is no earlier store ordinal to clear. The code is
`1 | yy | commits this year` in `Asia/Taipei`: the smallest value in 2026 is
`126000001`. Do not lower `SCHEME` after a store has accepted a build.

A `v*` tag on HEAD is a release (`label` is the tag without `v`, `train` is
`major.minor`). Anything else is a snapshot (`<yy>w<week><letter>`, and
`train` is the next release after the newest `v*` tag, or `<yy>.1` when there
is none). `pubspec.yaml`'s `version:` is a placeholder for local runs only.
No workflow publishes a build to a store yet; when one does, it must take
these three values from the script and refuse a `code` that is not strictly
above every code a store has already accepted.

Read the header of `tool/release/version.sh` before changing any of it.

## Reporting

Say what was actually done. If a test fails, show the output; if a step was
skipped, say so. Do not report work as finished until it is verified — the
list under *Before pushing* is what "verified" means here.
