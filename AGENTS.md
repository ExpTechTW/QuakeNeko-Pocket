# Working in this repository

QuakeNeko Pocket is the landscape phone and tablet app of QuakeNeko, the
seismic waveform tool: a Flutter app in `lib/` over the desktop's Rust engine,
which `rust/` bridges. The toolchain, the gates, the commit format and the
version scheme follow DPIP.

## Where things are written down

Each topic has exactly one home. A file that needs another's topic links to it.

| File | Owns |
|---|---|
| **[ROADMAP.md](ROADMAP.md)** | Phases, default decisions, and what is still to do |
| **[ARCHITECTURE.md](ARCHITECTURE.md)** | Folder layout, layer rules, and the contracts: logging, state, routing, calibrated time, persistence, the engine bridge, the workspace, and what each larger feature promises |
| **[DESIGN.md](DESIGN.md)** | Tokens, landscape layout, gestures, components, icons, localization |
| **[commit.md](commit.md)** | Commit format, in full (中文) |
| **[pr.md](pr.md)** | Pull request format, and the checks a merge waits for (中文) |
| **[README.md](README.md)** | What the app is, for people who do not work on it |
| **[CLAUDE.md](CLAUDE.md)** | The few rules that are broken without a word |
| this file | Toolchain, running, coverage, verification, versions |

## Toolchain

**mise is required.** Not preferred — required. Without it the scripts refuse to
run and tell you how to install it, because there is nothing to pin against and
a build off the wrong SDK looks exactly like a build off the right one.

`mise.toml` pins Flutter (3.50.3), Rust (1.100.1) and what generates the bridge
bindings. **Every workflow has a script under `tool/`.** Never type the
toolchain yourself — not `flutter`, `dart`, `cargo` or `rustup`, and not
`mise exec`. A shell's PATH is resolved once and `mise activate` caches it, so a
toolchain bump leaves the old SDK on PATH until the session is replaced, and a
run against the wrong SDK announces nothing: it builds, it runs, its tests pass.

| Where | What it does |
|---|---|
| `require_mise` in `tool/dev/_lib.sh` | stops when there is no mise, no `mise.toml`, or a flutter that resolves outside mise's own installs |
| `pinned` in `tool/dev/_lib.sh` | the only place a bash script may invoke the toolchain: it clears `GIT_*` and runs `mise exec` |
| `tool/check/tooling.sh` | refuses a toolchain command in a fenced block of a root `.md` file, and `mise exec` in a workflow; and, for every script in `tool/`, one that does not parse, is not executable, has no shebang, or reaches the toolchain without going through `pinned` |
| `tool/run.sh` | runs `require_mise` and `tool/check/tooling.sh` before it starts anything |

### Workflows

`tool/` is organised by what a script is for: `dev/` daily workflows, `check/`
the gates, `gen/` fixtures, strings and licences, `release/` versioning and
notes, `internal/` pieces other scripts and CI call and nobody runs by hand.

For local packaging, `./version.sh` prompts for `major.minor[.patch]` and an
optional `+build-number`. It updates `pubspec.yaml`, generated in-app metadata,
and the ignored `.local-version.json`. Without an explicit build number it uses
the Git-derived ordinal or the previous local ordinal plus one, whichever is
higher. Published store ordinals are not checked; supply a higher number when
uploading to a store. Subsequent `tool/dev/build.sh` calls apply this metadata
to native versions and generated build info. Delete `.local-version.json` to
stop applying the override. CI ignores it and keeps deriving versions from
Git. No commit, tag, build, signing, or upload is performed by the version
script.

