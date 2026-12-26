# QuakeNeko Pocket design

Phase 0 has a landscape shell, a Material 3 theme from one seed colour, and
two locales. Tokens for spacing, type and motion are not defined yet — use
the theme's own sizes until they are.

## Landscape-first layout

The app is landscape only.

- iOS: `UIRequiresFullScreen`, and both `UISupportedInterfaceOrientations`
  and the iPad variant list only landscape left and landscape right
  (`ios/Runner/Info.plist`).
- Android: the activity's `android:screenOrientation` is `sensorLandscape`
  (`android/app/src/main/AndroidManifest.xml`).
- Dart: `bootstrap` calls `SystemChrome.setPreferredOrientations` with
  `landscapeLeft` and `landscapeRight`.

Android 16 ignores that lock on a large screen (smallest width ≥ 600 dp). A
window that is taller than it is wide must still layout. `HomePage` is the
example (`lib/features/home/presentation/home_page.dart`):

- A status row stays on top in both shapes: name, engine version, the
  connection chip, and the settings button at the far end.
- When `maxWidth >= maxHeight`, a row: the channel list at 280 px (or the
  window, if that is narrower) and the waveform filling the rest.
- When `maxWidth < maxHeight`, a column: the channel list, then the waveform
  at twice that flex.

`HomePage` only lays out its three slots; the router fills them (see
[ARCHITECTURE.md § Waveform](ARCHITECTURE.md#waveform)). Channel rows are
one line, short enough that the eight defaults fit a phone held sideways.
Controls drawn over the plot sit in one rounded, mostly opaque pill at the
top right, and row labels have a backing, so neither reads as part of a
trace.

## Theme

`QnpApp` builds a light `ThemeData` and a dark one. Each is
`ColorScheme.fromSeed` with seed `0xFF1F4B99` and that brightness. There is
no other token.

`SettingKeys.themeMode` selects `ThemeMode.light`, `ThemeMode.dark`, or the
system when the key is absent. The settings page is what writes it.

## Icons

Use an `Icons.*` constant. Never construct an `IconData` from a guessed
codepoint: the type is valid, and the glyph is whatever that number happens
to be. The one icon in the shell is `Icons.settings_outlined`.

## Localization

User-facing copy goes through `AppLocalizations`. The wording is the desktop's,
in the desktop's five languages, and nobody retypes it: a script imports it.
English is the template and the fallback.

| | |
|---|---|
| Desktop strings | `tool/gen/l10n/desktop/<lang>.json`, a copy — never edited; `source.json` has the commit |
| Pocket's strings | `tool/gen/l10n/pocket/<lang>.json`, written by hand |
| Generated | `lib/l10n/app_*.arb`, then `lib/l10n/gen/` (class `AppLocalizations`) |
| Import | `package:quakeneko_pocket/l10n/gen/app_localizations.dart` |
| Languages | `AppLanguage` in `lib/l10n/app_language.dart` |

A desktop key becomes a getter: `wave.reason_ok` is `waveReasonOk`,
`lang.zh-TW` is `langZhTW`. The key is the getter's doc comment, so searching
for the desktop's name finds it. Placeholders are named parameters of type
`Object`: `l10n.statusLatency(t: '1.5 s')`. A placeholder Dart reserves gets an
underscore (`class_`).

**Look for a desktop string before adding one.** Pocket's file has two parts:

- `strings` — what the desktop does not have: the pick action bar, gestures,
  the system file picker and share sheet, the background, screen-reader labels.
  A key the desktop also has fails the merge.
- `overrides` — the touch wording of a desktop string that names a key, the
  mouse or a desktop window ("right-click", "（End）"). It keeps the desktop's
  key, so a call site never chooses between two.

All five languages are filled in for both. After an edit:

```sh
tool/gen/l10n_from_desktop.sh --merge
```

After bumping the QuakeNeko rev in `rust/Cargo.toml`:

```sh
tool/gen/l10n_from_desktop.sh
```

It prints every overridden string whose desktop text changed. A new desktop
string that names a key or the mouse stops the merge until it has an override,
or an entry with a reason in `tool/gen/l10n/reviewed.json`; the word lists are
in `tool/gen/l10n/generate.py`.

**A key that arrives as data** — a message the engine sends, or a family such
as `velocity.model.` plus an id — is looked up with `desktopText(l10n, key,
args)` from `lib/l10n/gen/desktop_text.dart`. It covers only what the import
finds the desktop looking up that way, and returns null for the rest. When the
key is known while writing the code, use the getter.

### Which language

`AppLanguage.resolve` maps the device's preferences: `zh` with the script
`Hant`, or without a script in Taiwan, Hong Kong or Macau, is `zh_TW`. Any
other `zh`, a bare one included, is `zh_CN`: that is the CLDR default and what
Material's own strings do. Anything the app does not have is English. An absent
setting means follow the system.

`app_zh.arb` is the Simplified Chinese file. gen-l10n requires a base `zh` file
once `zh_TW` exists, and `Locale('zh', 'CN')` resolves to it. Give `MaterialApp`
`AppLanguage.locales`, not `AppLocalizations.supportedLocales`: the generated
list has that bare `zh`.

Commit messages are a different list, owned by
[commit.md](commit.md#語系): required `zh-Hant` and `en-US`, optional
`zh-Hans` and `ja-JP`. Adding a changelog locale is a change to
`tool/check/commits.sh`, and has nothing to do with the languages above.

### The gate

`tool/check/l10n.sh` fails on:

1. **A stale or hand-edited file.** It merges the checked-in sources again and
   compares, so it needs no QuakeNeko source. A language that lacks a key or a
   placeholder, a key defined twice, and two keys that give one getter fail
   there too, and so do strings that are not from the commit `rust/Cargo.toml`
   pins: import them in the commit that moves the pin.
2. **No hardcoded UI strings** in `lib/features/*/presentation/`, `lib/shared/`
   or `lib/app/`. A string literal that contains CJK, kana, Hangul or Thai is a
   violation. Comments are exempt. U+30FB (`・`) is exempt. Two escapes:
   `l10n-ignore` on the line or the line above, and `l10n-ignore-file`
   anywhere in the file. An English literal is not what this rule catches —
   it still has to go through `AppLocalizations`.
