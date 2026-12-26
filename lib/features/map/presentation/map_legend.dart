/// What the marks of the location mode mean.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/features/map/domain/map_marks.dart';
import 'package:quakeneko_pocket/features/map/presentation/mark_shapes.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// One mark of the legend.
enum LegendEntry {
  /// The current event's origin.
  origin,

  /// Its error circle.
  erh,

  /// Where the catalogue put it.
  reference,

  /// The event it came from.
  source,

  /// Automatic events, final and open.
  automatic,

  /// The newest one.
  newest,

  /// The current event of the workspace.
  current,

  /// Its other events.
  workspace,

  /// Catalogue earthquakes.
  catalog,

  /// P arrival circles.
  circleP,

  /// S arrival circles.
  circleS,

  /// A station with a wave row.
  shown,

  /// A station without one.
  hidden,

  /// A healthy station.
  ok,

  /// One that needs attention.
  warn,

  /// One that fails.
  danger,

  /// One without data.
  none,

  /// One used in the location.
  located,

  /// One used in the magnitude.
  magnitude;

  /// Whether it is about stations.
  bool get isStation => index >= shown.index;

  /// What the map draws now, in the legend's order. The monitor wall has the
  /// automatic events and the desk those of its workspace; the catalogue and
  /// the circles are there when they are drawn.
  static List<LegendEntry> of({
    required bool live,
    required bool catalog,
    required bool circles,
  }) => [
    for (final entry in values)
      if (switch (entry) {
        LegendEntry.source ||
        LegendEntry.automatic ||
        LegendEntry.newest => live,
        LegendEntry.current || LegendEntry.workspace => !live,
        LegendEntry.catalog => catalog,
        LegendEntry.circleP || LegendEntry.circleS => circles,
        _ => true,
      })
        entry,
  ];

  /// What it says.
  String label(AppLocalizations l10n) => switch (this) {
    origin => l10n.mapLegendEvent,
    erh => l10n.mapLegendErh,
    reference => l10n.mapLegendReference,
    source => l10n.mapLegendSource,
    automatic => l10n.mapLegendAuto,
    newest => l10n.mapLegendAutoNewest,
    current => l10n.mapWorkspaceCurrent,
    workspace => l10n.mapLegendWorkspace,
    catalog => l10n.mapLegendCatalog,
    circleP => l10n.mapLegendCircleP,
    circleS => l10n.mapLegendCircleS,
    shown => l10n.mapLegendStationShown,
    hidden => l10n.mapLegendStationHidden,
    ok => l10n.liveHealthOk,
    warn => l10n.liveHealthWarn,
    danger => l10n.liveHealthDanger,
    none => l10n.liveHealthNone,
    located => l10n.mapLegendStationUsed,
    magnitude => l10n.mapLegendStationMag,
  };
}

/// The legend: every mark that is drawn now, and the sizes of the magnitudes.
class MapLegend extends StatelessWidget {
  /// The legend of [entries].
  const MapLegend({required this.entries, super.key});

  /// From [LegendEntry.of].
  final List<LegendEntry> entries;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    Widget group(String title, Iterable<LegendEntry> entries) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.qnText.microMuted),
        for (final entry in entries)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              LegendSwatch(entry),
              Flexible(
                child: Text(entry.label(l10n), style: context.qnText.micro),
              ),
            ],
          ),
      ],
    );
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            group(l10n.mapLegendEvents, entries.where((e) => !e.isStation)),
            const _MagnitudeKey(),
          ],
        ),
        group(l10n.mapLegendStations, entries.where((e) => e.isStation)),
      ],
    );
  }
}

/// The circles of an M3, an M5 and an M7, as large as on the map.
class _MagnitudeKey extends StatelessWidget {
  const _MagnitudeKey();

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 4,
    children: [
      Text(
        AppLocalizations.of(context).mapLegendSize,
        style: context.qnText.microMuted,
      ),
      Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        spacing: 10,
        children: [
          for (final magnitude in magnitudeKey)
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomPaint(
                  size: Size.square(
                    (2 * (magnitudeRadius(magnitude) + catalogMark.ring))
                            .ceilToDouble() +
                        2,
                  ),
                  painter: _SwatchPainter(
                    LegendEntry.catalog,
                    context.qnColors,
                    radius: magnitudeRadius(magnitude),
                  ),
                ),
                Text(
                  'M${magnitude.toStringAsFixed(0)}',
                  style: context.qnText.monoMicro,
                ),
              ],
            ),
        ],
      ),
    ],
  );
}

/// The mark of [entry], as the map draws it.
class LegendSwatch extends StatelessWidget {
  /// The mark of [entry].
  const LegendSwatch(this.entry, {super.key});

  /// Which mark.
  final LegendEntry entry;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size(entry == LegendEntry.automatic ? 40 : 24, 20),
    painter: _SwatchPainter(entry, context.qnColors),
  );
}

class _SwatchPainter extends CustomPainter {
  _SwatchPainter(this.entry, this.colors, {this.radius = 5});

  final LegendEntry entry;
  final QnColors colors;