| Do this | Run |
|---|---|
| Start the app | `tool/run.sh`, on Windows `tool\run.ps1` (see [Running](#running)) |
| Run the tests | `tool/dev/test.sh`, with a path for a part of them |
| Test coverage, into `coverage/` | `tool/dev/coverage.sh` (see [Coverage](#coverage)) |
| Check the format + analyze | `tool/dev/analyze.sh` |
| Reformat in place | `tool/dev/format.sh` |
| Resolve dependencies | `tool/dev/deps.sh` (`--offline`: from the local cache only) |
| Regenerate after `@freezed` / `@JsonSerializable` edits | `tool/dev/codegen.sh` |
| Regenerate the Rust bridge bindings | `tool/dev/frb_codegen.sh` |
| Format check, clippy and tests of `rust/`, for the host only | `tool/dev/rust_check.sh` |
| Add or change a Pocket string (edit `tool/gen/l10n/pocket/` first) | `tool/gen/l10n_from_desktop.sh --merge` (see [DESIGN.md](DESIGN.md#localization)) |
| Regenerate the l10n getters by hand (a build does it anyway) | `tool/dev/l10n.sh` |
| Collect the licences of what is in the Rust library, after any change of `rust/Cargo.lock` | `tool/gen/rust_licenses.sh`. Needs Python 3.11. A crate without a licence file needs the text of its licence in `tool/gen/licenses/` |
| Build for Android | `tool/dev/build.sh {android\|bundle\|android-debug\|android-profile}`. The first two are release builds, signed with `android/key.properties`, or with the debug key when there is none |
| Build for iOS, unsigned | `tool/dev/build.sh {ios\|ios-sim}`: a release for a device, a debug build for the simulator |
| Prepare a local package version | `./version.sh` (or `./version.sh 26.1.0+126000999`) |
| Throw away the build output and resolve again | `tool/dev/clean.sh` |
| Everything `ci.yml` runs | `tool/check.sh` (see [Before pushing](#before-pushing)) |
| Before writing any commit | `tool/commit.sh`; the git hooks run it whether you do or not (see [commit.md](commit.md)) |
| Install the git hooks | `tool/dev/setup.sh`, once; `tool/run.sh` does it for you. A linked worktree needs its own run: the mark that hides the local `build_info.g.dart` from git is per worktree |
| Version label, train, code, date | `tool/release/version.sh` (see [Versions](#versions)) |
| Refresh `lib/core/build_info.g.dart` | `tool/release/build_info.sh` (the git hooks do this) |
| Release note from commit messages | `tool/release/notes.sh` (nothing in CI calls it yet) |

### Gates

Each is `tool/check/<name>.sh`, runs alone, and is part of `tool/check.sh`.

| Gate | What it refuses |
|---|---|
| `commits` | a commit message that breaks the format, as far as a script can tell |
| `workflows` | what actionlint finds in `.github/workflows/` |
| `workflow_security` | what zizmor finds in `.github/`, without asking GitHub (`--offline`) |
| `tooling` | see the table above |
| `layering` | an import against the [layer rules](ARCHITECTURE.md#layer-rules) |
| `l10n` | ARB files that differ from their sources, a text that a language lacks, desktop strings of another commit than the pinned one; hardcoded UI strings |
| `storage` | `shared_preferences`; SQLite opened by a file that is not on the allowlist |
| `wall_clock` | a `DateTime.now()` in `lib/` without a `// wall-clock:` reason |
| `pubspec_lock` | an absolute path in `pubspec.lock` |
| `swift_packages` | an iOS plugin without a Swift package, a podspec, and anything of CocoaPods in `ios/`. It reads the plugin list `tool/dev/deps.sh` writes |
| `build_info` | a committed `build_info.g.dart` that declares other names than its generator |
| `rust_toolchain` | a cargokit profile with another toolchain than `mise.toml`'s Rust or with none, and a vendored copy without its patches (see [below](#cargokit-toolchain-pin)) |
| `rust_licenses` | a licence asset that was not made from the current `rust/Cargo.lock` |

### Pieces of other scripts

| Script | What it is |
|---|---|
| `tool/dev/_lib.sh` | sourced, not launched: `repo_root`, `require_mise`, `pinned`, and the content-hash cache, whose stamps live in `$GIT_DIR/qnp-checks` |
| `tool/internal/pinned_tool.sh` | downloads a checksummed actionlint or zizmor into the git directory |
| `tool/internal/colorize_logs.sh` | colours log tags; `tool/run.sh` pipes into it |
| `tool/internal/apply_sdk_patches.sh` | applies `tool/patches/*.patch` to the Flutter SDK; `require_mise` calls it. There is no such directory, so it does nothing. A fix to the SDK would go there |
| `tool/internal/android_ndk.sh` | CI: installs the NDK the pinned Flutter asks for |
| `tool/internal/sqlite3_binaries.sh` | CI: downloads SQLite's libraries, with retries and checked hashes, to where the build hook of `package:sqlite3` looks first |
| `tool/internal/free_runner_disk.sh` | CI: makes room for the Android link; refuses to run anywhere else |
| `tool/internal/verify_rustc.sh` | CI: the bridge in the APK or the `.app` was compiled by the pinned Rust |
| `tool/internal/merge_lcov.sh` | merges the reports of a sharded test run; nothing calls it |

### Variables

| Variable | What it does |
|---|---|
| `QNP_NO_CACHE=1` | every cached step of `tool/check.sh` runs again |
| `QNP_QUAKENEKO` | the QuakeNeko clone `tool/dev/upstream_drift.sh` reads, when it is not beside this repository |
| `QNP_ENGINE_CHECKOUT` | where `rust/build.rs` finds the engine's grid and fonts, when the engine comes from a `[patch]` and not from Cargo's own checkout |

### Moving a pin

A version is written in more than one place:

| Pin | Also change |
|---|---|
| Flutter in `mise.toml` | `ndk_version` in `tool/internal/android_ndk.sh`, if the new Flutter asks for another |
| Rust in `mise.toml` | every `toolchain:` in `rust/cargokit.yaml`; `version` and `commit` in `tool/internal/verify_rustc.sh` |
| flutter_rust_bridge in `mise.toml` | the same exact version in `rust/Cargo.toml` and `pubspec.yaml`, then `tool/dev/frb_codegen.sh` |
| the QuakeNeko `rev`, on three lines of `rust/Cargo.toml` | the steps below |

For a new QuakeNeko revision, in this order:

1. `tool/dev/upstream_drift.sh` (`--diff`, and a revision, are optional). It
   takes the `// Upstream:` line of each ported file and lists what changed there
   up to `origin/main` of the local clone. It never writes to that clone, not
   even a fetch. Once a file's changes are ported or turned down, put the new sha
   in its line.
2. The new `rev`, then `tool/dev/rust_check.sh`, which also updates
   `rust/Cargo.lock`. Some of its failures are there on purpose: see
   [ARCHITECTURE.md](ARCHITECTURE.md#engine-bridge).
3. `tool/dev/frb_codegen.sh`, and `tool/gen/qnfr_fixtures.sh`, which writes
   `test/fixtures/qnfr/` with the engine's own encoder. `rust_check.sh` only
   checks that the old fixtures still decode.
4. `tool/gen/l10n_from_desktop.sh`, which copies the desktop's strings of that
   revision and writes `lib/l10n/`.
5. `tool/gen/rust_licenses.sh`. The gates want this and the strings in the commit
   that moves the `rev`.

## iOS dependencies

The iOS app gets its plugins as Swift packages. There is no Podfile, and
CocoaPods need not be installed.

A plugin without a Swift package does not stop a build: Flutter writes a Podfile
back into `ios/` and goes on. `tool/check/swift_packages.sh` refuses it. Take a
version or a fork that ships one.

The Rust library is not a plugin there. `rust_builder/hook/build.dart` compiles
it with the version it reads from `mise.toml`, and Flutter bundles it as
`qnp_bridge.framework`.

## Cargokit toolchain pin

`rust_builder/cargokit` builds the library for Android. It is a copy, not a
package: `flutter_rust_bridge_codegen integrate` takes it from the
flutter_rust_bridge release.

The stock copy accepts only the toolchain names `stable`, `beta` and `nightly`,
and builds with `stable` when it is told nothing. That is a different compiler
from the one `mise.toml` pins, and a machine without a toolchain of that name
cannot build. So the copy is patched. Every change is marked `// QNP patch:`
(paths under `rust_builder/cargokit/`):

- `build_tool/lib/src/options.dart` — `toolchain:` in `rust/cargokit.yaml` may be
  a version such as `1.100.1`
- `build_tool/lib/src/rustup.dart` — an installed toolchain named
  `1.100.1-<host>` counts as that version, and `rustup run` is given the bare
  version. A toolchain whose manifest is missing is skipped
- `build_tool/lib/src/builder.dart` — the build log shows the `rustup run` line,
  which `tool/internal/verify_rustc.sh` looks for
- `gradle/plugin.gradle` — a debug build does not add `android-x86` and
  `android-x64` on top of `-Ptarget-platform`, and a compile SDK that calls
  itself `android-37.0` is read as 37

`rust/cargokit.yaml` has two settings for each of debug, release and profile:

- `toolchain` is the version in `mise.toml`. A profile without one builds with
  `stable`.
- `extra_flags` fetches Git dependencies with the git CLI. A global `insteadOf`
  that rewrites `https://github.com/` to SSH makes Cargo's own libgit2 fail
  authentication. `.cargo/config.toml` says the same for
  `tool/dev/rust_check.sh` and the iOS build hook, which run from the repo root;
  cargokit builds from a temp directory and does not see that file.

`tool/check/rust_toolchain.sh` refuses another version, a profile without a
version or without the flags, and a patched file without a marker. Running
integrate again overwrites every patch and adds a podspec for iOS. The gate looks
for one marker in each file, so compare the whole copy with the committed one
afterwards.

## Running

```sh
tool/run.sh -d "iPhone 17 Pro"
```

**This is the only supported way to start the app.** A debug build started any
other way refuses to run: `bootstrap` reads `QNP_RUN_SH`, which `tool/run.sh` and
`tool/run.ps1` pass with `--dart-define`, and exits without it. A release build
is produced without the define and is not blocked.

- **Arguments** pass through untouched. Select the device with `-d <name|id>`: a
  bare launch cannot draw the interactive picker, because its output is piped.
- **Hot reload** still works. The tool reads `supportsColor` from stdout and its
  keystrokes from stdin, and a pipe only touches the first.
- **Colour** is added by the pipe (`tool/internal/colorize_logs.sh`), not by the
  app: on iOS an escape sequence cannot survive the platform log path.
- **The first launch** installs `.githooks` when `core.hooksPath` is not already
  `.githooks`.
- **Leaked simulator directories** of earlier runs, named `QuakeNeko-Pocket` plus
  six characters, are deleted on macOS, and only when no run is live.
- **A launch that stalls at "Downloading packages"**: run
  `tool/dev/deps.sh --offline` first, then start again.
- **A simulator has to be booted already**: Flutter lists no other, and
  `tool/run.sh` boots none. Its window is **DeviceHub.app**. Xcode 27 has no
  `Simulator.app`, so `open -a Simulator` does not work:

  ```sh
  open "$(xcode-select -p)/../Applications/DeviceHub.app"
  ```

On Windows, `tool\run.ps1 -d "Pixel 9"` — or `bash tool/run.sh` under Git Bash
or WSL, which is the one that colours the log. `run.ps1` deliberately does not
pipe: `$LASTEXITCODE` is unreliable when a native command feeds a cmdlet, and a
wrapper that reports a failed build as a success is worse than an uncoloured
one. It checks only that mise is there, and installs no git hooks: run
`tool/dev/setup.sh` once.

## Coverage

`tool/dev/coverage.sh` runs the test suite with coverage and writes
`coverage/lcov.info`, plus `coverage/html/` where `genhtml` is installed. A
library that no test imports is in the report too, as uncovered.
`tool/check.sh` calls it with `--if-changed`, which skips when the inputs have
not changed.

Generated code is left out by the `// coverage:ignore-file` comment. freezed
writes it by itself; `build.yaml`, `l10n.yaml` and `flutter_rust_bridge.yaml`
make the other generators write it.

The `test` job of `.github/workflows/ci.yml` keeps `coverage/lcov.info` as the
`lcov` artifact for 7 days. There is no coverage service. `--shard K/N` runs a
part of the suite; CI does not use it.

## Commits

The format is in **[commit.md](commit.md)**. What the gate does not catch:

- **One thing per commit.**
- **There is no prose body.** Why it was done goes in a code comment.
- **No `Co-Authored-By:`, not even a person's.** The gate only knows the names of
  tools.

## Before pushing

All of it must be clean:

```sh
tool/check.sh
```

It runs the [gates](#gates), format and analyze, both generators, the Rust
checks and the test suite. To fail faster, run the script of one step alone.
Steps that depend only on files are cached on their content, so a second run over
the same tree is short.

`.github/workflows/ci.yml` runs the same list: a step added to one has to be added
to the other. Three things differ on purpose:

- **The commit range.** CI takes the push or the pull request; locally it is the
  commits since `origin/main`, or `main`.
- **Stale generated files.** CI's checkout is clean, so it diffs after
  `tool/dev/codegen.sh` and `tool/dev/frb_codegen.sh`, without
  `lib/core/build_info.g.dart`. Locally the generated files are hashed before and
  after.
- **Rebased, and no merge commit.** CI checks it on a pull request,
  `tool/commit.sh --push` before a push, and `tool/check.sh` not at all.

The gates need only bash, git and python3. The two workflow gates download their
linters the first time, each at a pinned release with a pinned checksum.

`android.yml` and `ios.yml` build the app and run no tests. When each workflow
runs, and what it checks, is in [pr.md](pr.md#合併條件ci-全過).

## Versions

Nobody edits a version by hand. `tool/release/version.sh` derives all of it from
git state:

| | | |
|---|---|---|
| `label` | what a human sees | `26.1` · `26w33a` |
| `train` | what Apple is told | `26.1` |
| `code` | what both stores sort by | `126000298` |
| `date` | the day of the commit in Taipei | `26-08-17` |

- **A `v*` tag on HEAD is a release.** `label` is the tag without `v`, and `train`
  is its `major.minor`.
- **Anything else is a snapshot**, `<yy>w<week><letter>`. `train` is the release
  after this year's newest `v*` tag, or `<yy>.1` when there is none.
- **`code` is `SCHEME | yy | commits this year`**, in `Asia/Taipei`: the smallest
  value in 2026 is `126000001`. `SCHEME` is 1, because this app has never been
  published. Do not lower it after a store has accepted a build.
- **`version:` in `pubspec.yaml`** is a placeholder for local runs only.

No workflow publishes a build to a store yet. When one does, it must take these
values from the script and refuse a `code` that is not strictly above every code
a store has already accepted.

Read the header of `tool/release/version.sh` before changing any of it.

## Reporting

Say what was actually done. If a test fails, show the output; if a step was
skipped, say so. Do not report work as finished until it is verified — the
list under *Before pushing* is what "verified" means here.
