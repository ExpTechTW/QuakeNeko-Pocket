# CLAUDE.md

**Read [AGENTS.md](AGENTS.md) first.** It is the entry point for anyone working
here — human or agent — and it says which file owns which topic.

This file is a pointer, not a second copy of the architecture or the commit
rules — a second copy drifts. The only thing kept here is the short list
below: the rules whose violation is **silent**, or silent enough that a green
gate does not mean the rule was kept. Everything else fails loudly enough that
a gate or the analyzer will tell you.

## The ones that fail quietly

- **Log through `Log`, never `print` / `debugPrint`.** (`avoid_print` is an
  analysis error, so this one does fail loudly — it is here because reaching for
  `print` is the reflex.) → [ARCHITECTURE.md § Logging](ARCHITECTURE.md#logging)
- **Every user-facing string goes through `AppLocalizations`.** A hardcoded
  string looks right in Chinese and is invisible in English. The localization
  gate catches CJK, kana, Hangul and Thai literals in presentation code; an
  English literal does not look like a violation and still ships in one
  language. → [DESIGN.md § Localization](DESIGN.md#localization)
- **Never hand-write an `IconData` codepoint.** A guessed codepoint is a valid
  `IconData` that silently draws the wrong glyph. Use the `Icons.*` constant.
  → [DESIGN.md § Icons](DESIGN.md#icons)
- **Settings only through a `SettingKey<T>` from the registry**, never a raw
  string. The constructor is private, so a new key cannot be minted outside
  `setting_keys.dart` — the quiet failure is a second store, or a string that
  never reaches the one store.
  → [ARCHITECTURE.md § Persistence](ARCHITECTURE.md#persistence)
- **Never `DateTime.now()` for anything a server or a packet timestamps.** Use
  `AppTime`. Two clocks subtracted give an offset, not an age. The wall-clock
  gate only requires a reason comment; a wrong reason still passes.
  → [ARCHITECTURE.md § Calibrated time](ARCHITECTURE.md#calibrated-time)
- **A live waveform that is `stale` or `offline` must never be presented as
  current.** `WaveController.isStale` is true when the link is not `connected`
  or no frame arrived within 3 s; `displayLive` / `displayFixedT1` then freeze
  the plot at the last frame's `now` and the plot shows the outage banner. A
  new view that draws live data reads the same flags — a trace that stopped
  updating, drawn as if it were live, is the failure this rule exists for.
  → [ARCHITECTURE.md § Waveform](ARCHITECTURE.md#waveform)
- **Landscape is the only supported orientation, and a portrait window must
  still layout.** Android 16 ignores an app's orientation lock on a large
  screen (smallest width ≥ 600 dp). Phones honour the lock; a tablet turned
  upright must not overflow. `HomePage` stacks when it is taller than it is
  wide. → [DESIGN.md § Landscape-first layout](DESIGN.md#landscape-first-layout)
- **mise is required, and every workflow has a script under `tool/`.** Never
  type the toolchain: not `flutter`, not `dart`, not `mise exec`. A shell's PATH
  is resolved once and `mise activate` caches it, so a toolchain bump leaves the
  old SDK on PATH until the session is replaced — and a build against the wrong
  SDK announces nothing at all: it compiles, it runs, its tests pass.
  → [AGENTS.md § Toolchain](AGENTS.md#toolchain)
- **Start the app with `tool/run.sh`** (`tool\run.ps1` on Windows), never
  anything else. A debug build refuses to start otherwise.
  → [AGENTS.md § Running](AGENTS.md#running)
- **Run `tool/commit.sh` before every commit.** It reads and prints only. A
  commit message here is the changelog and cannot be edited once pushed.
  → [commit.md § 提交前必須跑](commit.md)
- **No `Co-Authored-By`, no tool attribution, ever.** The gate rejects a tool
  name in that trailer, `Generated with`, and 🤖 — but the rule is stricter than
  the gate: no `Co-Authored-By` trailer at all. A commit is authored by a
  person, and the history must not lie about who is accountable.
  → [AGENTS.md § Commits](AGENTS.md#commits)

## Everything else

| Looking for | Read |
|---|---|
| Phases and the planned engine bridge | [ROADMAP.md](ROADMAP.md) |
| Folder layout, layer rules, the contracts that exist | [ARCHITECTURE.md](ARCHITECTURE.md) |
| Landscape layout, theme, icons, l10n | [DESIGN.md](DESIGN.md) |
| Commit format | [commit.md](commit.md) |
| Pull requests | [pr.md](pr.md) |
| Toolchain, running, the pre-push checklist, versions | [AGENTS.md](AGENTS.md) |
