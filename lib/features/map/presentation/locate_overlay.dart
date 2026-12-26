/// The map's location mode as style layers and GeoJSON.
library;

import 'package:quakeneko_pocket/app/theme/qn_colors.dart';
import 'package:quakeneko_pocket/core/display/channels.dart' show LatLon;
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/features/map/domain/map_marks.dart';
import 'package:quakeneko_pocket/features/map/presentation/mark_shapes.dart';
import 'package:quakeneko_pocket/shared/map/map_layers.dart';
import 'package:quakeneko_pocket/shared/map/map_style.dart';

/// The GeoJSON sources of the location mode.
abstract final class MapSource {
  /// The catalogue's earthquakes.
  static const String catalog = 'catalog';

  /// The automatic events.
  static const String automatic = 'auto';

  /// The events of the workspace.
  static const String workspace = 'workspace';

  /// The arrival circles.
  static const String circles = 'circles';

  /// The current event: origin, error circle and catalogue place.
  static const String origin = 'origin';

  /// The stations.
  static const String stations = 'stations';

  /// The codes beside the stations. A source of their own: a source draws none
  /// of its layers while one of them waits for a font, and the font comes from
  /// the network, so offline the stations would go with their codes.
  static const String codes = 'station-codes';

  /// The numbers beside the events of the workspace, apart for the same reason.
  static const String numbers = 'workspace-labels';
}

/// How far right of its dot a station code starts.
const double codeOffset = 8;

const _everywhere = {'icon-allow-overlap': true, 'icon-ignore-placement': true};

List<Object> _is(String property, Object value) => [
  '==',
  ['get', property],
  value,
];

StyleLayer _circle(
  String id,
  String source,
  Map<String, Object> paint, {
  List<Object>? filter,
}) => {
  'id': id,
  'type': 'circle',
  'source': source,
  'filter': ?filter,
  'paint': paint,
};

StyleLayer _line(
  String id,
  String source,
  Map<String, Object> paint, {
  required List<Object> filter,
}) => {
  'id': id,
  'type': 'line',
  'source': source,
  'filter': filter,
  'paint': paint,
};

