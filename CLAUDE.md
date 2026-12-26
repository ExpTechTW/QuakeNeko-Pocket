# CLAUDE.md

**Read [AGENTS.md](AGENTS.md) first.** It is the entry point for anyone working
here — human or agent — and it says which file owns which topic.

This file is a pointer, not a second copy of the architecture or the commit
rules — a second copy drifts. The only thing kept here is the short list
below: the rules whose violation is **silent**, or silent enough that a green
gate does not mean the rule was kept. Everything else fails loudly enough that
a gate or the analyzer will tell you.

## The ones that fail quietly

- **Log through `Log`, never `print` / `debugPrint`.** `avoid_print` is an
  analysis error for `print` alone; nothing catches a `debugPrint`, which never
  reaches the log file or the log page.
  → [ARCHITECTURE.md § Logging](ARCHITECTURE.md#logging)
- **Every user-facing string goes through `AppLocalizations`.** A hardcoded
  string looks right in one language and is wrong in the other four. The
  localization gate catches CJK, kana, Hangul and Thai literals in UI code; an
  English literal does not look like a violation.
  → [DESIGN.md § Localization](DESIGN.md#localization)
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
- **A waveform that stopped must never be presented as live.** `PlotClock` stops
  when the link is not `connected` or no frame arrived within 3 s; the plot then
  stays where it is and its `outage` shows the banner. New live data in the wave
  pane reads the same clock; another feature cannot import it and needs a rule of
  its own, as the helicorder has.
  → [ARCHITECTURE.md § Waveform](ARCHITECTURE.md#waveform)
- **A phone is landscape only, and an upright tablet window must still
  layout.** Android 16 and iPadOS 27 do not hold a tablet to landscape.
  `AppShell` stacks when it is taller than it is wide, and a page outside it has
  to do as much.
  → [DESIGN.md § Landscape-first layout](DESIGN.md#landscape-first-layout)
- **mise is required, and every workflow has a script under `tool/`.** Never
  type the toolchain: not `flutter`, `dart`, `cargo` or `rustup`, not `mise exec`.
  A build against the wrong SDK announces nothing: it compiles, it runs, its
  tests pass.
  → [AGENTS.md § Toolchain](AGENTS.md#toolchain)
- **Start the app with `tool/run.sh`** (`tool\run.ps1` on Windows), never
  anything else. A debug build refuses to start otherwise.
  → [AGENTS.md § Running](AGENTS.md#running)
- **Run `tool/commit.sh` before every commit.** It never commits, stages or
  fetches. A commit message here is the changelog and cannot be edited once
  pushed. → [commit.md § 提交前必須跑](commit.md#提交前必須跑-toolcommitsh)
- **No `Co-Authored-By`, no tool attribution, ever.** The gate rejects the names
  of tools, and the rule is stricter: no `Co-Authored-By` trailer at all. A
  commit is authored by a person, and the history must not lie about who is
  accountable. → [commit.md § 禁止](commit.md#禁止gate-會擋)