  /// The radius of an earthquake, whose size says its magnitude.
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(size.width / 2, size.height / 2);
    final QnColors(:accent, :foreground, mutedForeground: muted) = colors;
    switch (entry) {
      case LegendEntry.origin:
        canvas.translate(-starSize / 2, -starSize / 2);
        paintStar(canvas, colors);
      case LegendEntry.erh:
        _fill(canvas, 7, accent, errorCircle.fill);
        _dashes(
          canvas,
          Path()..addOval(Rect.fromCircle(center: Offset.zero, radius: 7)),
          errorCircle.dash,
          _stroke(errorCircle.width, accent),
        );
      case LegendEntry.reference:
        _ring(canvas, referenceMark, foreground);
      case LegendEntry.source:
        _quake(canvas, 4);
        _ring(canvas, (
          radius: 4 + sourceRing.gap,
          ring: sourceRing.ring,
          ringOpacity: 1,
        ), accent);
      case LegendEntry.automatic:
        canvas.translate(-size.width / 4, 0);
        _final(canvas);
        canvas.translate(size.width / 2, 0);
        _ring(canvas, (
          radius: radius,
          ring: autoMark.openRing,
          ringOpacity: 1,
        ), foreground);
      case LegendEntry.newest:
        _final(canvas);
        _ring(canvas, (
          radius: radius + newestHalo.gap,
          ring: newestHalo.ring,
          ringOpacity: newestHalo.ringOpacity,
        ), foreground);
      case LegendEntry.current:
        _fill(canvas, 6, accent, currentMark.fill);
        _ring(canvas, (
          radius: 6,
          ring: currentMark.ring,
          ringOpacity: 1,
        ), accent);
      case LegendEntry.workspace:
        _fill(canvas, 6, muted, workspaceMark.fill);
        _ring(canvas, (
          radius: 6,
          ring: workspaceMark.ring,
          ringOpacity: 1,
        ), muted);
      case LegendEntry.catalog:
        _quake(canvas, radius);
      case LegendEntry.circleP:
        canvas.drawLine(
          const Offset(-9, 0),
          const Offset(9, 0),
          _stroke(arrivalLine.width, colors.phaseP, arrivalLine.opacityP),
        );
      case LegendEntry.circleS:
        _dashes(
          canvas,
          Path()
            ..moveTo(-9, 0)
            ..lineTo(9, 0),
          arrivalLine.dash,
          _stroke(arrivalLine.width, colors.phaseS, arrivalLine.opacityS),
        );
      case LegendEntry.shown || LegendEntry.none:
        _station(canvas, muted);
      case LegendEntry.hidden:
        _ring(canvas, hollowDot, muted);
      case LegendEntry.ok:
        _station(canvas, colors.ok);
      case LegendEntry.warn:
        _station(canvas, colors.warn);
        _badge(canvas, StatusLevel.warn);
      case LegendEntry.danger:
        _station(canvas, colors.danger);
        _badge(canvas, StatusLevel.danger);
      case LegendEntry.located:
        _ring(canvas, locatedRing, foreground);
        _station(canvas, muted);
      case LegendEntry.magnitude:
        _fill(canvas, magnitudeHalo.radius, foreground, magnitudeHaloFill);
        _ring(canvas, magnitudeHalo, foreground);
        _station(canvas, muted);
    }
  }

  void _quake(Canvas canvas, double radius) {
    _fill(canvas, radius, colors.mutedForeground, catalogMark.fill);
    _ring(canvas, (
      radius: radius,
      ring: catalogMark.ring,
      ringOpacity: catalogMark.ringOpacity,
    ), colors.foreground);
  }

  void _final(Canvas canvas) {
    _fill(canvas, radius, colors.foreground, autoMark.fill);
    _ring(canvas, (
      radius: radius,
      ring: autoMark.finalRing,
      ringOpacity: 1,
    ), colors.background);
  }

  void _station(Canvas canvas, Color ring) {
    _fill(canvas, stationDot.radius, colors.foreground, 1);
    _ring(canvas, stationDot, ring);
  }

  void _badge(Canvas canvas, StatusLevel level) {
    canvas.translate(badgeOffset - badgeSize / 2, -badgeOffset - badgeSize / 2);
    paintBadge(canvas, level, colors);
  }

  static Paint _stroke(double width, Color color, [double opacity = 1]) =>
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..color = color.withValues(alpha: opacity);

  static void _fill(
    Canvas canvas,
    double radius,
    Color color,
    double opacity,
  ) => canvas.drawCircle(
    Offset.zero,
    radius,
    Paint()..color = color.withValues(alpha: opacity),
  );

  /// The map strokes outside the radius and a canvas on it, so the circle here
  /// is half a stroke larger.
  static void _ring(Canvas canvas, MarkCircle mark, Color color) =>
      canvas.drawCircle(
        Offset.zero,
        mark.radius + mark.ring / 2,
        _stroke(mark.ring, color, mark.ringOpacity),
      );

  static void _dashes(
    Canvas canvas,
    Path path,
    List<double> dash,
    Paint paint,
  ) {
    final [on, off] = dash;
    for (final metric in path.computeMetrics()) {
      for (var at = 0.0; at < metric.length; at += on + off) {
        canvas.drawPath(
          metric.extractPath(at, math.min(at + on, metric.length)),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_SwatchPainter old) =>
      old.entry != entry || old.colors != colors || old.radius != radius;
}
