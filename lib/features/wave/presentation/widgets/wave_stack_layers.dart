/// Cached geometry for one column stack.
///
/// Built when the frame, the plot size, or the window mode changes. A live
/// vsync does not build another one: the painter translates these coordinates
/// by [snapShiftPx]. Column x is in that anchor space, where the anchor
/// instant (live: [QnfrFrame.now], fixed: the right edge) sits on the right
/// edge of the plot.
library;

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_geometry.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_stack_style.dart';

/// Logical pixels reserved at the bottom for tick lines and labels.
const double _axisBand = 22;

/// How many tick-label painters [WaveTickLabelCache] keeps.
const int _tickLabelCacheLimit = 64;

double _resolveDpr(double dpr) {
  if (dpr.isFinite && dpr > 0) {
    return dpr;
  }
  return 1;
}

bool _sameFixed(double? a, double? b) {
  if (a == null || b == null) {
    return a == null && b == null;
  }
  return a == b;
}

/// Tick-label painters keyed by the label string.
///
/// A live scroll reuses the painters. The cache is cleared when the text
/// style or the text scale changes, when inserting the next label would pass
/// [_tickLabelCacheLimit], and when the view is disposed.
final class WaveTickLabelCache {
  final Map<String, TextPainter> _painters = {};
  TextStyle? _style;
  TextScaler? _scaler;

  /// The painter for [label], or null when it was not prepared.
  TextPainter? painterFor(String label) => _painters[label];

  /// Drops every painter when [style] or [textScaler] is not the one laid out.
  void adopt(TextStyle style, TextScaler textScaler) {
    if (_style == style && _scaler == textScaler) {
      return;
    }
    clear();
    _style = style;
    _scaler = textScaler;
  }

  /// Lays out any [labels] that are not already cached.
  void prepare({
    required Iterable<String> labels,
    required TextStyle style,
    required TextScaler textScaler,
  }) {
    adopt(style, textScaler);
    final needed = <String>{};
    for (final label in labels) {
      if (label.isNotEmpty) {
        needed.add(label);
      }
    }
    var missing = 0;
    for (final label in needed) {
      if (!_painters.containsKey(label)) {
        missing++;
      }
    }
    if (missing > 0 && _painters.length + missing > _tickLabelCacheLimit) {
      clear();
      _style = style;
      _scaler = textScaler;
    }
    for (final label in needed) {
      if (_painters.containsKey(label)) {
        continue;
      }
      final painter = TextPainter(
        text: TextSpan(text: label, style: style),
        textDirection: TextDirection.ltr,
        textScaler: textScaler,
        maxLines: 1,
      );
      try {
        painter.layout();
      } on Object {
        painter.dispose();
        rethrow;
      }
      _painters[label] = painter;
    }
  }

  /// Disposes every painter. Safe to call more than once.
  void clear() {
    for (final painter in _painters.values) {
      painter.dispose();
    }
    _painters.clear();
  }
}

/// One coverage span in anchor coordinates.
final class WaveCoverageMark {
  /// [hatch] is set only for [WaveCoverageKind.loading].
  const WaveCoverageMark({required this.kind, required this.rect, this.hatch});

  /// Which overlay to paint.
  final WaveCoverageKind kind;

  /// Span in anchor x and row y. It may extend past the plot; the painter clips.
  final Rect rect;

  /// Diagonal strokes for a loading span. Null for a flat fill.
  final Path? hatch;
}

/// One row's trace, overlays, and short label.
final class WaveRowLayer {
  /// [points] is null when the row has no finite columns.
  const WaveRowLayer({
    required this.clip,
    required this.points,
    required this.coverage,
    required this.label,
    required this.labelOffset,
    required this.labelPlate,
    required this.separatorStart,
    required this.separatorEnd,
  });

  /// Screen-space clip. Applied before the live translate.
  final Rect clip;

  /// `x, y0, x, y1` segments in anchor space. Null when there is nothing to draw.
  final Float32List? points;

  /// Coverage in anchor space.
  final List<WaveCoverageMark> coverage;

