/// The plot of one frame's rows: traces, spectrograms, XY curves, and what a
/// stretch without data looks like.
library;

import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/display/spectro_palette.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/shared/wave/plot_edges.dart';
import 'package:quakeneko_pocket/shared/wave/plot_geometry.dart';
import 'package:quakeneko_pocket/shared/wave/spectro_texture.dart';
import 'package:quakeneko_pocket/shared/wave/xy.dart';

export 'package:quakeneko_pocket/shared/wave/plot_edges.dart';

/// A row at least this tall draws its zero line.
const double zeroLineMinPx = 40;

/// Paints the rows of [frame] over the time [edges] says.
///
/// The widget is as large as what is on screen, not as the rows: [scroll] says
/// how far they are scrolled, and only rows in view are prepared and painted.
///
/// Three rates, three costs. A new frame prepares the rows it changed. A
/// scroll, or a live edge that moved a pixel, only paints. Anything else that
/// rebuilds the page around it does nothing here.
class WavePlot extends StatefulWidget {
  /// Rows of the wave pane, each [rowHeight] tall.
  const WavePlot({
    required this.frame,
    required this.edges,
    required this.rowHeight,
    this.scroll,
    this.palette = SpectroPalette.inferno,
    this.spectroDb = const SpectroDbRange(),
    this.channelSpectroDb = const {},
    super.key,
  }) : _helicorder = false;

  /// The lines of a helicorder, which share the height. Every line has the
  /// frame's one range, and its own place in time.
  const WavePlot.helicorder({
    required this.frame,
    this.palette = SpectroPalette.inferno,
    this.spectroDb = const SpectroDbRange(),
    super.key,
  }) : edges = null,
       rowHeight = null,
       scroll = null,
       channelSpectroDb = const {},
       _helicorder = true;

  /// What to draw; null before the first frame.
  final QnfrFrame? frame;

  /// The time across the plot; the frame's own without one. It is read again
  /// at every paint, and telling a change repaints.
  final ValueListenable<PlotEdges>? edges;

  /// How tall one row is; the rows share the height without one.
  final double? rowHeight;

  /// How far the rows are scrolled.
  final ScrollController? scroll;

  /// The spectrogram's colours.
  final SpectroPalette palette;

  /// The spectrogram's range: the one the engine chose for each row, or one
  /// the user set.
  final SpectroDbRange spectroDb;

  /// The ranges of single rows, by label.
  final Map<String, SpectroDbRange> channelSpectroDb;

  final bool _helicorder;

  @override
  State<WavePlot> createState() => WavePlotState();
}

/// The prepared rows of a [WavePlot].
class WavePlotState extends State<WavePlot> {
  final _PlotCache _cache = _PlotCache();

  /// How many rows were turned into triangles so far.
  @visibleForTesting
  int get debugMeshBuilds => _cache.meshBuilds;

  @override
  void dispose() {
    _cache.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(
      size: Size.infinite,
      isComplex: true,
      painter: _WavePlotPainter(
        widget,
        cache: _cache,
        colors: context.qnColors,
        micro: MediaQuery.textScalerOf(context)
            .scale(context.qnDensity.fontMicro),
        dpr: MediaQuery.devicePixelRatioOf(context),
      ),
    ),
  );
}

/// What one row was prepared for.
typedef _MeshKey = ({
  Float32List samples,
  int count,
  double dt,
  double perSecond,
  Size size,
  double yMin,
  double yMax,
  double dpr,
});

final class _PlotCache {
  final Map<int, (_MeshKey, PlotMesh)> _meshes = {};
  final Map<String, SpectroTexture> _textures = {};
  final Map<int, List<CoverageSpan>> _coverage = {};
  QnfrFrame? _frame;
  double _spanS = 0;
  int meshBuilds = 0;

  /// Counts the pictures that arrived, so that the plot paints them.
  final ValueNotifier<int> pictures = ValueNotifier(0);

