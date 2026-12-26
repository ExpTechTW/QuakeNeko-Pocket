/// What a row of samples becomes before it is painted.
///
/// A row is turned into triangles once, when its samples or its size change.
/// Scrolling only moves them: a live plot moves at every pixel step, and
/// building a few thousand columns per row at each of them is what a phone
/// cannot afford. Triangles, because the renderer draws one mesh in one call
/// and a list of lines in as many calls as there are lines.
library;

import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';

/// The thickness of a line between samples, and of an XY curve.
const double plotLineWidth = 1.2;

/// The margin kept at a row's top and bottom, so that a peak at the limit is
/// not cut by the row's edge: three device pixels, at most a tenth of the row.
double traceInset(double rowHeight, double dpr) =>
    math.max(0, math.min(3 / (dpr > 0 ? dpr : 1), rowHeight * 0.1));

/// Triangles in a row's own coordinates.
///
/// Dispose it when the row's samples or size change.
final class PlotMesh {
  PlotMesh._(this._parts);

  /// The quads whose corners [corners] lists, eight numbers each: top left,
  /// top right, bottom left, bottom right.
  factory PlotMesh.quads(Float32List corners) {
    final parts = <ui.Vertices>[];
    // An index has 16 bits, and a quad four corners.
    const most = 16384 * 8;
    for (var at = 0; at < corners.length; at += most) {
      final end = math.min(at + most, corners.length);
      final quads = (end - at) ~/ 8;
      final indices = Uint16List(quads * 6);
      for (var i = 0; i < quads; i++) {
        final corner = i * 4;
        indices
          ..[i * 6] = corner
          ..[i * 6 + 1] = corner + 1
          ..[i * 6 + 2] = corner + 2
          ..[i * 6 + 3] = corner + 1
          ..[i * 6 + 4] = corner + 3
          ..[i * 6 + 5] = corner + 2;
      }
      parts.add(
        ui.Vertices.raw(
          ui.VertexMode.triangles,
          Float32List.sublistView(corners, at, end),
          indices: indices,
        ),
      );
    }
    return PlotMesh._(parts);
  }

  final List<ui.Vertices> _parts;

  /// Whether there is nothing to draw.
  bool get isEmpty => _parts.isEmpty;

  /// Draws it in the colour of [paint].
  void paint(ui.Canvas canvas, ui.Paint paint) {
    for (final part in _parts) {
      canvas.drawVertices(part, ui.BlendMode.srcOver, paint);
    }
  }

  /// Frees the triangles.
  void dispose() {
    for (final part in _parts) {
      part.dispose();
    }
  }
}

/// Maps a value of a row to its height: [yMax] on [top], [yMin] on [bottom].
///
/// A row whose limits are equal draws its line in the middle.
double Function(double value) valueMap({
  required double yMin,
  required double yMax,
  required double top,
  required double bottom,
}) {
  final range = yMax - yMin;
  if (!(range > 1e-12)) return (_) => (top + bottom) / 2;
  final scale = (bottom - top) / range;
  return (value) => bottom - (value - yMin) * scale;
}

/// The corners of a column per pair of [samples] (lowest, highest), for
/// [PlotMesh.quads].
///
/// Column 0 starts at x 0 and each is [columnWidth] wide, at least one device
/// pixel, and at least a little more than one tall. A pair without numbers is
/// a hole. The columns overlap by a hair: two edges that only touch let the
/// background through where they meet inside a pixel.
Float32List columnQuads(
  Float32List samples,
  int count, {
  required double columnWidth,
  required double Function(double value) mapY,
  required double dpr,
}) {
  final pairs = math.min(count, samples.length ~/ 2);
  final out = Float32List(pairs * 8);
  final width = math.max(columnWidth, 1 / dpr) + 0.05 / dpr;
  final least = math.max(1.15 / dpr, 0.75);
  var at = 0;
  for (var i = 0; i < pairs; i++) {
    final low = samples[i * 2];
    final high = samples[i * 2 + 1];
    if (!low.isFinite || !high.isFinite) continue;
    final a = mapY(low);
    final b = mapY(high);
    var top = math.min(a, b);
    var bottom = math.max(a, b);
    if (bottom - top < least) {
      final middle = (top + bottom) / 2;
      top = middle - least / 2;
      bottom = middle + least / 2;
    }
    final x = i * columnWidth;
    out
      ..[at++] = x
      ..[at++] = top
      ..[at++] = x + width
      ..[at++] = top
      ..[at++] = x
      ..[at++] = bottom
      ..[at++] = x + width
      ..[at++] = bottom;
  }
  return at == out.length ? out : Float32List.sublistView(out, 0, at);
}