/// The layers of the location mode, bottom to top, in the tokens of [colors].
/// Codes are written [codeSize] px large and event numbers [numberSize].
List<StyleLayer> locateLayers(
  QnColors colors, {
  required double codeSize,
  required double numberSize,
}) {
  final ink = OverlayInk(colors);
  const radius = ['get', 'radius'];
  List<Object> outside(double gap) => ['+', radius, gap];
  List<Object> dense(double few) => [
    'case',
    const ['get', 'dense'],
    denseLine.width,
    few,
  ];
  List<Object> faint(double few) => [
    'case',
    const ['get', 'dense'],
    denseLine.opacity,
    few,
  ];
  final shown = _is('shown', true);
  final finished = _is('final', true);
  Map<String, Object> halo(String color) => {
    'text-color': color,
    'text-halo-color': ink.background,
    'text-halo-width': 1.2,
  };
  Map<String, Object> text(double size) => {
    'text-font': mapFont,
    'text-size': size,
    'text-allow-overlap': true,
    'text-ignore-placement': true,
  };
  return [
    _circle('catalog', MapSource.catalog, {
      'circle-radius': radius,
      'circle-color': ink.muted,
      'circle-opacity': catalogMark.fill,
      'circle-stroke-width': catalogMark.ring,
      'circle-stroke-color': ink.foreground,
      'circle-stroke-opacity': catalogMark.ringOpacity,
    }),
    _circle('catalog-loaded', MapSource.catalog, {
      'circle-radius': outside(sourceRing.gap),
      'circle-color': mapTransparent,
      'circle-stroke-width': sourceRing.ring,
      'circle-stroke-color': ink.accent,
    }, filter: _is('loaded', true)),
    _circle('auto', MapSource.automatic, {
      'circle-radius': radius,
      'circle-color': ['case', finished, ink.foreground, mapTransparent],
      'circle-opacity': autoMark.fill,
      'circle-stroke-width': [
        'case',
        finished,
        autoMark.finalRing,
        autoMark.openRing,
      ],
      'circle-stroke-color': ['case', finished, ink.background, ink.foreground],
    }),
    _circle('auto-newest', MapSource.automatic, {
      'circle-radius': outside(newestHalo.gap),
      'circle-color': mapTransparent,
      'circle-stroke-width': newestHalo.ring,
      'circle-stroke-color': ink.foreground,
      'circle-stroke-opacity': newestHalo.ringOpacity,
    }, filter: _is('newest', true)),
    _circle('auto-opened', MapSource.automatic, {
      'circle-radius': outside(sourceRing.gap),
      'circle-color': mapTransparent,
      'circle-stroke-width': sourceRing.ring,
      'circle-stroke-color': ink.accent,
    }, filter: _is('opened', true)),
    _circle('workspace', MapSource.workspace, {
      'circle-radius': radius,
      'circle-color': ink.muted,
      'circle-opacity': workspaceMark.fill,
      'circle-stroke-width': workspaceMark.ring,
      'circle-stroke-color': ink.muted,
    }, filter: _is('current', false)),
    _circle('workspace-current', MapSource.workspace, {
      'circle-radius': radius,
      'circle-color': ink.accent,
      'circle-opacity': currentMark.fill,
      'circle-stroke-width': currentMark.ring,
      'circle-stroke-color': ink.accent,
    }, filter: _is('current', true)),
    _line('arrival-s', MapSource.circles, {
      'line-color': ink.phaseS,
      'line-dasharray': arrivalLine.dash,
      'line-width': dense(arrivalLine.width),
      'line-opacity': faint(arrivalLine.opacityS),
    }, filter: _is('phase', 'S')),
    _line('arrival-p', MapSource.circles, {
      'line-color': ink.phaseP,
      'line-width': dense(arrivalLine.width),
      'line-opacity': faint(arrivalLine.opacityP),
    }, filter: _is('phase', 'P')),
    _line('arrival-erh', MapSource.circles, {
      'line-color': ink.foreground,
      'line-dasharray': const [1.5, 2.5],
      'line-width': 1,
      'line-opacity': 0.7,
    }, filter: _is('kind', 'erh')),
    {
      'id': 'origin-erh',
      'type': 'fill',
      'source': MapSource.origin,
      'filter': _is('kind', 'erh'),
      'paint': {'fill-color': ink.accent, 'fill-opacity': errorCircle.fill},
    },
    _line('origin-erh-line', MapSource.origin, {
      'line-color': ink.accent,
      'line-dasharray': errorCircle.dash,
      'line-width': errorCircle.width,
    }, filter: _is('kind', 'erh')),
    _circle('stations-mag-ring', MapSource.stations, {
      'circle-radius': magnitudeHalo.radius,
      'circle-color': ink.foreground,
      'circle-opacity': magnitudeHaloFill,
      'circle-stroke-width': magnitudeHalo.ring,
      'circle-stroke-color': ink.foreground,
      'circle-stroke-opacity': magnitudeHalo.ringOpacity,
    }, filter: _is('use', StationUse.magnitude.name)),
    _circle('stations-located-ring', MapSource.stations, {
      'circle-radius': locatedRing.radius,
      'circle-color': mapTransparent,
      'circle-stroke-width': locatedRing.ring,
      'circle-stroke-color': ink.foreground,
      'circle-stroke-opacity': locatedRing.ringOpacity,
    }, filter: _is('located', true)),
    _circle('stations', MapSource.stations, {
      'circle-radius': ['case', shown, stationDot.radius, hollowDot.radius],
      'circle-color': ['case', shown, ink.foreground, mapTransparent],
      'circle-stroke-width': stationDot.ring,
      'circle-stroke-color': [
        'match',
        const ['get', 'health'],
        'ok',
        ink.ok,
        'warn',
        ink.warn,
        'danger',
        ink.danger,
        ink.muted,
      ],
      'circle-stroke-opacity': [
        'case',
        shown,
        stationDot.ringOpacity,
        hollowDot.ringOpacity,
      ],
    }),
    {
      'id': 'stations-health',
      'type': 'symbol',
      'source': MapSource.stations,
      'filter': ['any', _is('health', 'warn'), _is('health', 'danger')],
      'layout': {
        'icon-image': [
          'match',
          const ['get', 'health'],
          'warn',
          MarkImages.warn,
          MarkImages.danger,
        ],
        'icon-offset': const [badgeOffset, -badgeOffset],
        ..._everywhere,
      },
    },
    _circle('reference', MapSource.origin, {
      'circle-radius': referenceMark.radius,
      'circle-color': mapTransparent,
      'circle-stroke-width': referenceMark.ring,
      'circle-stroke-color': ink.foreground,
    }, filter: _is('kind', 'reference')),
    {
      'id': 'origin',
      'type': 'symbol',
      'source': MapSource.origin,
      'filter': _is('kind', 'origin'),
      'layout': const {'icon-image': MarkImages.star, ..._everywhere},
    },
    {
      'id': 'station-codes',
      'type': 'symbol',
      'source': MapSource.codes,
      'layout': {
        'text-field': const ['get', 'text'],
        ...text(codeSize),
        'text-anchor': 'left',
        'text-offset': [codeOffset / codeSize, 0],
      },
      'paint': {
        ...halo(ink.muted),
        'text-color': [
          'match',
          const ['get', 'use'],
          'excluded',
          ink.danger,
          ['magnitude', 'used'],
          ink.foreground,
          ink.muted,
        ],
      },
    },
    {
      'id': 'workspace-labels',
      'type': 'symbol',
      'source': MapSource.numbers,
      'layout': {
        'text-field': const ['get', 'text'],
        ...text(numberSize),
        'text-anchor': 'bottom-left',
        // Clear of the circle, whatever its size.
        'text-offset': [
          'step',
          const ['get', 'gap'],
          for (var gap = _leastGap; gap <= _mostGap; gap++) ...[
            if (gap > _leastGap) gap,
            [
              'literal',
              [gap / numberSize, -gap / numberSize],
            ],
          ],
        ],
      },
      'paint': {
        ...halo(ink.muted),
        'text-color': [
          'case',
          const ['get', 'current'],
          ink.accent,
          ink.muted,
        ],
      },
    },
  ];
}