  /// Drops what belongs to rows that are gone.
  void adopt(QnfrFrame frame, double spanS) {
    if (identical(frame, _frame) && spanS == _spanS) return;
    _frame = frame;
    _spanS = spanS;
    _coverage.clear();
    _meshes.removeWhere((index, held) {
      final gone = index >= frame.rows.length;
      if (gone) held.$2.dispose();
      return gone;
    });
    final labels = {
      for (final (index, row) in frame.rows.indexed)
        if (row.mode == QnfrMode.spectrogram) textureKey(frame, index),
    };
    _textures.removeWhere((key, texture) {
      final gone = !labels.contains(key);
      if (gone) texture.dispose();
      return gone;
    });
  }

  /// A row keeps its texture when it moves; a line of a helicorder is known by
  /// its place, all of them being one channel.
  static String textureKey(QnfrFrame frame, int index) =>
      frame.helicorder == null ? frame.rows[index].label : '$index';

  List<CoverageSpan> coverage(int index, QnfrRow row, double spanS) =>
      _coverage[index] ??= coverageSpans(row, spanS);

  PlotMesh mesh(int index, _MeshKey key, PlotMesh Function() build) {
    final held = _meshes[index];
    if (held != null && _same(held.$1, key)) return held.$2;
    held?.$2.dispose();
    meshBuilds++;
    final mesh = build();
    _meshes[index] = (key, mesh);
    return mesh;
  }

  SpectroTexture texture(String key) => _textures.putIfAbsent(
    key,
    () => SpectroTexture(onPicture: () => pictures.value++),
  );

  /// The samples are told apart by identity: a line of a helicorder that did
  /// not change carries the list of the frame before it.
  static bool _same(_MeshKey a, _MeshKey b) =>
      identical(a.samples, b.samples) &&
      a.count == b.count &&
      a.dt == b.dt &&
      a.perSecond == b.perSecond &&
      a.size == b.size &&
      a.yMin == b.yMin &&
      a.yMax == b.yMax &&
      a.dpr == b.dpr;

  void dispose() {
    for (final (_, mesh) in _meshes.values) {
      mesh.dispose();
    }
    _meshes.clear();
    for (final texture in _textures.values) {
      texture.dispose();
    }
    _textures.clear();
    pictures.dispose();
  }
}

class _WavePlotPainter extends CustomPainter {
  _WavePlotPainter(
    this.plot, {
    required this.cache,
    required this.colors,
    required this.micro,
    required this.dpr,
  }) : super(
         repaint: Listenable.merge([plot.edges, plot.scroll, cache.pictures]),
       );

  final WavePlot plot;
  final _PlotCache cache;
  final QnColors colors;
  final double micro;
  final double dpr;

  @override
  bool shouldRepaint(_WavePlotPainter old) =>
      !identical(old.plot.frame, plot.frame) ||
      old.plot.rowHeight != plot.rowHeight ||
      old.plot.palette != plot.palette ||
      old.plot.spectroDb != plot.spectroDb ||
      !mapEquals(old.plot.channelSpectroDb, plot.channelSpectroDb) ||
      old.colors != colors ||
      old.micro != micro ||
      old.dpr != dpr ||
      old.plot.edges != plot.edges ||
      old.plot.scroll != plot.scroll;