  /// Station and component. Null when the short label is empty.
  final TextPainter? label;

  /// Where [label] is drawn. Not translated with the trace.
  final Offset labelOffset;

  /// Rounded plate behind [label]. Built with the label, not on each vsync.
  final RRect? labelPlate;

  /// Hairline under the row, in screen space.
  final Offset separatorStart;

  /// Right end of [separatorStart].
  final Offset separatorEnd;
}

/// One tick, sorted by time. The screen x is computed when it is painted.
final class WaveTickMark {
  /// [labelWidth] is zero when [label] is empty.
  const WaveTickMark({
    required this.t,
    required this.major,
    required this.label,
    required this.labelWidth,
  });

  /// UTC epoch seconds.
  final double t;

  /// Whether the engine marked the tick major.
  final bool major;

  /// Text to draw. Empty draws a line only.
  final String label;

  /// Measured width of [label]. Zero when [label] is empty.
  final double labelWidth;
}

/// Geometry and paints for one stack.
///
/// [anchor] is the epoch second that maps to x = [width]. Column buffers,
/// coverage, and row labels are built once for that anchor.
final class WaveStackLayers {
  WaveStackLayers._({
    required this.frame,
    required this.width,
    required this.height,
    required this.dpr,
    required this.style,
    required this.spanS,
    required this.span,
    required this.textScaler,
    required this.live,
    required this.fixedT1,
    required this.anchor,
    required this.bounds,
    required this.plotBottom,
    required this.axisBand,
    required this.tickBaseline,
    required this.tickLabelY,
    required this.rows,
    required this.ticks,
    required this.backgroundPaint,
    required this.tracePaint,
    required this.separatorPaint,
    required this.tickPaint,
    required this.emptyPaint,
    required this.failedPaint,
    required this.loadingFillPaint,
    required this.loadingHatchPaint,
    required this.labelBackgroundPaint,
    required this.axisStart,
    required this.axisEnd,
  });

  /// Builds layers for [frame] at [width] by [height].
  ///
  /// [tickLabels] is filled with this frame's tick strings and is not disposed
  /// with the layers, so the next frame can reuse them.
  factory WaveStackLayers.build({
    required QnfrFrame? frame,
    required double width,
    required double height,
    required double dpr,
    required WaveStackStyle style,
    required double spanS,
    required TextScaler textScaler,
    required bool live,
    required double? fixedT1,
    required WaveTickLabelCache tickLabels,
  }) {
    final resolvedDpr = _resolveDpr(dpr);
    final window = waveWindow(
      live: live,
      spanS: spanS,
      fixedT1: fixedT1,
      frameNow: frame?.now,
      frameT1: frame?.t1,
    );
    final anchor = window.right;
    final span = window.span;
    final axis = frame != null && height >= 48 ? _axisBand : 0.0;
    final plotBottom = height - axis;
    final traceStroke = _traceStroke(frame, span, width, resolvedDpr);
    final rows = <WaveRowLayer>[];
    if (frame != null && plotBottom > 0 && frame.rows.isNotEmpty) {
      final rowH = plotBottom / frame.rows.length;
      if (rowH > 0) {
        final last = frame.rows.length - 1;
        for (var index = 0; index < frame.rows.length; index++) {
          rows.add(
            _buildRow(
              frame: frame,
              row: frame.rows[index],
              rowTop: index * rowH,
              rowBottom: index == last ? plotBottom : (index + 1) * rowH,
              anchor: anchor,
              span: span,
              width: width,
              dpr: resolvedDpr,
              style: style,
              textScaler: textScaler,
            ),
          );
        }
      }
    }
    tickLabels.prepare(
      labels: frame == null
          ? const <String>[]
          : frame.ticks.map((tick) => tick.label ?? ''),
      style: style.tickLabelStyle,
      textScaler: textScaler,
    );
    return WaveStackLayers._(
      frame: frame,
      width: width,
      height: height,
      dpr: resolvedDpr,
      style: style,
      spanS: spanS,
      span: span,
      textScaler: textScaler,
      live: live,
      fixedT1: fixedT1,
      anchor: anchor,
      bounds: Rect.fromLTWH(0, 0, width, height),
      plotBottom: plotBottom,
      axisBand: axis,
      tickBaseline: plotBottom + 8,
      tickLabelY: plotBottom + 9,
      rows: rows,
      ticks: _buildTicks(frame, tickLabels),
      backgroundPaint: Paint()..color = style.background,
      tracePaint: Paint()
        ..color = style.trace
        ..strokeWidth = traceStroke
        ..strokeCap = StrokeCap.butt
        ..style = PaintingStyle.stroke
        ..isAntiAlias = true,
      separatorPaint: Paint()
        ..color = style.separator
        ..strokeWidth = 1 / resolvedDpr
        ..style = PaintingStyle.stroke
        ..isAntiAlias = false,
      tickPaint: Paint()
        ..color = style.tick
        ..strokeWidth = 1
        ..style = PaintingStyle.stroke,
      emptyPaint: Paint()..color = style.coverageEmpty,
      failedPaint: Paint()..color = style.coverageFailed,
      loadingFillPaint: Paint()..color = style.coverageLoadingFill,
      loadingHatchPaint: Paint()
        ..color = style.coverageLoadingHatch
        ..strokeWidth = 4
        ..style = PaintingStyle.stroke,
      labelBackgroundPaint: Paint()..color = style.labelBackground,
      axisStart: Offset(0, plotBottom),
      axisEnd: Offset(width, plotBottom),
    );
  }