/// The corners of a line through [points] (`x, y` pairs), for
/// [PlotMesh.quads]. A pair without numbers breaks the line.
///
/// Each stretch reaches half the [width] past its ends, which closes the notch
/// where two of them meet at an angle.
Float32List lineQuads(Float32List points, double width) {
  final count = points.length ~/ 2;
  if (count < 2) return Float32List(0);
  final out = Float32List((count - 1) * 8);
  final half = width / 2;
  var at = 0;
  for (var i = 1; i < count; i++) {
    final x0 = points[i * 2 - 2];
    final y0 = points[i * 2 - 1];
    final x1 = points[i * 2];
    final y1 = points[i * 2 + 1];
    final dx = x1 - x0;
    final dy = y1 - y0;
    final length = math.sqrt(dx * dx + dy * dy);
    if (!length.isFinite) continue;
    // Along the line, and across it.
    final ax = length > 0 ? dx / length * half : half;
    final ay = length > 0 ? dy / length * half : 0.0;
    out
      ..[at++] = x0 - ax - ay
      ..[at++] = y0 - ay + ax
      ..[at++] = x1 + ax - ay
      ..[at++] = y1 + ay + ax
      ..[at++] = x0 - ax + ay
      ..[at++] = y0 - ay - ax
      ..[at++] = x1 + ax + ay
      ..[at++] = y1 + ay - ax;
  }
  return at == out.length ? out : Float32List.sublistView(out, 0, at);
}

/// What a stretch without samples looks like.
enum CoverageFill {
  /// No data there, or nobody knows.
  gap,

  /// The fetch failed.
  failed,

  /// The fetch still runs.
  loading,
}

/// A stretch of a row to fill, epoch seconds.
typedef CoverageSpan = ({double t0, double t1, CoverageFill fill});

/// Short packets cannot fill one window of a spectrogram, so its gaps closer
/// together than this are one.
const double _spectroBridgeS = 8;

/// The stretches of [row] to fill, on a plot that shows [spanS] seconds.
///
/// Held samples and the ordinary delay of a live row draw nothing. Stretches
/// of one kind with next to nothing between them are one, so that a stream of
/// single packets does not become a bar code.
List<CoverageSpan> coverageSpans(QnfrRow row, double spanS) {
  if (row.mode == QnfrMode.xy) return const [];
  final bridge = row.mode == QnfrMode.spectrogram
      ? _spectroBridgeS
      : spanS > 0
      ? math.min(0.5, spanS / 400)
      : 0.0;
  final out = <CoverageSpan>[];
  for (final span in row.coverage) {
    final fill = switch (span.state) {
      CoverageState.held || CoverageState.awaiting => null,
      CoverageState.failed => CoverageFill.failed,
      CoverageState.loading => CoverageFill.loading,
      CoverageState.empty || CoverageState.unknown => CoverageFill.gap,
    };
    if (fill == null) continue;
    final last = out.lastOrNull;
    if (last != null &&
        last.fill == fill &&
        span.t0 - last.t1 <= bridge + 1e-6) {
      out.last = (t0: last.t0, t1: math.max(last.t1, span.t1), fill: fill);
    } else {
      out.add((t0: span.t0, t1: span.t1, fill: fill));
    }
  }
  return out;
}

/// The rows of a grid of [bins] that show its band, as the top and the height
/// of a source rectangle in an image with the highest bin first.
///
/// Bin `j` is at `(j + 1) · fNyq / bins`, so a cell sits half a bin above its
/// row.
({double top, double height}) spectroSourceRows(QnfrGrid grid) {
  final nyquist = grid.fNyq > 0 ? grid.fNyq : grid.fMax;
  if (!(nyquist > 0)) return (top: 0, height: grid.bins.toDouble());
  final low = grid.fMin / nyquist;
  final high = grid.fMax / nyquist;
  return (top: (1 - high) * grid.bins + 0.5, height: (high - low) * grid.bins);
}