  @override
  void paint(Canvas canvas, Size size) {
    final frame = plot.frame;
    if (frame == null || frame.rows.isEmpty || size.isEmpty) return;
    final heli = plot._helicorder ? frame.helicorder : null;
    final given = plot.edges?.value;
    final edges = (given ?? PlotEdges.between(frame.t0, frame.t1)).snapped(
      size.width * dpr,
    );
    if (!edges.isValid) return;
    cache.adopt(frame, edges.span);

    final rowHeight = plot.rowHeight ?? size.height / frame.rows.length;
    final scroll = plot.scroll;
    final scrolled = scroll != null && scroll.hasClients
        ? scroll.positions.first.pixels
        : 0.0;
    final first = math.max(0, (scrolled / rowHeight).floor());
    final last = math.min(
      frame.rows.length - 1,
      ((scrolled + size.height) / rowHeight).ceil() - 1,
    );

    canvas
      ..save()
      ..clipRect(Offset.zero & size);
    final hasTime = frame.rows.any((row) => row.mode != QnfrMode.xy);
    if (heli == null && hasTime) {
      _paintGrid(canvas, size, frame, edges, first, last, rowHeight, scrolled);
    }
    for (var index = first; index <= last; index++) {
      final box = Rect.fromLTWH(
        0,
        index * rowHeight - scrolled,
        size.width,
        rowHeight,
      );
      _paintCoverage(canvas, frame, index, box, edges);
      _paintRow(canvas, frame, index, box, edges, heli);
    }
    if (heli == null || frame.rows.first.mode == QnfrMode.spectrogram) {
      final line = 1 / math.max(dpr, 1);
      final paint = Paint()..color = colors.border;
      for (var index = math.max(first, 1); index <= last; index++) {
        final y = index * rowHeight - scrolled;
        canvas.drawRect(
          Rect.fromLTWH(0, y - line / 2, size.width, line),
          paint,
        );
      }
    }
    canvas.restore();
  }

  /// A line through the rows against time at each major tick, and the zero of
  /// each trace.
  void _paintGrid(
    Canvas canvas,
    Size size,
    QnfrFrame frame,
    PlotEdges edges,
    int first,
    int last,
    double rowHeight,
    double scrolled,
  ) {
    final paint = Paint()..color = colors.chartGrid;
    final xs = [
      for (final tick in frame.ticks)
        if (tick.major)
          if (edges.xOf(tick.t, size.width) case final x
              when x >= 0 && x <= size.width)
            (x * dpr).roundToDouble() / dpr,
    ];
    for (var index = first; index <= last; index++) {
      final row = frame.rows[index];
      if (row.mode == QnfrMode.xy) continue;
      final top = index * rowHeight - scrolled;
      for (final x in xs) {
        canvas.drawRect(Rect.fromLTWH(x, top, 1, rowHeight), paint);
      }
      final zero = zeroLineY(row, rowHeight, traceInset(rowHeight, dpr));
      if (zero == null) continue;
      final y = ((top + zero) * dpr).roundToDouble() / dpr;
      canvas.drawRect(Rect.fromLTWH(0, y, size.width, 1), paint);
    }
  }

  void _paintCoverage(
    Canvas canvas,
    QnfrFrame frame,
    int index,
    Rect box,
    PlotEdges edges,
  ) {
    for (final span in cache.coverage(index, frame.rows[index], edges.span)) {
      final left = math.max(box.left, edges.xOf(span.t0, box.width));
      final right = math.min(box.right, edges.xOf(span.t1, box.width));
      if (!(right > left)) continue;
      final rect = Rect.fromLTRB(left, box.top, right, box.bottom);
      switch (span.fill) {
        case CoverageFill.gap:
          canvas.drawRect(
            rect,
            Paint()..color = colors.dim.withValues(alpha: 0.16),
          );
        case CoverageFill.failed:
          canvas.drawRect(
            rect,
            Paint()..color = colors.danger.withValues(alpha: 0.22),
          );
        case CoverageFill.loading:
          canvas
            ..drawRect(
              rect,
              Paint()..color = colors.mutedForeground.withValues(alpha: 0.08),
            )
            ..drawRect(rect, _hatch);
      }
    }
  }