  /// Frame these layers were built from. Compared by identity.
  final QnfrFrame? frame;

  /// Plot width in logical pixels.
  final double width;

  /// Plot height in logical pixels.
  final double height;

  /// Device pixel ratio used for the hairline and the column floor.
  final double dpr;

  /// Colours and label styles these paints were built from.
  final WaveStackStyle style;

  /// Window length passed by the view, in seconds.
  final double spanS;

  /// Positive window length, or zero when [spanS] is not usable.
  final double span;

  /// Text scale the row labels were laid out with.
  final TextScaler textScaler;

  /// Whether a vsync translates the trace.
  final bool live;

  /// Fixed right edge passed by the view. Null when the frame's own end is used.
  final double? fixedT1;

  /// Epoch second at x = [width] when the extrapolation is zero.
  final double anchor;

  /// Full widget rect.
  final Rect bounds;

  /// Top of the time axis. The trace is clipped above this.
  final double plotBottom;

  /// Height of the time axis. Zero when the frame is absent or the plot is short.
  final double axisBand;

  /// Bottom of a tick line.
  final double tickBaseline;

  /// Top of a tick label.
  final double tickLabelY;

  /// Rows in paint order.
  final List<WaveRowLayer> rows;

  /// Ticks sorted by time.
  final List<WaveTickMark> ticks;

  /// Plot fill.
  final Paint backgroundPaint;

  /// Shared by every column. The stroke is the column width.
  final Paint tracePaint;

  /// Hairline between rows.
  final Paint separatorPaint;

  /// Tick line.
  final Paint tickPaint;

  /// `empty` and `unknown`.
  final Paint emptyPaint;

  /// `failed`.
  final Paint failedPaint;

  /// Flat wash under a loading hatch.
  final Paint loadingFillPaint;

  /// Diagonal stroke of a loading hatch.
  final Paint loadingHatchPaint;

  /// Shared plate behind every row label.
  final Paint labelBackgroundPaint;

  /// Left end of the axis line.
  final Offset axisStart;

  /// Right end of the axis line.
  final Offset axisEnd;

  bool _disposed = false;

  /// Whether another build would produce the same geometry.
  bool sameInputs({
    required QnfrFrame? frame,
    required double width,
    required double height,
    required double dpr,
    required WaveStackStyle style,
    required double spanS,
    required TextScaler textScaler,
    required bool live,
    required double? fixedT1,
  }) {
    return identical(this.frame, frame) &&
        this.width == width &&
        this.height == height &&
        this.dpr == _resolveDpr(dpr) &&
        this.style == style &&
        this.spanS == spanS &&
        this.textScaler == textScaler &&
        this.live == live &&
        _sameFixed(this.fixedT1, fixedT1);
  }