const int _leastGap = 5;
const int _mostGap = 15;

/// How far from the centre of a circle of [radius] its number starts, right
/// and up.
int _numberGap(double radius) =>
    ((radius * 0.7).round() + 2).clamp(_leastGap, _mostGap);

/// The stations.
GeoJson stationCollection(Iterable<StationMark> marks) => featureCollection([
  for (final mark in marks)
    pointFeature(mark.at, {
      'code': mark.code,
      'shown': mark.shown,
      'health': mark.health.name,
      'use': mark.use.name,
      'located': mark.located,
    }),
]);

/// The text of a station's label: its code without the network.
String codeText(String code) => code.split('.').last;

/// The codes of the stations.
GeoJson codeCollection(Iterable<StationMark> marks) => featureCollection([
  for (final mark in marks)
    pointFeature(mark.at, {'text': codeText(mark.code), 'use': mark.use.name}),
]);

/// The catalogue's earthquakes.
GeoJson catalogCollection(Iterable<CatalogMark> marks) => featureCollection([
  for (final mark in marks)
    pointFeature(mark.at, {
      'id': mark.id,
      'radius': mark.radius,
      'loaded': mark.loaded,
    }),
]);

/// The automatic events.
GeoJson autoCollection(Iterable<AutoMark> marks) => featureCollection([
  for (final mark in marks)
    pointFeature(mark.at, {
      'id': mark.id,
      'radius': mark.radius,
      'final': mark.finished,
      'newest': mark.newest,
      'opened': mark.opened,
    }),
]);

/// The events of the workspace.
GeoJson workspaceCollection(Iterable<WorkspaceMark> marks) =>
    featureCollection([
      for (final mark in marks)
        pointFeature(mark.at, {
          'id': mark.id,
          'radius': mark.radius,
          'current': mark.current,
        }),
    ]);

/// The numbers of the events of the workspace.
GeoJson numberCollection(Iterable<WorkspaceMark> marks) => featureCollection([
  for (final mark in marks)
    pointFeature(mark.at, {
      'text': '#${mark.number}',
      'gap': _numberGap(mark.radius),
      'current': mark.current,
    }),
]);

/// The arrival circles, and the error circle of the monitor's event.
GeoJson circleCollection(
  ({List<ArrivalCircle> circles, ({LatLon at, double radiusKm})? erh}) found,
) => featureCollection([
  for (final circle in found.circles)
    lineFeature(circleRing(circle.at, circle.radiusKm, steps: 128), {
      'phase': circle.isP ? 'P' : 'S',
      'dense': circle.dense,
    }),
  if (found.erh case (:final at, :final radiusKm))
    lineFeature(circleRing(at, radiusKm), {'kind': 'erh'}),
]);

/// The current event's origin with its error circle, and the catalogue's place.
GeoJson originCollection(EventView? event) => featureCollection([
  if (originPlace(event) case final at?) ...[
    if (originErhKm(event) case final radius?)
      polygonFeature(circleRing(at, radius), {'kind': 'erh'}),
    pointFeature(at, {'kind': 'origin'}),
  ],
  if (referencePlace(event) case final at?)
    pointFeature(at, {'kind': 'reference'}),
]);