  /// Diagonal stripes, 12.5 px apart along the row and 4 px thick. They stand
  /// still while the plot scrolls: a hatch that moved would look like progress.
  late final Paint _hatch = Paint()
    ..shader = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        colors.mutedForeground.withValues(alpha: 0.14),
        colors.mutedForeground.withValues(alpha: 0.14),
        colors.mutedForeground.withValues(alpha: 0),
        colors.mutedForeground.withValues(alpha: 0),
      ],
      stops: const [0, 4 / (12.5 * math.sqrt1_2), 4 / (12.5 * math.sqrt1_2), 1],
      tileMode: TileMode.repeated,
    ).createShader(const Rect.fromLTWH(0, 0, 6.25, 6.25));

  void _paintRow(
    Canvas canvas,
    QnfrFrame frame,
    int index,
    Rect box,
    PlotEdges edges,
    QnfrHelicorder? heli,
  ) {
    final row = frame.rows[index];
    switch (row.mode) {
      case QnfrMode.spectrogram:
        _paintSpectrogram(canvas, frame, index, box, edges, heli);
      case QnfrMode.xy:
        _paintXy(canvas, row, index, box);
      case QnfrMode.columns || QnfrMode.polyline:
        _paintTrace(canvas, frame, index, box, edges, heli);
    }
  }

  void _paintTrace(
    Canvas canvas,
    QnfrFrame frame,
    int index,
    Rect box,
    PlotEdges edges,
    QnfrHelicorder? heli,
  ) {
    final row = frame.rows[index];
    if (row.count < 1) return;
    final half = heli == null ? null : (heli.half > 0 ? heli.half : 1.0);
    final (yMin, yMax) = half == null ? (row.yMin, row.yMax) : (-half, half);
    final inset = half == null ? traceInset(box.height, dpr) : 0.0;
    final perSecond = box.width / edges.span;
    final columns = row.mode == QnfrMode.columns;
    final mesh = cache.mesh(
      index,
      (
        samples: row.samples,
        count: row.count,
        dt: columns ? frame.dt : 0,
        perSecond: perSecond,
        size: box.size,
        yMin: yMin,
        yMax: yMax,
        dpr: dpr,
      ),
      () {
        final mapY = valueMap(
          yMin: yMin,
          yMax: yMax,
          top: inset,
          bottom: box.height - inset,
        );
        return PlotMesh.quads(
          columns
              ? columnQuads(
                  row.samples,
                  row.count,
                  columnWidth: frame.dt * perSecond,
                  mapY: mapY,
                  dpr: dpr,
                )
              : lineQuads(
                  _mapped(row, (t, value) => (t * perSecond, mapY(value))),
                  plotLineWidth,
                ),
        );
      },
    );
    final start = columns ? frame.k0 * frame.dt : frame.t0;
    canvas
      ..save()
      ..clipRect(box)
      ..translate(edges.xOf(start, box.width), box.top);
    mesh.paint(
      canvas,
      Paint()
        ..color = heli != null && index.isOdd ? colors.traceAlt : colors.trace,
    );
    canvas.restore();
  }

  void _paintSpectrogram(
    Canvas canvas,
    QnfrFrame frame,
    int index,
    Rect box,
    PlotEdges edges,
    QnfrHelicorder? heli,
  ) {
    final row = frame.rows[index];
    final grid = row.grid;
    if (grid == null) return;
    final (dbMin, dbMax) = (plot.channelSpectroDb[row.label] ?? plot.spectroDb)
        .resolve(grid.dbMin, grid.dbMax);
    final texture = cache.texture(_PlotCache.textureKey(frame, index))
      ..update(
        grid,
        row.samples,
        palette: plot.palette,
        dbMin: dbMin,
        dbMax: dbMax,
      );
    final lines = heli?.lines;
    final own = lines != null && index < lines.length
        ? PlotEdges(lines[index], edges.span).snapped(box.width * dpr)
        : edges;
    canvas
      ..save()
      ..clipRect(box);
    texture.paint(canvas, box, own, dpr);
    canvas.restore();
  }

  void _paintXy(Canvas canvas, QnfrRow row, int index, Rect box) {
    final xy = row.xy;
    if (xy == null || row.count < 2) return;
    final layout = XyLayout.of(xy.plotKind, box.size, micro);
    final rect = layout.rect;
    if (rect.width < 1 || rect.height < 1) return;
    final scale = xy.scale;
    canvas
      ..save()
      ..translate(box.left, box.top);
    paintXyGrid(canvas, layout, scale, colors, dpr);
    final mesh = cache.mesh(
      index,
      (
        samples: row.samples,
        count: row.count,
        dt: 0,
        perSecond: micro,
        size: box.size,
        yMin: xy.yMin,
        yMax: xy.yMax,
        dpr: dpr,
      ),
      () => PlotMesh.quads(
        lineQuads(
          _mapped(row, (x, y) {
            final at = xyToPixel(x, y, rect, scale);
            return at == null ? (double.nan, double.nan) : (at.dx, at.dy);
          }),
          plotLineWidth,
        ),
      ),
    );
    canvas.clipRect(rect);
    mesh.paint(canvas, Paint()..color = colors.trace);
    canvas.restore();
  }
}