  /// Disposes the row-label painters. Tick-label painters stay in the cache.
  void dispose() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    for (final row in rows) {
      row.label?.dispose();
    }
  }
}

double _traceStroke(QnfrFrame? frame, double span, double width, double dpr) {
  final dt = frame?.dt ?? 0;
  if (!(dt > 0) || !(span > 0) || !(width > 0)) {
    return 1;
  }
  final stroke = math.max((dt / span) * width, 1.05 / dpr) + 0.05 / dpr;
  if (!stroke.isFinite || stroke <= 0) {
    return 1;
  }
  return stroke;
}

WaveRowLayer _buildRow({
  required QnfrFrame frame,
  required QnfrRow row,
  required double rowTop,
  required double rowBottom,
  required double anchor,
  required double span,
  required double width,
  required double dpr,
  required WaveStackStyle style,
  required TextScaler textScaler,
}) {
  final coverage = <WaveCoverageMark>[];
  for (final spanCov in row.coverage) {
    final mark = _coverageMark(
      spanCov,
      rowTop: rowTop,
      rowBottom: rowBottom,
      anchor: anchor,
      span: span,
      width: width,
    );
    if (mark != null) {
      coverage.add(mark);
    }
  }
  final label = _rowLabel(
    rowShortLabel(row.label),
    style.labelStyle,
    textScaler,
  );
  final labelOffset = Offset(4 + _labelPad, rowTop + _labelPad);
  return WaveRowLayer(
    clip: Rect.fromLTRB(0, rowTop, width, rowBottom),
    points: row.mode == QnfrMode.columns
        ? _columnPoints(
            frame: frame,
            row: row,
            rowTop: rowTop,
            rowBottom: rowBottom,
            anchor: anchor,
            span: span,
            width: width,
            dpr: dpr,
          )
        : null,
    coverage: coverage,
    label: label,
    labelOffset: labelOffset,
    labelPlate: _labelPlate(label, labelOffset),
    separatorStart: Offset(0, rowBottom),
    separatorEnd: Offset(width, rowBottom),
  );
}

WaveCoverageMark? _coverageMark(
  QnfrCoverage spanCov, {
  required double rowTop,
  required double rowBottom,
  required double anchor,
  required double span,
  required double width,
}) {
  final kind = coverageKindOf(spanCov.state.wire);
  if (kind == null) {
    return null;
  }
  final x0 = anchorX(t: spanCov.t0, anchor: anchor, span: span, width: width);
  final x1 = anchorX(t: spanCov.t1, anchor: anchor, span: span, width: width);
  if (!x0.isFinite || !x1.isFinite) {
    return null;
  }
  final left = math.min(x0, x1);
  final right = math.max(x0, x1);
  if (!(right > left)) {
    return null;
  }
  final rect = Rect.fromLTRB(left, rowTop, right, rowBottom);
  return WaveCoverageMark(
    kind: kind,
    rect: rect,
    hatch: kind == WaveCoverageKind.loading ? _hatchPath(rect) : null,
  );
}

Path _hatchPath(Rect rect) {
  final path = Path();
  const pitch = 12.5;
  for (var x = rect.left - rect.height; x < rect.right + pitch; x += pitch) {
    path
      ..moveTo(x, rect.bottom)
      ..lineTo(x + rect.height, rect.top);
  }
  return path;
}

