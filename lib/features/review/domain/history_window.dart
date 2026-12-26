/// The window the history query opens on.
library;

/// The spans the query lists, seconds.
const List<int> historySpans = [300, 600, 1800, 3600, 7200, 21600];

/// The relative starts the query offers, seconds before now.
const List<int> historyAgo = [900, 1800, 3600, 10800, 43200, 86400];

/// The steps that nudge the start, seconds.
const List<int> historyNudges = [-3600, -600, -60, 60, 600, 3600];

/// A window the session holds: imported files, or the last fetch. Either edge
/// can be missing.
typedef HeldWindow = ({double? t0, double? t1});

/// The start and span, whole seconds, the query follows until the user changes
/// them. Each is null when nothing is held.
///
/// Files come first: a fetch then fills their gaps, so the query covers their
/// whole span, rounded outward. Without files it follows the last fetch: its
/// start, and its span only when that is a listed one, because a fetch up to
/// now ends early.
({double? start, double? span}) historyQueryBase(
  HeldWindow? files,
  HeldWindow? history,
) {
  if (_bounds(files) case (:final t0, :final t1)) {
    final start = t0.floorToDouble();
    final span = t1.ceilToDouble() - start;
    return (start: start, span: span < 1 ? 1 : span);
  }
  final from = history?.t0;
  final fetched = _bounds(history);
  final span = fetched == null ? null : (fetched.t1 - fetched.t0).round();
  return (
    start: from != null && from.isFinite ? from.floorToDouble() : null,
    span: span != null && historySpans.contains(span) ? span.toDouble() : null,
  );
}

/// The span of [t0]–[t1] as the query shows it: whole seconds, at least one.
double rangeSpan(double t0, double t1) {
  final span = (t1 - t0).roundToDouble();
  return span < 1 ? 1 : span;
}

/// [epoch] on the ten seconds before it, so that a start "15 minutes ago" is a
/// clean stamp.
double tenSeconds(double epoch) => (epoch / 10).floorToDouble() * 10;

({double t0, double t1})? _bounds(HeldWindow? window) => switch (window) {
  (:final t0?, :final t1?) when t0.isFinite && t1.isFinite && t1 > t0 => (
    t0: t0,
    t1: t1,
  ),
  _ => null,
};
