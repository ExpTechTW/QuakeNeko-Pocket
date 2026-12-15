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

User-facing copy goes through `AppLocalizations`. English is the template and
the fallback.

| | |
|---|---|
| Config | `l10n.yaml` |
| Sources | `lib/l10n/app_en.arb` (template), `app_zh.arb`, `app_zh_TW.arb` |
| Generated | `lib/l10n/gen/`, class `AppLocalizations` |
| Import | `package:quakeneko_pocket/l10n/gen/app_localizations.dart` |

`zh` and `zh_TW` are both Traditional Chinese, the same wording. `zh` exists
because gen-l10n wants a base Chinese file when a script or region variant
exists. The UI locale for Traditional Chinese is `zh_TW`
(`SettingKeys.localeTraditionalChinese`), so Material's own strings stay
Traditional. A bare `zh` would pull Simplified Material strings. Absent
locale means follow the system.

Commit messages are a different list, owned by
[commit.md](commit.md#語系): required `zh-Hant` and `en-US`, optional
`zh-Hans` and `ja-JP`. Adding a UI locale is a new `app_<locale>.arb`. Adding
a changelog locale is a change to `tool/check/commits.sh`, and the two are
not the same edit.

`tool/check/l10n.sh` fails on:

1. **ARB parity.** Every `lib/l10n/app_*.arb`, template included, parses as
   JSON, does not define the same key twice in one object, and carries
   `@@locale` and `languageName`. Every non-template file's message keys
   (everything that does not start with `@`) match the template exactly. A
   missing key falls back to English with nothing to say so. An extra key is
   dead. A duplicate key is kept as the last copy only, so the earlier edit
   is silently ignored.
2. **No hardcoded UI strings** in `lib/features/*/presentation/` or
   `lib/shared/widgets/` (that directory is not there yet; the gate still
   looks). A string literal that contains CJK, kana, Hangul or Thai is a
   violation. Comments are exempt. U+30FB (`・`) is exempt. Two escapes:
   `l10n-ignore` on the line or the line above, and `l10n-ignore-file`
   anywhere in the file. An English literal is not what this rule catches —
   it still has to go through `AppLocalizations`.

Regenerate by hand with `tool/dev/l10n.sh`. A build does it anyway
(`generate: true` in `pubspec.yaml`).
