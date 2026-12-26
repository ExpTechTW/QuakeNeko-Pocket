# QuakeNeko Pocket design

Pocket works the way the QuakeNeko desktop app works: the same tokens, the same
page state, the same rules about what moves by itself. What differs is the
input, which is a finger first, and the room, which is a phone held sideways.
Where this file is silent, the desktop's `docs/DESIGN.md` applies; where that
and the desktop's code differ, the code does.

| | |
|---|---|
| Tokens | `lib/app/theme/`, imported as `qn_theme.dart` |
| Components | `lib/shared/ui/`, imported as `ui.dart` |
| Page layout | `lib/shared/shell/` |
| Page state | `lib/core/workspace/`, see [ARCHITECTURE.md § Workspace](ARCHITECTURE.md#workspace) |

## Principles

- **The waves come first.** Everything else folds away and nothing covers them
  unasked.
- **Only the user moves the page.** A fold, a tab, a width, a row or the window
  changes because someone touched it. What opens the panel that holds its result
  is a hand-off to the review desk, an automatic pick, and data the user loaded.
- **Status is an icon and a colour, never a colour alone.** Red means failed
  and nothing else.
- **A disabled control says why.** A finger cannot hover over it, so a tap
  or a long press shows the reason.
- **Progress is measured or absent.** A bar is as long as a fraction the engine
  reported. An unknown total breathes; it never creeps forward.
- **A trace that stopped is not drawn as live.** See
  [ARCHITECTURE.md § Waveform](ARCHITECTURE.md#waveform).

## Tokens

A widget or a painter takes every colour, size and text style from the context:
`context.qnColors`, `context.qnDensity`, `context.qnText`. A hex value copied
into a widget is right in one theme only, and nothing fails when it is wrong in
the other. The seismic intensity scales are no tokens: a level has its published
colour in both themes, from `lib/core/display/intensity_scale.dart`.

### Colour

`QnColors` holds the desktop stylesheet's values, dark and light. Dark is the
default, not the system's theme, because a monitor is watched at night and
should not switch at sunrise. The choice is the engine's setting
`general.theme`; `SettingKeys.bootCache` keeps a copy for the first frame.

| Token | Dark | Light | Use |
|---|---|---|---|
| `background` | `#0A0C0E` | `#F6F7F8` | plot and app background |
| `panel` | `#0F1215` | `#EDEFF1` | bars, panels, dialogs |
| `raised` | `#171B20` | `#E2E5E8` | pressed and selected rows, menus |
| `border` | `#252B31` | `#C9CED3` | every line, 1 px; `chartAxis` |
| `input` | `#5A646E` | `#7F8891` | the border that says "type here" |
| `foreground` | `#D6DDE4` | `#1B2025` | primary text |
| `mutedForeground` | `#7C8792` | `#56606A` | labels, secondary text, neutral status |
| `dim` | `#525C66` | `#8A939C` | ticks and disabled marks, never text to read |
| `accent` | `#E5A23A` | `#8A5806` | selection, and the one primary action |
| `accentForeground` | `#0A0C0E` | `#FFFFFF` | text on `accent` |
| `live`, `ok` | `#3ECF7E` | `#157A45` | connected, live, synced |
| `warn` | `#E3C64A` | `#7A6000` | degraded |
| `danger` | `#F0564A` | `#B42318` | failed |
| `phaseP` | `#38BDF8` | `#0369A1` | a picked P |
| `phaseS` | `#C084FC` | `#7C3AED` | a picked S |
| `phasePPred` | `#2DD4BF` | `#0E716A` | a theoretical P, dashed |
| `phaseSPred` | `#F472B6` | `#BE185D` | a theoretical S, dashed |
| `trace` | `#CFE2F3` | `#1B2A38` | waveform ink |
| `traceAlt` | `#8FB3D4` | `#3D5F7D` | a second line in the same chart |
| `chartGrid` | `#1A1F24` | `#DDE1E5` | grid, quieter than the axis |
| `chartModel` | `#E879F9` | `#A21CAF` | a fitted model over measured data |
| `compNs` | `#CF8D00` | `#A36200` | north–south |
| `compEw` | `#009E73` | `#00805C` | east–west |
| `compUd` | `#3A9AD6` | `#0072B2` | vertical |

`test/app/theme/qn_colors_test.dart` holds the floors: text 4.5:1 on every
surface it stands on, controls and marks 3:1, the four phase colours and the
three components far enough apart in hue, and nothing but `danger` red. A
theoretical arrival is drawn at `arrivalOpacity` and keeps its 3:1 there. Change
a value there and here together, and on the desktop first.

A theme change is a cut, not a blend. Half-way colours are colours no contrast
test has seen, and the painters cache per colour.

### Density

The engine's setting `Density` chooses one of three `QnDensity` tables. The
control sizes are for fingers, and the compact text is the desktop's spacious
text. Logical pixels:

| | compact | standard | spacious |
|---|---|---|---|
| `control`: buttons, inputs, segments | 32 | 36 | 42 |
| `listRow`: list rows, menu entries (at least 36) | 34 | 38 | 44 |
| `toolbar`: top bar, wave toolbar, tab bars | 38 | 42 | 48 |
| `statusBar` | 24 | 26 | 28 |
| `sectionHeader`: a section title | 38 | 42 | 48 |
| `labelColumn`: labels left of the waves | 112 | 136 | 168 |
| `rowMin`: the shortest wave row | 48 | 64 | 80 |
| `fontLg` / `font` / `fontSm` / `fontMicro` | 16 / 15 / 13 / 12 | 17 / 16 / 14 / 13 | 18 / 17 / 15 / 14 |

`QnDensity.minTouch` is 36. A control drawn shorter takes the difference as
invisible margin. Less is only for what touches its neighbours: the rows of a
list or a table, and the status bar.

### Text

Four sizes, each for interface text and for figures: `context.qnText.lg`, `ui`,
`sm`, `micro` and `monoLg`, `mono`, `monoSm`, `monoMicro`; some have a muted or
a strong variant. Numbers, times and channel codes are monospaced with tabular
figures, so that a value that changes ten times a second does not push its
neighbours. The interface font is the platform's. Naming a Chinese face here
would draw Japanese with Chinese glyphs.

Text follows the system's text size. Nothing overflows at 1.3 times, at 320 px
wide; `test/app/debug/no_overflow_test.dart` checks the gallery and the shell,
in all densities.

### Lines, corners, motion

- Surfaces are told apart by 1 px lines and by `panel` and `raised`. Only what
  floats over the page casts a shadow (`qnFloatingShadow`): a menu, a dialog, a
  tip on the map.
- Corners are 3 px, marks inside a control 2 px (`QnRadius`).
- What moves: 120 ms for a colour or a panel after a touch, 150 ms for a bar
  that grows to its next fraction, 1.6 s for one breath of an unknown total
  (`QnMotion`). Pass a duration through `QnMotion.of(context, …)`, which is zero
  when the system asks for less motion.

A Material widget that has no component here is themed to match in
`qnThemeData`: dense, flat, 1 px lines, no ripple. Prefer the component.

## Landscape-first layout

A phone is landscape only, and each platform is told once, in its own file:

- iPhone: `UISupportedInterfaceOrientations` in `ios/Runner/Info.plist`.
- Android: the activity's `android:screenOrientation` is `sensorLandscape`
  (`android/app/src/main/AndroidManifest.xml`).

A tablet is made for landscape and cannot be held to it. Android 16 ignores the
lock on a large screen (smallest width ≥ 600 dp). iPadOS 27 ignores
`UIRequiresFullScreen` and shows a landscape-only page with its right side cut
off while the iPad is upright, so the iPad's list has every orientation. Do not
call `SystemChrome.setPreferredOrientations`: it would bring that back. A window
that is taller than it is wide must layout, down to 320 px.

`AppShell` places a top bar, a left panel, the waves, a right panel and a
status bar. `ShellMode.of` picks the arrangement from the window's size, and
`ShellGeometry` holds the arithmetic:

| Mode | When | Panels |
|---|---|---|
| phone | anything smaller than a tablet | rails; one opens **over** the waves, `min(340, 46%)` wide |
| tablet | at least 1000 × 600 | columns beside the waves, resizable |
| portrait | taller than wide | stacked under the waves; a folded one is a bar |

- **A folded panel** is a rail of its tabs' icons, 40 px wide (`sectionHeader`
  where that is more), and in the portrait stack a bar. Touching an icon opens
  the panel on that tab.
- **A phone has one panel open.** Opening one folds the other. The chevron or a
  tap on the waves folds it, and that tap does nothing else. A drag or a pinch
  beside the panel still reaches the waves.
- **On a tablet** the edge of a panel is a 16 px grip; a double tap on it resets
  the width. The left panel is 240 to 680 px wide, the right one 280 to 720. The
  waves keep 320 px: when a window is too narrow both panels give way, and the
  chosen widths are kept for a wider one.
- **In the portrait stack** one open panel takes half of the height, two take
  60 %.
- **`keepAlive`** keeps a folded panel's tab: a map that is expensive to build
  again, or a tab somebody types in. It is told that it is not `visible`.
- **Bars, menus and dialogs** keep their content clear of the notch and the home
  indicator. Bars run under both.
- **A panel ends above the on-screen keyboard.** On a phone and a tablet the
  waves stay where they are under it; the portrait stack ends above it whole.

A page gives `WorkspaceShell` its tabs and its `WorkspaceController`. Folds,
tabs, widths and the open dialog are then the controller's, and `WindowPage` is
the example. The wall keeps the user's layout; before there is one it starts
with the waves alone, except on a tablet. A review desk keeps none and always
starts on its data tab.

### Bars that fit

A toolbar neither wraps nor scrolls: a control that scrolled away is a control
nobody finds. `FittingRow` moves the groups that do not fit into its `⋯` menu,
least essential first, and brings them back when there is room. A group moves
whole, with every less essential one, so the order never changes while a panel
is being resized. In the menu it has the same state and the same reasons.

The enum is the priority. For the wave toolbar (`WaveToolbarGroup`): live, P and
S, filter, view, spectrogram, pick display, sorting, row height, channels,
legend. For the top bar (`TopBarGroup`): data, actions, problems, time, monitor,
tools. One action may be marked `primary`: it never moves, and shows its icon
alone when its label does not fit.

## Gestures

What each desktop input is on a touch screen. A mouse, a trackpad and a hardware
keyboard do what the left column says, also beside a finger:

| Desktop | Touch |
|---|---|
| crosshair under the pointer, its readout | the last touched time keeps the crosshair; holding one finger moves it |
| click a row or a pick marker | tap; within 22 px of a marker (a mouse: 8 px), the current event's first, then the nearest |
| ⌘ or ⇧ click | tap a row's label to add it to the selection; tap the plot to select that row only |
| ⌥-drag, middle-drag, ⇧-wheel, sideways swipe | drag sideways with one finger |
| ⌘-wheel, trackpad pinch | pinch, around the point between the fingers |
| drag a box, at least 0.5 s and 4 px | hold for 450 ms, then drag sideways; at least 0.5 s |
| vertical wheel | drag up or down: the rows scroll |
| right click | long-press without moving |
| double click on a label | double-tap on the label: the helicorder |
| drag a label; drag its lower edge | long-press the label, then move it; pinch the labels for the height of the rows |
| drag a pick marker | drag the *selected* marker; a bubble magnifies it |
| P or S at the pointer | arm P or S, then tap; the bubble shows the time until the finger lifts |
| C D N, 0–4, `[ ]`, `{ }`, A U, X | the pick action bar on a review desk, while a pick is selected |
| a window per review desk | one page: *開啟審閱台* on the wall and the desk's role chip list the open ones |
| drop files on the window | drag them in from an app beside this one; the page says what letting go does |
| ⌘Z ⇧⌘Z ⌘S, ⌘G | the top bar or its `⋯` |
| ⌘N | the event menu of the inspector |

A double tap on the plot does nothing. Following now again is a button.

The window arithmetic behind them is `WorkspaceController`'s: `beginGesture`
keeps the time under the fingers where it was, and a gesture or a burst of the
wheel is one step back. Only a window that was moved into the past stops being
live. A live window that is zoomed stays live, so its right edge stays at now
rather than the point between the fingers.

### Mouse and trackpad

The same drag moves the time for a finger and draws a box for a mouse. So a plot
has a recognizer for each, told apart by `lib/shared/ui/pointer_input.dart`; a
pencil is a finger. The waves have `plot_gestures.dart` and `stage_mouse.dart`.

- **What a long press opens, the second button opens too.** `QnContextMenu` and
  `QnListRow` do both. `QnPressable.onLongPress` and a `GestureDetector` do not:
  give the second button its own callback.
- The crosshair follows a mouse and `PointerTips` stands beside it. A mouse gets
  no bubble, and drags a pick without selecting it first.

### Maps and the helicorder

| | Touch | Mouse and trackpad |
|---|---|---|
| map: a mark; a station's menu | tap; long press | rest on it, click; second button |
| map: a box | the 框選 mode, then drag | the same, or ⇧-drag |
| map: zoom | pinch | wheel, two-finger swipe or pinch |
| helicorder: read a time; mark it | slide; tap | move; press |
| helicorder: open the analysis | double tap | double click |

[ARCHITECTURE.md § Map](ARCHITECTURE.md#map) says which of these the native map
does.

### Hardware keyboard

The keys are the desktop's, with the desktop's ids (`KeyBinding`,
`lib/core/keys/key_bindings.dart`). The user changes them in Settings ›
Shortcuts. The changes live in the engine's `keybindings` section, so a backup
carries them to the desktop and back. Esc, 0–4, `[ ]` and `{ }` are fixed.

- A new key takes a `KeyBinding`, its meaning in `lib/app/keys/key_rules.dart`,
  what it does in `window_keys.dart` beside it (for the helicorder,
  `lib/app/window/helicorder_route.dart`) and a label in
  `shortcuts_section.dart`.
- Keys do not go through the focus tree. A text field, a dialog or a page on top
  takes them all.
- P and S place at the crosshair. The other pick keys act on the pick under the
  pointer, else on the selected one.
- Esc leaves the innermost thing first: a drag, an armed pick, the selection.

## Components

`lib/shared/ui/`. Add a new one to the gallery: the overflow test and the
preview pictures draw what stands there.

| Component | Rule |
|---|---|
| `QnButton` | one height; one `primary` in a view. Without `onPressed` it needs a `reason` |
| `QnSegmented` | exclusive choices are one control. Two buttons beside each other say that both can be on |
| `QnTabs` | a strip of tabs; the host shows the panel |
| `QnMenu`, `QnMenuButton`, `QnContextMenu` | a submenu replaces the list and has a way back: there is no room beside it. An entry with a `reason` is off, so give one only while it is. An entry that unfolds a form scrolls it into sight itself, as `FilterControl` does |
| `QnPopover` | floats beside its anchor, in the page's own tree. A touch outside, Esc, the system's back and a turned screen close it, and that touch does nothing else. Opened at a point, a touch beside it closes it too, and the second button opens the menu of the new point |
| `QnModalFrame`, `QnModalHost`, `showQnModal` | one dialog at a time. The body scrolls, the actions stay |
| `StatusIcon`, `QnChip`, `QnCount`, `QnDot` | every `StatusLevel` has its own shape |
| `QnProgressBar`, `QnProgressLabel` | 3 px, in the foreground colour; never 100 % before the work is done |
| `QnSpinner` | work that has no measure. It stands still when the system asks for less motion |
| `QnPanelFrame`, `QnBar`, `QnCard`, `QnSectionHeader`, `QnSeparator`, `QnDivider` | frames and lines: a separator stands in a bar, a divider lies across a column. Only the user folds a section |
| `QnKeepScroll`, `QnOwnScroll` | a list in a tab keeps its place. What scrolls inside it is parted from it, or takes its offset over |
| `PageNote` | a few seconds of words over the foot of a page, for what no control on it says |
| `QnListRow`, `QnEmptyState` | selected is `raised` with an accent bar, pressed is only `raised`. An empty area says why and what to do |
| `QnTextField`, `QnFieldFrame`, `QnFieldNote` | an error is a line under the field, in words |
| `TimeField` | see below |

`QnPressable` is what they are built on: the touch margin, the focus ring, the
reason of a disabled control, the semantics. Use it before a `GestureDetector`.
An input whose value lives elsewhere keeps its draft with `followed_draft.dart`:
a change from outside never overwrites what somebody is typing.

`TimeField` takes what a person types: `2026-11-10 03:43:20` with or without a
zone, a bare `03:43` on the day being shown, `-10m`, `now`. While nobody edits
it, it follows the value; while someone does, nothing changes under the finger.
A time outside the data says so and offers the nearest one there is.

### Parts that several features show

They are in `lib/shared/`, beside `ui/`. Look there before building one:

- `event/`: `EventMenu`, `AutoPickButton`, the magnitude warning, the event's
  state chip and message line.
- `files/`: `DropRegion`, which takes files dragged in from another app
  ([ARCHITECTURE.md § Files of other apps](ARCHITECTURE.md#files-of-other-apps)),
  and the share sheet.
- `map/`: `QnMap`. `stations/`: the one menu of a station, an instrument or a
  channel.
- `wave/`: `WavePlot`, `TimeAxis`, `FilterControl`, `SpectroDbControl`.

### Looking at them

A debug build has a "Component gallery" button at the end of Settings › General
(`AppRoutes.gallery`): the components in both themes and all densities, and the
shell with sample content. A release build has neither the button nor the page.

To draw the same to PNG files, without a device:

```sh
PREVIEW_DIR=/some/dir tool/dev/test.sh --run-skipped --tags preview
```

It needs macOS, for its fonts, and a directory outside the repository. Look at
the pictures after a change here: a test sees an overflow, not an ugly bar.

## Icons

Use an `Icons.*` constant. Never construct an `IconData` from a guessed
codepoint: the type is valid, and the glyph is whatever that number happens
to be. The size is `context.qnDensity.icon`, and an icon without words needs a
`tooltip`, which is also what a screen reader says.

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
| Languages | `AppLanguage` in `lib/l10n/app_language.dart`, and `LOCALES` in `tool/gen/l10n/generate.py` |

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
Material's own strings do. Anything the app does not have is English.

The language is the engine's setting `general.locale`, because the engine writes
text too. While `SettingKeys.language` is absent the app follows the system, and
`LanguageSync` writes the system's language there.

`app_zh.arb` is the Simplified Chinese file. gen-l10n requires a base `zh` file
once `zh_TW` exists, and `Locale('zh', 'CN')` resolves to it. Give `MaterialApp`
`AppLanguage.locales`, not `AppLocalizations.supportedLocales`: the generated
list has that bare `zh`.

The languages of a commit message are another list: [commit.md](commit.md#語系).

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
