/// What the settings page and the toolbars send when the user changes a
/// setting: only the fields that change something, brought into range first.
///
/// Each function takes the section as the engine sent it and as the user wants
/// it, and gives the patch of the `set` command, or null when there is nothing
/// to send. A command that changes nothing would still wake every window.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/spectro.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'prefs.freezed.dart';

/// Shortest span the waves show, seconds.
const double minStartupSpanS = 0.5;

/// Longest `startup_span_s` the engine accepts, seconds.
const double maxStartupSpanS = 86400;

/// Shortest fixed row height, logical pixels.
const int minRowHeightPx = 48;

/// Tallest fixed row height, logical pixels.
const int maxRowHeightPx = 360;

const DeepCollectionEquality _deep = DeepCollectionEquality();

/// The fields of [next] that differ from [current], or null when none does.
JsonMap? changedFields(JsonMap current, JsonMap next) {
  final changed = {
    for (final entry in next.entries)
      if (!_deep.equals(entry.value, current[entry.key]))
        entry.key: entry.value,
  };
  return changed.isEmpty ? null : changed;
}

/// [next] with its values in range; one that is not a number, or a colour range
/// that is not one, stays as it is in [current].
DisplaySettings normalizeDisplay(
  DisplaySettings current,
  DisplaySettings next,
) => next.copyWith(
  rowHeightPx: next.rowHeightPx?.clamp(minRowHeightPx, maxRowHeightPx),
  startupSpanS: next.startupSpanS.isFinite
      ? next.startupSpanS.clamp(minStartupSpanS, maxStartupSpanS)
      : current.startupSpanS,
  spectroDb: next.spectroDb.normalized(fallback: current.spectroDb),
  spectroWindowS: normalizeSpectroWindowS(
    next.spectroWindowS,
    fallback: current.spectroWindowS,
  ),
);

/// The `display` patch from [current] to [next].
JsonMap? displayPatch(DisplaySettings current, DisplaySettings next) =>
    changedFields(current.toJson(), normalizeDisplay(current, next).toJson());

/// The per-channel overrides by the app's channel keys.
@wireModel
abstract class ChannelOverrides with _$ChannelOverrides {
  /// Both are keyed by `Nslc.key`.
  const factory ChannelOverrides({
    @Default(<String, SpectroDbRange>{}) Map<String, SpectroDbRange> spectroDb,
    @Default(<String, double>{}) Map<String, double> spectroWindowS,
  }) = _ChannelOverrides;
}

final Expando<ChannelOverrides> _overrides = Expando();

/// [channels] keyed as rows key channels: the store writes `NET.STA.--.CHA` for
/// an empty location, a row `NET.STA..CHA`. The same map gives the same object.
ChannelOverrides channelOverridesOf(Map<String, ChannelPrefs> channels) =>
    _overrides[channels] ??= ChannelOverrides(
      spectroDb: Map.unmodifiable({
        for (final MapEntry(:key, :value) in channels.entries)
          ?normalizeNslcKey(key): ?value.spectroDb,
      }),
      spectroWindowS: Map.unmodifiable({
        for (final MapEntry(:key, :value) in channels.entries)
          ?normalizeNslcKey(key): ?value.spectroWindowS,
      }),
    );

/// The change of channel [nslc]'s overrides that is worth sending, or null when
/// none is.
///
/// A new value is completed from the channel's own override, else from the
/// global one. Clearing an override that is not set changes nothing.
ConfigCommand? channelPrefsCommand(
  ConfigView view,
  String nslc, {
  Change<SpectroDbRange>? spectroDb,
  Change<double>? spectroWindowS,
}) {
  final key = normalizeNslcKey(nslc);
  if (key == null) return null;
  final overrides = channelOverridesOf(view.channelPrefs);
  final heldDb = overrides.spectroDb[key];
  final heldWindow = overrides.spectroWindowS[key];
  final db = _change(
    spectroDb,
    held: heldDb,
    normalize: (value) =>
        value.normalized(fallback: heldDb ?? view.display.spectroDb),
  );
  final window = _change(
    spectroWindowS,
    held: heldWindow,
    normalize: (value) => normalizeSpectroWindowS(
      value,
      fallback: heldWindow ?? view.display.spectroWindowS,
    ),
  );
  if (db == null && window == null) return null;
  return ConfigCommand.channelPrefsSet(
    nslc,
    spectroDb: db,
    spectroWindowS: window,
  );
}

Change<T>? _change<T extends Object>(
  Change<T>? change, {
  required T? held,
  required T Function(T value) normalize,
}) {
  if (change == null) return null;
  final wanted = change.value;
  final next = wanted == null ? null : normalize(wanted);
  if (next == held) return null;
  return next == null ? const Change.clear() : Change.set(next);
}
