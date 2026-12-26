/// The stretch of time a plot shows, and where a time is on it.
library;

/// The left edge of a plot in epoch seconds, and how many seconds it shows.
///
/// Pure Dart, so that the rules of a feature can speak of it.
final class PlotEdges {
  /// [span] seconds from [left].
  const PlotEdges(this.left, this.span);

  /// `[t0, t1]`.
  const PlotEdges.between(double t0, double t1) : left = t0, span = t1 - t0;

  /// Nothing to show yet.
  static const PlotEdges none = PlotEdges(0, 0);

  /// Epoch seconds of the left edge.
  final double left;

  /// Seconds across the plot.
  final double span;

  /// Epoch seconds of the right edge.
  double get right => left + span;

  /// Whether a time has a place on it.
  bool get isValid => span > 0 && left.isFinite && span.isFinite;

  /// Where [t] is on a plot [width] wide.
  double xOf(double t, double width) => (t - left) / span * width;

  /// The time at [x] on a plot [width] wide.
  double timeAt(double x, double width) => left + x / width * span;

  /// The left edge moved to the nearest whole one of [devicePx] pixels.
  ///
  /// Everything cached then keeps one sub-pixel phase and moves rigidly while
  /// the plot scrolls, instead of changing width by a pixel from paint to
  /// paint. Two paints of the same snapped edges are the same picture, so a
  /// live plot repaints only when it has moved a whole pixel.
  PlotEdges snapped(double devicePx) {
    if (!isValid || !(devicePx > 0)) return this;
    final perPixel = span / devicePx;
    return PlotEdges((left / perPixel).roundToDouble() * perPixel, span);
  }

  @override
  bool operator ==(Object other) =>
      other is PlotEdges && other.left == left && other.span == span;

  @override
  int get hashCode => Object.hash(left, span);

  @override
  String toString() => 'PlotEdges($left, $span)';
}
