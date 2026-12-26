/// What a key on a hardware keyboard means, as on the desktop.
///
/// Pure rules. `WindowKeys` listens to the keyboard and carries them out. The
/// phone has no editor for them, so these are the desktop's defaults.
library;

import 'package:flutter/services.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

/// One key with its modifiers. [mod] is ⌘ or Ctrl.
final class KeyStroke {
  /// [key] is what the key types, or the name of one that types nothing.
  const KeyStroke(
    this.key, {
    this.mod = false,
    this.shift = false,
    this.alt = false,
  });

  /// The stroke of [event] while [keyboard] holds its modifiers. Null for a
  /// key the rules have no name for, a modifier on its own among them.
  static KeyStroke? of(KeyEvent event, HardwareKeyboard keyboard) {
    final mod = keyboard.isMetaPressed || keyboard.isControlPressed;
    final alt = keyboard.isAltPressed;
    final named = _named[event.logicalKey];
    // With ⌘ or ⌥ held, what the key types is not the key that was pressed.
    final typed = mod || alt ? event.logicalKey.keyLabel : event.character;
    final key = named ?? (typed?.length == 1 ? typed!.toLowerCase() : null);
    if (key == null) return null;
    return KeyStroke(key, mod: mod, shift: keyboard.isShiftPressed, alt: alt);
  }

  static final Map<LogicalKeyboardKey, String> _named = {
    LogicalKeyboardKey.escape: 'Escape',
    LogicalKeyboardKey.arrowLeft: 'ArrowLeft',
    LogicalKeyboardKey.arrowRight: 'ArrowRight',
    LogicalKeyboardKey.arrowUp: 'ArrowUp',
    LogicalKeyboardKey.arrowDown: 'ArrowDown',
    LogicalKeyboardKey.backspace: 'Backspace',
    LogicalKeyboardKey.delete: 'Delete',
    LogicalKeyboardKey.end: 'End',
  };

  /// A letter in lower case, another character as typed, or a name.
  final String key;

  /// ⌘ or Ctrl is held.
  final bool mod;

  /// Shift is held.
  final bool shift;

  /// ⌥ or Alt is held.
  final bool alt;

  bool get _plain => !mod && !alt;
}

/// A key that means the same whatever pane is active.
enum WindowKey {
  /// Takes back the last edit of the desk.
  undo,

  /// Does it again.
  redo,

  /// Saves the event.
  save,

  /// Starts a new event on the desk.
  newEvent,

  /// Goes to the 跳到時間 field.
  goTo,

  /// Opens the settings.
  settings,

  /// Leaves the innermost thing that is going on.
  escape,
}

/// The global key [stroke] is, or null when a pane may have it.
WindowKey? windowKeyOf(KeyStroke stroke) {
  if (stroke.key == 'Escape') return WindowKey.escape;
  if (!stroke.mod || stroke.alt) return null;
  return switch ((stroke.key, stroke.shift)) {
    ('z', false) => WindowKey.undo,
    ('z', true) || ('y', false) => WindowKey.redo,
    ('s', false) => WindowKey.save,
    ('n', false) => WindowKey.newEvent,
    ('g', false) => WindowKey.goTo,
    (',', false) => WindowKey.settings,
    _ => null,
  };
}

/// What a key means to the wave pane.
sealed class WaveKey {
  const WaveKey();
}

/// Moves the time window by [fraction] of its span.
final class PanKey extends WaveKey {
  /// Negative is back in time.
  const PanKey(this.fraction);

  /// Of the span.
  final double fraction;
}

/// Makes the span [factor] times as long.
final class ZoomKey extends WaveKey {
  /// Below 1 is closer.
  const ZoomKey(this.factor);

  /// Of the span.
  final double factor;
}

/// A key without anything to say beside its name.
enum WaveKeyCommand {
  /// To the time window before this one.
  back,

  /// To now.
  live,

  /// The filter off, or the last one on.
  filter,

  /// Deletes the selected pick.
  delete,

  /// Puts the selected pick into the event.
  associate,

  /// Takes it out of the event.
  unassociate,

  /// Selects every row.
  selectAll,
}

