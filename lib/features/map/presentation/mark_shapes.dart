/// How the map's marks look. The map's layers and its legend draw from the
/// same numbers and shapes, so that a swatch is the mark it names.
library;

import 'dart:ui' show Canvas, Paint, PaintingStyle, Path, StrokeCap, StrokeJoin;

import 'package:flutter/painting.dart' show Offset, Size;
import 'package:quakeneko_pocket/app/theme/qn_colors.dart';
import 'package:quakeneko_pocket/core/display/status_level.dart';
import 'package:quakeneko_pocket/features/map/domain/map_marks.dart';
import 'package:quakeneko_pocket/shared/map/map_layers.dart';

/// A circle with a ring around it: MapLibre strokes outside the radius.
typedef MarkCircle = ({double radius, double ring, double ringOpacity});

/// A station with a wave row: filled, ringed in its health colour.
const MarkCircle stationDot = (radius: 4.5, ring: 2, ringOpacity: 1);

/// A station without one: hollow.
const MarkCircle hollowDot = (radius: 4, ring: 2, ringOpacity: 0.8);

/// Around a station used in the event's magnitude, over [magnitudeHaloFill].
const MarkCircle magnitudeHalo = (radius: 9.5, ring: 1.5, ringOpacity: 0.85);

/// The opacity inside the [magnitudeHalo].
const double magnitudeHaloFill = 0.14;

/// Around a station used in the event's location only.
const MarkCircle locatedRing = (radius: 8.5, ring: 1.5, ringOpacity: 0.85);

/// A catalogue earthquake, sized by its magnitude.
const ({double fill, double ring, double ringOpacity}) catalogMark = (
  fill: 0.5,
  ring: 1,
  ringOpacity: 0.6,
);

/// An automatic event: a final one is solid, an open one is outlined.
const ({double fill, double finalRing, double openRing}) autoMark = (
  fill: 0.85,
  finalRing: 1,
  openRing: 2,
);

/// This far outside the newest automatic event.
const ({double gap, double ring, double ringOpacity}) newestHalo = (
  gap: 3,
  ring: 1.5,
  ringOpacity: 0.9,
);

/// This far outside the event that the current one came from.
const ({double gap, double ring}) sourceRing = (gap: 4, ring: 2.5);

/// An event of the workspace that is not the current one.
const ({double fill, double ring}) workspaceMark = (fill: 0.3, ring: 1.5);

/// The current event of the workspace.
const ({double fill, double ring}) currentMark = (fill: 0.3, ring: 2);

/// The arrival circles: P is solid, S has dashes.
const ({double width, double opacityP, double opacityS, List<double> dash})
arrivalLine = (width: 1.2, opacityP: 0.78, opacityS: 0.72, dash: [5, 3]);

/// The same when there are too many of them.
const ({double width, double opacity}) denseLine = (width: 0.8, opacity: 0.48);

/// The error circle of the origin: a tint inside a dashed line.
const ({double fill, double width, List<double> dash}) errorCircle = (
  fill: 0.14,
  width: 1,
  dash: [2, 2],
);

/// Where the catalogue put the current event: hollow.
const MarkCircle referenceMark = (radius: 7, ring: 2, ringOpacity: 1);

/// The side of the square a health badge is drawn in.
const double badgeSize = 9;

/// A badge's centre, this far right of and above the dot.
const double badgeOffset = 6;

/// The side of the square the origin's star is drawn in.
const double starSize = 22;

/// The style's names of the images.
abstract final class MarkImages {
  /// The origin's star.
  static const String star = 'qn-origin-star';

  /// The badge of a station that needs attention.
  static const String warn = 'qn-health-warn';

  /// The badge of a station that fails.
  static const String danger = 'qn-health-danger';

  /// All of them in the tokens of [colors].
  static List<MapImage> of(QnColors colors) => [
    MapImage(
      name: star,
      size: const Size.square(starSize),
      version: colors.brightness,
      paint: (canvas, _) => paintStar(canvas, colors),
    ),
    for (final (name, level) in [
      (warn, StatusLevel.warn),
      (danger, StatusLevel.danger),
    ])
      MapImage(
        name: name,
        size: const Size.square(badgeSize),
        version: colors.brightness,
        paint: (canvas, _) => paintBadge(canvas, level, colors),
      ),
  ];
}

/// Draws the origin's star in a square of [starSize], a pixel below the middle,
/// where it looks centred.
void paintStar(Canvas canvas, QnColors colors) {
  const half = starSize / 2;
  final star = Path()
    ..addPolygon([
      for (final (:x, :y) in starPoints(
        half,
        half + 1,
        outer: half - 2,
        inner: starSize / 5,
      ))
        Offset(x, y),
    ], true);
  canvas
    ..drawPath(star, Paint()..color = colors.accent)
    ..drawPath(
      star,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = 1.5
        ..color = colors.background,
    );
}

/// Draws a badge in a square of [badgeSize]: a triangle for a warning, a cross
/// for a failure, nothing for the other levels.
void paintBadge(Canvas canvas, StatusLevel level, QnColors colors) {
  final line = Paint()
    ..style = PaintingStyle.stroke
    ..strokeJoin = StrokeJoin.round
    ..strokeCap = StrokeCap.round;
  switch (level) {
    case StatusLevel.warn:
      final triangle = Path()
        ..moveTo(4.5, 0.8)
        ..lineTo(8.4, 8.2)
        ..lineTo(0.6, 8.2)
        ..close();
      canvas
        ..drawPath(triangle, Paint()..color = colors.warn)
        ..drawPath(
          triangle,
          line
            ..strokeWidth = 1
            ..color = colors.background,
        );
    case StatusLevel.danger:
      final cross = Path()
        ..moveTo(2, 2)
        ..lineTo(7, 7)
        ..moveTo(7, 2)
        ..lineTo(2, 7);
      canvas
        ..drawPath(
          cross,
          line
            ..strokeWidth = 3.4
            ..color = colors.background,
        )
        ..drawPath(
          cross,
          line
            ..strokeWidth = 1.8
            ..color = colors.danger,
        );
    case StatusLevel.ok || StatusLevel.none:
  }
}
