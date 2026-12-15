/// The time span a viewport follows.
///
/// Serialized with a `kind` tag, the same way `qn_engine::TimeWindow` is.
library;

/// Shortest span a gesture may land on, in seconds.
const double minSpanS = 0.5;

/// Longest span, two days, in seconds.
const double maxSpanS = 172800;

/// Clamps [spanS] into `[minSpanS, maxSpanS]`.
///
/// NaN becomes [minSpanS]. [LiveWindow] does not call this; the gesture that
/// changes the span does.
double clampSpan(num spanS) {
  final span = spanS.toDouble();
  if (span.isNaN || span < minSpanS) return minSpanS;
  if (span > maxSpanS) return maxSpanS;
  return span;
}

/// Live or fixed. The engine rejects a live span that is not finite and `> 0`.
sealed class TimeWindow {
  const TimeWindow();

  /// Tagged object (`live` / `fixed`).
  Map<String, Object?> toJson();
}

/// `[now - spanS, now]`. [spanS] is not clamped here.
final class LiveWindow extends TimeWindow {
  /// [spanS] is seconds and stays put as the clock moves.
  const LiveWindow(this.spanS);

  /// Window length in seconds.
  final double spanS;

  @override
  Map<String, Object?> toJson() => {'kind': 'live', 'span_s': spanS};

  @override
  bool operator ==(Object other) => other is LiveWindow && other.spanS == spanS;

  @override
  int get hashCode => Object.hash(LiveWindow, spanS);
}

/// `[t0, t1]` in UTC epoch seconds.
final class FixedWindow extends TimeWindow {
  /// [t0] and [t1] are UTC epoch seconds. The engine shifts a window that
  /// would end after now, keeping its span.
  const FixedWindow(this.t0, this.t1);

  /// Inclusive start, UTC epoch seconds.
  final double t0;

  /// End, UTC epoch seconds.
  final double t1;

  @override
  Map<String, Object?> toJson() => {'kind': 'fixed', 't0': t0, 't1': t1};

  @override
  bool operator ==(Object other) =>
      other is FixedWindow && other.t0 == t0 && other.t1 == t1;

  @override
  int get hashCode => Object.hash(FixedWindow, t0, t1);
}