/// One of the keys of [WaveKeyCommand].
final class CommandKey extends WaveKey {
  /// The key of [command].
  const CommandKey(this.command);

  /// What it does.
  final WaveKeyCommand command;
}

/// Shows the rows as [kind].
final class ViewKey extends WaveKey {
  /// The key of [kind].
  const ViewKey(this.kind);

  /// How the rows are drawn.
  final RowKind kind;
}

/// Places a pick at the crosshair.
final class PlaceKey extends WaveKey {
  /// The key of [phase].
  const PlaceKey(this.phase);

  /// Its phase.
  final PickPhase phase;
}

/// Gives the selected pick a first motion.
final class PolarityKey extends WaveKey {
  /// The key of [polarity].
  const PolarityKey(this.polarity);

  /// Up, down or unknown.
  final Polarity polarity;
}

/// Gives the selected pick a weight.
final class WeightKey extends WaveKey {
  /// 0 to 4.
  const WeightKey(this.weight);

  /// 0 is full weight, 4 none.
  final int weight;
}

/// Moves the selected pick by [seconds].
final class NudgeKey extends WaveKey {
  /// Negative is earlier.
  const NudgeKey(this.seconds);

  /// How far.
  final double seconds;
}

/// Moves the row selection by [step] rows.
final class SelectKey extends WaveKey {
  /// -1 is the row above.
  const SelectKey(this.step);

  /// -1 or 1.
  final int step;
}

/// What [stroke] means to the wave pane, or null when it has no use for it.
WaveKey? waveKeyOf(KeyStroke stroke) {
  if (stroke.mod) {
    return stroke.key == 'a' && !stroke.shift && !stroke.alt
        ? const CommandKey(WaveKeyCommand.selectAll)
        : null;
  }
  if (!stroke._plain) return null;
  // A named key counts Shift; a letter does not, and any other character has
  // it in what it types.
  if (stroke.shift && stroke.key.length > 1) return null;
  return switch (stroke.key) {
    'ArrowLeft' => const PanKey(-0.2),
    'ArrowRight' => const PanKey(0.2),
    '=' || '+' => const ZoomKey(0.5),
    '-' || '_' => const ZoomKey(2),
    'Backspace' => const CommandKey(WaveKeyCommand.back),
    'End' => const CommandKey(WaveKeyCommand.live),
    'ArrowUp' => const SelectKey(-1),
    'ArrowDown' => const SelectKey(1),
    'w' || ',' => const ViewKey(RowKind.wave),
    '.' => const ViewKey(RowKind.spectra),
    'g' || '/' => const ViewKey(RowKind.spectrogram),
    'o' || ';' => const ViewKey(RowKind.particleMotion),
    'f' => const CommandKey(WaveKeyCommand.filter),
    'p' => const PlaceKey(PickPhase.p),
    's' => const PlaceKey(PickPhase.s),
    'a' => const CommandKey(WaveKeyCommand.associate),
    'u' => const CommandKey(WaveKeyCommand.unassociate),
    'c' => const PolarityKey(Polarity.up),
    'd' => const PolarityKey(Polarity.down),
    'n' => const PolarityKey(Polarity.unknown),
    'x' || 'Delete' => const CommandKey(WaveKeyCommand.delete),
    '[' => const NudgeKey(-0.05),
    ']' => const NudgeKey(0.05),
    '{' => const NudgeKey(-0.2),
    '}' => const NudgeKey(0.2),
    '0' || '1' || '2' || '3' || '4' => WeightKey(int.parse(stroke.key)),
    _ => null,
  };
}

/// What a key means to the helicorder.
enum HelicorderKey {
  /// Earlier.
  earlier,

  /// Later.
  later,

  /// To now.
  now,
}

/// What [stroke] means to the helicorder, or null when it has no use for it.
HelicorderKey? helicorderKeyOf(KeyStroke stroke) {
  if (!stroke._plain || stroke.shift) return null;
  return switch (stroke.key) {
    'ArrowLeft' => HelicorderKey.earlier,
    'ArrowRight' => HelicorderKey.later,
    'End' => HelicorderKey.now,
    _ => null,
  };
}