/// Lo/hi segments in anchor space.
///
/// The buffer is sized to the pair count, then [Float32List.sublistView]
/// keeps the prefix that was finite. Columns outside the plot stay in the
/// buffer: the live translate brings them onto the screen.
Float32List? _columnPoints({
  required QnfrFrame frame,
  required QnfrRow row,
  required double rowTop,
  required double rowBottom,
  required double anchor,
  required double span,
  required double width,
  required double dpr,
}) {
  if (row.count <= 0 || !(span > 0) || !(frame.dt > 0) || !(width > 0)) {
    return null;
  }
  final pairs = math.min(row.count, row.samples.length ~/ 2);
  if (pairs <= 0) {
    return null;
  }
  final inset = math.min(3.0, (rowBottom - rowTop) * 0.1);
  var mapTop = rowTop + inset;
  var mapBottom = rowBottom - inset;
  if (mapBottom - mapTop < 1) {
    mapTop = rowTop;
    mapBottom = rowBottom;
  }
  final minH = math.max(1.15 / dpr, 0.75);
  final coords = Float32List(pairs * 4);
  var written = 0;
  for (var i = 0; i < pairs; i++) {
    final lo = row.samples[i * 2];
    final hi = row.samples[i * 2 + 1];
    if (!lo.isFinite || !hi.isFinite) {
      continue;
    }
    final x = anchorX(
      t: (frame.k0 + i + 0.5) * frame.dt,
      anchor: anchor,
      span: span,
      width: width,
    );
    if (!x.isFinite) {
      continue;
    }
    var y0 = valueY(
      value: lo,
      yMin: row.yMin,
      yMax: row.yMax,
      top: mapTop,
      bottom: mapBottom,
    );
    var y1 = valueY(
      value: hi,
      yMin: row.yMin,
      yMax: row.yMax,
      top: mapTop,
      bottom: mapBottom,
    );
    if (y0 > y1) {
      final swap = y0;
      y0 = y1;
      y1 = swap;
    }
    if (y1 - y0 < minH) {
      final mid = (y0 + y1) / 2;
      y0 = mid - minH / 2;
      y1 = mid + minH / 2;
    }
    if (!y0.isFinite || !y1.isFinite) {
      continue;
    }
    coords[written++] = x;
    coords[written++] = y0;
    coords[written++] = x;
    coords[written++] = y1;
  }
  if (written == 0) {
    return null;
  }
  if (written == coords.length) {
    return coords;
  }
  return Float32List.sublistView(coords, 0, written);
}

const double _labelPad = 3;
const double _labelRadius = 3;

RRect? _labelPlate(TextPainter? label, Offset offset) {
  if (label == null) {
    return null;
  }
  return RRect.fromRectAndRadius(
    Rect.fromLTWH(
      offset.dx - _labelPad,
      offset.dy - _labelPad,
      label.width + _labelPad * 2,
      label.height + _labelPad * 2,
    ),
    const Radius.circular(_labelRadius),
  );
}

TextPainter? _rowLabel(String text, TextStyle style, TextScaler textScaler) {
  if (text.isEmpty) {
    return null;
  }
  final painter = TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: TextDirection.ltr,
    textScaler: textScaler,
    maxLines: 1,
  );
  try {
    painter.layout();
  } on Object {
    painter.dispose();
    rethrow;
  }
  return painter;
}

final class _TickBuild {
  _TickBuild(this.index, this.t, this.major, this.label, this.labelWidth);

  final int index;
  final double t;
  final bool major;
  final String label;
  final double labelWidth;
}

List<WaveTickMark> _buildTicks(QnfrFrame? frame, WaveTickLabelCache cache) {
  if (frame == null || frame.ticks.isEmpty) {
    return const [];
  }
  final pending = <_TickBuild>[];
  for (var i = 0; i < frame.ticks.length; i++) {
    final tick = frame.ticks[i];
    if (!tick.t.isFinite) {
      continue;
    }
    final label = tick.label ?? '';
    final painter = label.isEmpty ? null : cache.painterFor(label);
    final width = painter == null || !painter.width.isFinite
        ? 0.0
        : painter.width;
    pending.add(_TickBuild(i, tick.t, tick.major, label, width));
  }
  pending.sort((a, b) {
    final byT = a.t.compareTo(b.t);
    if (byT != 0) {
      return byT;
    }
    return a.index.compareTo(b.index);
  });
  return [
    for (final tick in pending)
      WaveTickMark(
        t: tick.t,
        major: tick.major,
        label: tick.label,
        labelWidth: tick.labelWidth,
      ),
  ];
}
