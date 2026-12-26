/// What the app sends when the user changes a setting: only the fields that
/// change something, brought into range first.
///
/// The settings belong to the engine. These functions work on the section as
/// the engine sent it and return the patch for its `set` command, or null when
/// there is nothing to send: a command that changes nothing still wakes every
/// window.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/workspace/nslc_key.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';

/// A section or a patch of one, in the engine's snake_case.
typedef Fields = Map<String, Object?>;

/// Longest startup span the engine stores.
const double maxStartupSpanS = 86400;

/// Shortest and tallest fixed row height, logical pixels.
const double minRowHeight = 48;

/// See [minRowHeight].
const double maxRowHeight = 360;

/// How far the colour scale of a spectrogram may reach, decibels either side
/// of zero.
const double spectroDbLimit = 240;

/// The colour scale of a spectrogram that has none of its own.
const SpectroDb defaultSpectroDb = (manual: false, min: 0, max: 100);

/// The window of a spectrogram that has none of its own, seconds.
const double defaultSpectroWindowS = 5;

/// The colour scale of a spectrogram: the channel's own range, or fixed bounds.
typedef SpectroDb = ({bool manual, double min, double max});

/// A finite [value] as a whole number of pixels in range.
double clampRowHeight(double value) =>
    value.roundToDouble().clamp(minRowHeight, maxRowHeight);

double? _finite(Object? value) =>
    value is num && value.isFinite ? value.toDouble() : null;

/// Reads a colour scale, taking what is missing or broken from [fallback]. Both
/// bounds fall back together when they would not leave a range.
SpectroDb normalizeSpectroDb(
  Object? value, [
  SpectroDb fallback = defaultSpectroDb,
]) {
  if (value is! Map) return fallback;
  final manual = switch (value['mode']) {
    'manual' => true,
    'auto' => false,
    _ => fallback.manual,
  };
  double bound(String key, double otherwise) =>
      _finite(value[key])?.clamp(-spectroDbLimit, spectroDbLimit) ?? otherwise;
  final min = bound('min', fallback.min);
  final max = bound('max', fallback.max);
  return max > min
      ? (manual: manual, min: min, max: max)
      : (manual: manual, min: fallback.min, max: fallback.max);
}

/// [db] in the engine's shape.
Fields spectroDbJson(SpectroDb db) => {
  'mode': db.manual ? 'manual' : 'auto',
  'min': db.min,
  'max': db.max,
};

/// A spectrogram window in seconds: 0.25 to 64, to two decimals.
double normalizeSpectroWindowS(
  Object? value, [
  double fallback = defaultSpectroWindowS,
]) {
  final seconds = _finite(value);
  if (seconds == null || seconds <= 0) return fallback;
  return (seconds.clamp(0.25, 64.0) * 100).roundToDouble() / 100;
}

/// The fields of [patch] that differ from [current], or null when none does.
/// For the `general`, `map` and `locate` sections, which need no clamping.
Fields? changedFields(Fields current, Fields patch) {
  final out = {
    for (final MapEntry(:key, :value) in patch.entries)
      if (value != current[key]) key: value,
  };
  return out.isEmpty ? null : out;
}

/// The change to the `display` section: the row height, the startup span and
/// the spectrogram's fields in range, the rest as given.
Fields? displayPatch(Fields current, Fields patch) {
  final out = <String, Object?>{};
  for (final MapEntry(:key, :value) in patch.entries) {
    switch (key) {
      case 'row_height_px':
        // Null fits the rows to the pane.
        final height = _finite(value);
        if (value != null && height == null) continue;
        final next = height == null ? null : clampRowHeight(height);
        if (next != current[key]) out[key] = next;
      case 'startup_span_s':
        final span = _finite(value);
        if (span == null) continue;
        final next = math.min(maxStartupSpanS, clampSpan(span));
        if (next != current[key]) out[key] = next;
      case 'spectro_db':
        final held = normalizeSpectroDb(current[key]);
        final next = normalizeSpectroDb(value, held);
        if (next != held) out[key] = spectroDbJson(next);
      case 'spectro_window_s':
        final held = normalizeSpectroWindowS(current[key]);
        final next = normalizeSpectroWindowS(value, held);
        if (next != held) out[key] = next;
      default:
        if (value != null && value != current[key]) out[key] = value;
    }
  }
  return out.isEmpty ? null : out;
}

/// What one channel overrides; a null field uses the global setting.
typedef ChannelPrefs = ({SpectroDb? db, double? windowS});

/// The `channel_prefs` section by the page's channel keys. The store writes an
/// empty location as `--`; the rows do not.
Map<String, ChannelPrefs> channelPrefsByKey(Fields channels) {
  final out = <String, ChannelPrefs>{};
  for (final MapEntry(:key, :value) in channels.entries) {
    final page = canonicalNslcKey(key);
    if (page == null || value is! Map) continue;
    final db = value['spectro_db'];
    final windowS = value['spectro_window_s'];
    out[page] = (
      db: db is Map ? normalizeSpectroDb(db) : null,
      windowS: windowS is num ? normalizeSpectroWindowS(windowS) : null,
    );
  }
  return out;
}

/// The change to one channel's overrides, where a null field clears it.
///
/// Values are read against the channel's own override, else the global one:
/// switching a channel to its automatic scale keeps the bounds it had.
Fields? channelPrefsPatch({
  required Fields display,
  required Fields channelPrefs,
  required String nslc,
  required Fields change,
}) {
  final key = canonicalNslcKey(nslc);
  if (key == null) return null;
  final held = channelPrefsByKey(channelPrefs)[key];
  final out = <String, Object?>{};
  if (change.containsKey('spectro_db')) {
    final wanted = change['spectro_db'];
    if (wanted == null) {
      if (held?.db != null) out['spectro_db'] = null;
    } else {
      final next = normalizeSpectroDb(
        wanted,
        held?.db ?? normalizeSpectroDb(display['spectro_db']),
      );
      if (next != held?.db) out['spectro_db'] = spectroDbJson(next);
    }
  }
  if (change.containsKey('spectro_window_s')) {
    final wanted = change['spectro_window_s'];
    if (wanted == null) {
      if (held?.windowS != null) out['spectro_window_s'] = null;
    } else {
      final next = normalizeSpectroWindowS(
        wanted,
        held?.windowS ?? normalizeSpectroWindowS(display['spectro_window_s']),
      );
      if (next != held?.windowS) out['spectro_window_s'] = next;
    }
  }
  return out.isEmpty ? null : out;
}
