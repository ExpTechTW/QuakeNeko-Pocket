/// What a key on a hardware keyboard means, as on the desktop.
///
/// Pure rules. `WindowKeys` listens to the keyboard and carries them out; which
/// key is which shortcut, the user's changes among them, is `KeyBinding`'s.
library;

import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/keys/key_bindings.dart';
import 'package:quakeneko_pocket/core/keys/key_stroke.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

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

  /// Opens the settings at the shortcuts.
  shortcuts,

  /// Leaves the innermost thing that is going on.
  escape,
}

const Map<KeyBinding, WindowKey> _windowKeys = {
  KeyBinding.undo: WindowKey.undo,
  KeyBinding.redo: WindowKey.redo,
  KeyBinding.save: WindowKey.save,
  KeyBinding.newEvent: WindowKey.newEvent,
  KeyBinding.goTo: WindowKey.goTo,
  KeyBinding.settings: WindowKey.settings,
  KeyBinding.shortcuts: WindowKey.shortcuts,
};

/// The global key [stroke] is under [overrides], or null when a pane may have
/// it.
WindowKey? windowKeyOf(
  KeyStroke stroke, [
  KeyOverrides overrides = KeyOverrides.none,
]) => stroke.key == 'Escape'
    ? WindowKey.escape
    : _meaning(_windowKeys, stroke, overrides);

/// What [stroke] means in [keys]: the first shortcut it matches.
T? _meaning<T>(
  Map<KeyBinding, T> keys,
  KeyStroke stroke,
  KeyOverrides overrides,
) {
  for (final MapEntry(key: binding, value: meaning) in keys.entries) {
    if (binding.matches(stroke, overrides)) return meaning;
  }
  return null;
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

const Map<KeyBinding, WaveKey> _waveKeys = {
  KeyBinding.selectAll: CommandKey(WaveKeyCommand.selectAll),
  KeyBinding.panLeft: PanKey(-0.2),
  KeyBinding.panRight: PanKey(0.2),
  KeyBinding.zoomIn: ZoomKey(0.5),
  KeyBinding.zoomOut: ZoomKey(2),
  KeyBinding.back: CommandKey(WaveKeyCommand.back),
  KeyBinding.live: CommandKey(WaveKeyCommand.live),
  KeyBinding.selectUp: SelectKey(-1),
  KeyBinding.selectDown: SelectKey(1),
  KeyBinding.viewWave: ViewKey(RowKind.wave),
  KeyBinding.viewSpectra: ViewKey(RowKind.spectra),
  KeyBinding.viewSpectrogram: ViewKey(RowKind.spectrogram),
  KeyBinding.viewParticle: ViewKey(RowKind.particleMotion),
  KeyBinding.filter: CommandKey(WaveKeyCommand.filter),
  KeyBinding.pickP: PlaceKey(PickPhase.p),
  KeyBinding.pickS: PlaceKey(PickPhase.s),
  KeyBinding.associate: CommandKey(WaveKeyCommand.associate),
  KeyBinding.unassociate: CommandKey(WaveKeyCommand.unassociate),
  KeyBinding.polarityUp: PolarityKey(Polarity.up),
  KeyBinding.polarityDown: PolarityKey(Polarity.down),
  KeyBinding.polarityUnknown: PolarityKey(Polarity.unknown),
  KeyBinding.delete: CommandKey(WaveKeyCommand.delete),
};

/// What [stroke] means to the wave pane under [overrides], or null when it has
/// no use for it.
WaveKey? waveKeyOf(
  KeyStroke stroke, [
  KeyOverrides overrides = KeyOverrides.none,
]) {
  final bound = _meaning(_waveKeys, stroke, overrides);
  if (bound != null || !stroke.plain) return bound;
  // The keys nobody can change, on the desktop either.
  return switch (stroke.key) {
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

const Map<KeyBinding, HelicorderKey> _helicorderKeys = {
  KeyBinding.helicorderEarlier: HelicorderKey.earlier,
  KeyBinding.helicorderLater: HelicorderKey.later,
  KeyBinding.helicorderNow: HelicorderKey.now,
};

/// What [stroke] means to the helicorder under [overrides], or null when it has
/// no use for it.
HelicorderKey? helicorderKeyOf(
  KeyStroke stroke, [
  KeyOverrides overrides = KeyOverrides.none,
]) => _meaning(_helicorderKeys, stroke, overrides);