/// The pairs of [row], each put through [map].
Float32List _mapped(
  QnfrRow row,
  (double, double) Function(double x, double y) map,
) {
  final count = math.min(row.count, row.samples.length ~/ 2);
  final out = Float32List(count * 2);
  for (var i = 0; i < count; i++) {
    final (x, y) = map(row.samples[i * 2], row.samples[i * 2 + 1]);
    out[i * 2] = x;
    out[i * 2 + 1] = y;
  }
  return out;
}

/// Where the zero of a trace is, from the row's top.
///
/// Null on a row without an amplitude axis or too short for the line, and on a
/// trace whose range does not hold zero strictly inside it: one that rides on
/// its offset has no zero on the plot.
double? zeroLineY(QnfrRow row, double rowHeight, double inset) =>
    (row.mode == QnfrMode.columns || row.mode == QnfrMode.polyline) &&
        rowHeight >= zeroLineMinPx &&
        row.yMin < 0 &&
        row.yMax > 0
    ? valueMap(
        yMin: row.yMin,
        yMax: row.yMax,
        top: inset,
        bottom: rowHeight - inset,
      )(0)
    : null;

/// An XY row as its layout needs it.
extension QnfrXyPlot on QnfrXy {
  /// The kind of plot; an unknown one draws as a spectrum.
  XyPlotKind get plotKind =>
      kind == QnfrXyKind.particle ? XyPlotKind.particle : XyPlotKind.spectra;

  /// The ranges of its axes.
  XyScale get scale =>
      (xMin: xMin, xMax: xMax, yMin: yMin, yMax: yMax, xLog: xLog);
}

/// Paints the grid and the frame of an XY plot in its own box: a line at each
/// tick, the minor ones of a log axis at half strength, and the frame and the
/// zero lines of a particle motion in the axis colour.
void paintXyGrid(
  Canvas canvas,
  XyLayout layout,
  XyScale scale,
  QnColors colors,
  double dpr,
) {
  final rect = layout.rect;
  final lines = xyGridLines(scale, layout);
  // On a device pixel, and inside the frame.
  double at(double fraction, double length) => math.min(
    length - 1,
    math.max(0, ((fraction * length - 0.5) * dpr).roundToDouble() / dpr),
  );
  void vertical(Iterable<double> fractions, Color color) {
    final paint = Paint()..color = color;
    for (final fraction in fractions) {
      canvas.drawRect(
        Rect.fromLTWH(
          rect.left + at(fraction, rect.width),
          rect.top,
          1,
          rect.height,
        ),
        paint,
      );
    }
  }

  void horizontal(Iterable<double> fractions, Color color) {
    final paint = Paint()..color = color;
    for (final fraction in fractions) {
      canvas.drawRect(
        Rect.fromLTWH(
          rect.left,
          rect.top + at(1 - fraction, rect.height),
          rect.width,
          1,
        ),
        paint,
      );
    }
  }

  vertical(
    lines.minorX,
    colors.chartGrid.withValues(alpha: colors.chartGrid.a / 2),
  );
  vertical(lines.majorX, colors.chartGrid);
  horizontal(lines.majorY, colors.chartGrid);
  vertical(lines.axisX, colors.chartAxis);
  horizontal(lines.axisY, colors.chartAxis);
}
