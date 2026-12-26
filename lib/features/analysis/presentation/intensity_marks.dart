/// The marks of the intensity mode as a layer of the map.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/display/intensity_scale.dart';
import 'package:quakeneko_pocket/features/analysis/domain/intensity.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';
import 'package:quakeneko_pocket/shared/ui/pointer_input.dart';

/// The source of the marks in the map's style.
const String intensitySource = 'intensity';

/// The one layer. It is the same in every state, so changing the mode, the
/// scale or the theme does not build the map's style again.
const List<StyleLayer> _layers = [
  {
    'id': 'intensity-marks',
    'type': 'symbol',
    'source': intensitySource,
    'layout': {
      'icon-image': ['get', 'icon'],
      'icon-allow-overlap': true,
      'icon-ignore-placement': true,
      'symbol-sort-key': ['get', 'rank'],
    },
  },
];

/// The layer without a mark: what the map draws outside the mode.
final MapOverlay noIntensityMarks = MapOverlay(
  layers: _layers,
  sources: {intensitySource: emptyCollection},
);

/// Whether a mark in [fill] needs a ring on the base map: it is under 3:1 on
/// its sea or on its land.
bool markNeedsRing(int fill, Brightness theme) =>
    basemapSurfaces(theme)
        .any((surface) => scaleNeedsRing(fill, surface.toARGB32()));

/// The marks of [points], as data for the map and for a touch.
///
/// A ball with its level is an image, one for each level that is there. The
/// map's own letters would need the raised signs in the font it downloads.
class IntensityMarks {
  /// [text] is the text of a level, at the size it is drawn in.
  IntensityMarks(this.points, {required this.colors, required this.text})
    : overlay = MapOverlay(
        layers: _layers,
        sources: {
          intensitySource: points.isEmpty
              ? emptyCollection
              : featureCollection([
                  for (final (:code, :at, :mark) in points)
                    pointFeature(at, {
                      'code': code,
                      'icon': _imageName(mark),
                      'rank': mark.rank,
                    }),
                ]),
        },
        images: [
          for (final mark in {
            for (final point in points) _imageName(point.mark): point.mark,
          }.values)
            _image(mark, colors, text),
        ],
      );

  /// The marked stations, the topmost last.
  final List<IntensityPoint> points;

  /// The theme.
  final QnColors colors;

  /// The text of a level.
  final TextStyle text;

  /// What the map draws.
  final MapOverlay overlay;

  /// The station whose mark was touched: the topmost one under the finger, or
  /// the nearest within reach of it, because a dot is smaller than a finger. A
  /// mouse has to be on it, or nearly.
  IntensityPoint? hit(MapTouch touch) {
    final finger = touch.projection.offsetOf(touch.at);
    IntensityPoint? near;
    var nearest = touch.mouse ? pointerReachPx : QnDensity.minTouch / 2;
    for (final point in points.reversed) {
      final away = (touch.projection.offsetOf(point.at) - finger).distance;
      if (away <= _diameter(point.mark, text) / 2 + 2) return point;
      if (away < nearest) (near, nearest) = (point, away);
    }
    return near;
  }
}

String _imageName(IntensityMark mark) =>
    'intensity ${mark.label ?? 'dot'} ${mark.style.bgHex}';

double _diameter(IntensityMark mark, TextStyle text) =>
    text.fontSize! * (mark.label == null ? 0.75 : 1.9);

/// Room around a mark for its ring and its shadow.
const double _margin = 4;

MapImage _image(IntensityMark mark, QnColors colors, TextStyle text) {
  final height = _diameter(mark, text);
  final style = text.copyWith(
    color: Color(mark.style.fg),
    fontWeight: FontWeight.w700,
    height: 1,
    fontFeatures: const [FontFeature.tabularFigures()],
  );
  TextPainter label() => TextPainter(
    text: TextSpan(text: mark.label, style: style),
    textDirection: TextDirection.ltr,
  )..layout();
  var width = height;
  if (mark.label != null) {
    final measured = label();
    width = math.max(width, measured.width.ceilToDouble() + 4);
    measured.dispose();
  }
  return MapImage(
    name: _imageName(mark),
    size: Size(width + 2 * _margin, height + 2 * _margin),
    version: (colors.brightness, text.fontSize, text.fontFamily),
    paint: (canvas, size) {
      final shape = RRect.fromRectAndRadius(
        (Offset.zero & size).deflate(_margin),
        Radius.circular(height / 2),
      );
      final ringed = markNeedsRing(mark.style.bg, colors.brightness);
      canvas
        ..drawRRect(
          shape.shift(const Offset(0, 1)),
          Paint()
            ..color = const Color(0x73000000)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1),
        )
        ..drawDRRect(
          shape.inflate(ringed ? scaleRing.width : 1),
          shape,
          Paint()
            ..color = ringed
                ? colors.foreground.withValues(alpha: scaleRing.opacity)
                : colors.background,
        )
        ..drawRRect(shape, Paint()..color = Color(mark.style.bg));
      if (mark.label == null) return;
      final painted = label();
      painted
        ..paint(canvas, shape.center - painted.size.center(Offset.zero))
        ..dispose();
    },
  );
}
