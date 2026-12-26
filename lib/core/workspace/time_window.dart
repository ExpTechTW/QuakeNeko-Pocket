/// The wave pane's time window, and the arithmetic of moving through time.
///
/// Every edge is an epoch second. `now` always comes in as an argument: which
/// clock it is (the engine's, for live data) is not this file's decision.
library;

import 'dart:math' as math;

/// The windows `back` can return to.
const int historyMax = 50;

/// Shortest window, seconds.
const double minSpanS = 0.5;

/// Longest window, seconds.
const double maxSpanS = 2 * 86400;

/// Shortest box zoom, seconds.
const double boxMinS = 0.5;

/// Narrowest box zoom, logical pixels.
const double boxMinPx = 4;

/// The window a new live window starts with.
const double defaultLiveSpanS = 600;

/// What the user may choose the live window to start with.
const List<double> startupSpanPresets = [
  60,
  180,
  300,
  600,
  900,
  1800,
  3600,
  7200,
];

/// The spans of the toolbar's span menu.
const List<double> spanPresets = [
  10,
  30,
  60,
  120,
  300,
  600,
  1800,
  3600,
  7200,
  21600,
];

/// How far the pan buttons move, as a fraction of the window.
const double panStep = 0.2;

/// How much the zoom buttons change the span.
const double zoomStep = 2;

/// Window changes closer together than this are one gesture, and one entry in
/// the history: a finger that lands beside the first one restarts the gesture
/// without the user having let go of the plot.
const Duration gestureGap = Duration(milliseconds: 400);

/// A window that follows now, or one that stays where it is.
sealed class TimeWindow {
  const TimeWindow();

  /// Length in seconds.
  double get span;

  /// The edges; a live window ends at [now].
  ({double t0, double t1}) edges(double now);

  /// The shape the engine's viewport command reads.
  Map<String, Object?> toJson();
}

/// Follows now.
final class LiveWindow extends TimeWindow {
  /// The last [span] seconds.
  const LiveWindow(this.span);

  @override
  final double span;

  @override
  ({double t0, double t1}) edges(double now) => (t0: now - span, t1: now);

  @override
  Map<String, Object?> toJson() => {'kind': 'live', 'span_s': span};

  @override
  bool operator ==(Object other) => other is LiveWindow && other.span == span;

  @override
  int get hashCode => Object.hash(LiveWindow, span);

  @override
  String toString() => 'LiveWindow($span)';
}

/// Stays at `[t0, t1]`.
final class FixedWindow extends TimeWindow {
  /// From [t0] to [t1], epoch seconds.
  const FixedWindow(this.t0, this.t1);

  /// A window that would end after [now] is moved back so it ends there: there
  /// is nothing to show in the future, and an empty right edge looks like an
  /// outage.
  factory FixedWindow.endingBy(double t0, double t1, double now) =>
      now.isFinite && t1 > now
      ? FixedWindow(t0 - (t1 - now), now)
      : FixedWindow(t0, t1);

  /// Left edge, epoch seconds.
  final double t0;

  /// Right edge, epoch seconds.
  final double t1;

  @override
  double get span => t1 - t0;

  @override
  ({double t0, double t1}) edges(double now) => (t0: t0, t1: t1);

  @override
  Map<String, Object?> toJson() => {'kind': 'fixed', 't0': t0, 't1': t1};

  @override
  bool operator ==(Object other) =>
      other is FixedWindow && other.t0 == t0 && other.t1 == t1;

  @override
  int get hashCode => Object.hash(FixedWindow, t0, t1);

  @override
  String toString() => 'FixedWindow($t0, $t1)';
}

/// [span] within the limits; the default span when it is not a number.
double clampSpan(double span) =>
    span.isFinite ? span.clamp(minSpanS, maxSpanS) : defaultLiveSpanS;

/// The index in [spanPresets] of [span], within half a percent, or null.
///
/// Zooming by two and back leaves rounding behind; the menu still ticks the
/// preset the user came back to.
int? spanPresetIndex(double span) {
  if (!span.isFinite || span <= 0) return null;
  for (var i = 0; i < spanPresets.length; i += 1) {
    if ((span - spanPresets[i]).abs() <= spanPresets[i] * 0.005) return i;
  }
  return null;
}

/// The unit a span reads best in.
enum SpanUnit {
  /// Hours.
  hours,

  /// Minutes.
  minutes,

  /// Seconds.
  seconds,
}

/// This close to a whole number of the unit, a span is shown as that number.
const double _closeToWhole = 0.05;

/// The visible length [span] as a figure and its unit: hours from about one
/// hour up, then minutes, then seconds. The caller supplies the words.
(String, SpanUnit) spanFigure(double span) {
  final value = span.isFinite ? span.abs() : 0.0;
  if (value >= 3600 * (1 - _closeToWhole)) {
    return (_spanCount(value / 3600), SpanUnit.hours);
  }
  if (value >= 60 * (1 - _closeToWhole)) {
    return (_spanCount(value / 60), SpanUnit.minutes);
  }
  return (_spanCount(value), SpanUnit.seconds);
}

String _spanCount(double value) {
  final nearest = value.round();
  if ((value - nearest).abs() <= _closeToWhole) return '$nearest';
  // Rounded before printing: 0.95 prints as 0.9, being a hair under itself.
  final text = ((value * 10).round() / 10).toStringAsFixed(1);
  return text.endsWith('.0') ? text.substring(0, text.length - 2) : text;
}

/// The range a box drag zooms to, or null when the drag was too small to be a
/// box: it has to cover half a second and four pixels, so that a tap that
/// slipped does not zoom.
///
/// Times and positions may come in either order.
({double t0, double t1})? boxZoomRange({
  required double startTime,
  required double endTime,
  required double startX,
  required double endX,
}) {
  if (!startTime.isFinite ||
      !endTime.isFinite ||
      !((endX - startX).abs() >= boxMinPx) ||
      !((endTime - startTime).abs() >= boxMinS)) {
    return null;
  }
  return (t0: math.min(startTime, endTime), t1: math.max(startTime, endTime));
}
