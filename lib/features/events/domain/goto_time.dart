/// Where 跳到時間 may go, and where it starts.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';

/// The span of the loaded waveforms.
typedef LoadedRange = ({double t0, double t1});

/// What is loaded: the open files, else a finished history fetch; null without
/// either.
LoadedRange? loadedRangeOf(MseedLoadedView? mseed, HistoryView? history) {
  if (mseed != null && mseed.t0.isFinite && mseed.t1.isFinite) {
    if (mseed.t1 > mseed.t0) return (t0: mseed.t0, t1: mseed.t1);
  }
  if (history == null || history.state != HistoryState.ready) return null;
  final (t0, t1) = (history.t0, history.t1);
  return t0 != null && t1 != null && t1 > t0 ? (t0: t0, t1: t1) : null;
}

/// The time the field starts on: the middle of what the waves show, else of
/// what is loaded, else [now]. Inside the loaded data, and never later than
/// now without any.
double? gotoStart(
  TimeWindow window, {
  required LoadedRange? loaded,
  required double now,
}) {
  final start = switch (window) {
    FixedWindow(:final t0, :final t1) => (t0 + t1) / 2,
    LiveWindow() => loaded == null ? now : (loaded.t0 + loaded.t1) / 2,
  };
  final within = loaded == null
      ? math.min(start, now)
      : math.min(math.max(start, loaded.t0), loaded.t1);
  return within.isFinite ? within : null;
}
