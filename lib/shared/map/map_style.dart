/// The base map: ExpTech's vector tiles, alone or with relief or streets, in
/// the desktop's colours.
///
/// The style is data. [mapStyle] puts an overlay's layers over the base, and
/// the map widget only hands the result to MapLibre.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_colors.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart' show MapBase;
import 'package:quakeneko_pocket/shared/map/map_layers.dart';

export 'package:quakeneko_pocket/core/engine/model/config.dart' show MapBase;

const String _tiles = 'https://static.lb.exptech.dev/api/v1/map';

/// The vector base map: the layers `global`, `city` and `town`.
const String basemapTiles = '$_tiles/tiles/{z}/{x}/{y}.pbf';

/// Terrain as Mapbox RGB tiles.
const String terrainTiles = '$_tiles/terrain/{z}/{x}/{y}.png';

/// The streets of Taiwan, from OpenStreetMap. `gsi` is the route's name.
const String streetTiles = '$_tiles/gsi/{z}/{x}/{y}.pbf';

/// Where MapLibre Native gets its letters. The desktop's map draws them with
/// the browser's fonts; the native one needs them as files, and drops the
/// whole tile of a symbol layer it has none for.
const String mapGlyphs =
    'https://cdn.jsdelivr.net/gh/exptechtw/map-assets/{fontstack}/{range}.pbf';

/// The one font [mapGlyphs] serves that every label uses.
const List<String> mapFont = ['Noto Sans TC Regular'];

/// Nothing, in the style language.
const String mapTransparent = 'rgba(0,0,0,0)';

/// Who made the data of [base]. It has to be on the map.
String mapAttribution(MapBase base) => switch (base) {
  MapBase.streets =>
    '\u00a9 OpenStreetMap contributors \u00a9 OpenMapTiles \u00a9 ExpTech',
  MapBase.standard || MapBase.terrain => '\u00a9 ExpTech',
};

/// An opaque [color] in the style language.
String mapColor(Color color) {
  final rgb = color.toARGB32() & 0xFFFFFF;
  return '#${rgb.toRadixString(16).padLeft(6, '0').toUpperCase()}';
}

typedef _Palette = ({
  String background,
  String fill,
  String outline,
  String townOutline,
});

const _Palette _dark = (
  background: '#1F2025',
  fill: '#3F4045',
  outline: '#A9B4BC',
  townOutline: '#6A6B72',
);

const _Palette _light = (
  background: '#E0E0E0',
  fill: '#ADADAD',
  outline: '#6B6B6B',
  townOutline: '#9A9A9A',
);

_Palette _palette(Brightness theme) =>
    theme == Brightness.dark ? _dark : _light;

Color _parse(String hex) =>
    Color(0xFF000000 | int.parse(hex.substring(1), radix: 16));

/// The colours a mark can sit on in [theme]: the sea, then the land. A mark
/// below 3:1 on either gets a ring.
List<Color> basemapSurfaces(Brightness theme) {
  final palette = _palette(theme);
  return [_parse(palette.background), _parse(palette.fill)];
}

/// The colours the overlays draw with, as the style language writes them.
///
/// The accent is the current event only: its star, its error circle, and the
/// ring on the catalogue or automatic event it came from. The arrival circles
/// take the phase colours of picks and not of theoretical arrivals, because an
/// observed time gives their radius.
@immutable
class OverlayInk {
  /// The tokens of [colors].
  OverlayInk(QnColors colors)
    : accent = mapColor(colors.accent),
      muted = mapColor(colors.mutedForeground),
      foreground = mapColor(colors.foreground),
      background = mapColor(colors.background),
      phaseP = mapColor(colors.phaseP),
      phaseS = mapColor(colors.phaseS),
      ok = mapColor(colors.ok),
      warn = mapColor(colors.warn),
      danger = mapColor(colors.danger);

  /// The current event.
  final String accent;

  /// Reference data.
  final String muted;

  /// Marks and text.
  final String foreground;

  /// What outlines a mark.
  final String background;

  /// P.
  final String phaseP;

  /// S.
  final String phaseS;

  /// A healthy station.
  final String ok;

  /// A station with something to know.
  final String warn;

  /// A broken station.
  final String danger;
}

const List<Object> _name = [
  'coalesce',
  ['get', 'name'],
  ['get', 'name:en'],
  ['get', 'name_int'],
];

List<StyleLayer> _streetLayers(Brightness theme) {
  String color(String dark, String light) =>
      theme == Brightness.dark ? dark : light;
  final halo = color('#212837', '#F2F3F5');
  final text = color('#E8ECF2', '#25282E');
  return [
    {
      'id': 'gsi-landcover',
      'type': 'fill',
      'source': 'gsi',
      'source-layer': 'landcover',
      'paint': {
        'fill-color': [
          'match',
          ['get', 'class'],
          'wood',
          color('#1F3324', '#CFE3CA'),
          'grass',
          color('#233A26', '#DBE8C9'),
          color('#212C22', '#E5E8DD'),
        ],
        'fill-opacity': 0.9,
      },
    },
    {
      'id': 'gsi-landuse',
      'type': 'fill',
      'source': 'gsi',
      'source-layer': 'landuse',
      'paint': {
        'fill-color': [
          'match',
          ['get', 'class'],
          'residential',
          color('#242830', '#E3E1DD'),
          'commercial',
          color('#332226', '#EADADC'),
          'industrial',
          color('#2A2436', '#DDD8E8'),
          'military',
          color('#2F2B33', '#D8D4DC'),
          'school',
          color('#332F1F', '#ECE6CC'),
          'university',
          color('#332F1F', '#ECE6CC'),
          'cemetery',
          color('#1F2C22', '#D6E4D7'),
          color('#242830', '#E3E1DD'),
        ],
        'fill-opacity': 0.85,
      },
    },
    {
      'id': 'gsi-aeroway-fill',
      'type': 'fill',
      'source': 'gsi',
      'source-layer': 'aeroway',
      'filter': [
        'in',
        ['get', 'class'],
        [
          'literal',
          ['apron', 'aerodrome', 'heliport'],
        ],
      ],
      'paint': {'fill-color': color('#2E2C3D', '#DEDCE8')},
    },
    {
      'id': 'gsi-aeroway-line',
      'type': 'line',
      'source': 'gsi',
      'source-layer': 'aeroway',
      'filter': [
        'in',
        ['get', 'class'],
        [
          'literal',
          ['runway', 'taxiway'],
        ],
      ],
      'paint': {
        'line-color': color('#5B5578', '#8F89A7'),
        'line-width': [
          'match',
          ['get', 'class'],
          'runway',
          8,
          3,
        ],
      },
    },
    {
      'id': 'gsi-water',
      'type': 'fill',
      'source': 'gsi',
      'source-layer': 'water',
      'paint': {'fill-color': 'rgba(0, 0, 0, 0)'},
    },
    {
      'id': 'gsi-waterway',
      'type': 'line',
      'source': 'gsi',
      'source-layer': 'waterway',
      'paint': {
        'line-color': color('#2F6089', '#5F96C4'),
        'line-width': [
          'match',
          ['get', 'class'],
          'river',
          2.5,
          'stream',
          1.2,
          1,
        ],
      },
    },
    {
      'id': 'gsi-building',
      'type': 'fill',
      'source': 'gsi',
      'source-layer': 'building',
      'minzoom': 13,
      'paint': {
        'fill-color': color('#3A3A3F', '#D3D0CC'),
        'fill-outline-color': color('#55555C', '#AAA59F'),
      },
    },
    {
      'id': 'gsi-transportation-case',
      'type': 'line',
      'source': 'gsi',
      'source-layer': 'transportation',
      'filter': [
        '!=',
        ['get', 'class'],
        'ferry',
      ],
      'layout': {'line-cap': 'round', 'line-join': 'round'},
      'paint': {
        'line-color': color('#0C0E14', '#FFFFFF'),
        'line-width': [
          'interpolate',
          ['linear'],
          ['zoom'],
          8,
          [
            'match',
            ['get', 'class'],
            'motorway',
            1.2,
            'trunk',
            1,
            'primary',
            0.8,
            0.4,
          ],
          16,
          [
            'match',
            ['get', 'class'],
            'motorway',
            14,
            'trunk',
            11,
            'primary',
            9,
            [
              'match',
              ['get', 'class'],
              'service',
              3,
              'path',
              2,
              6,
            ],
          ],
        ],
      },
    },
    {
      'id': 'gsi-transportation',
      'type': 'line',
      'source': 'gsi',
      'source-layer': 'transportation',
      'filter': [
        '!=',
        ['get', 'class'],
        'ferry',
      ],
      'layout': {'line-cap': 'round', 'line-join': 'round'},
      'paint': {
        'line-color': [
          'match',
          ['get', 'class'],
          'motorway',
          color('#E8A33D', '#D4851F'),
          'trunk',
          color('#D99A4E', '#C7822D'),
          'primary',
          color('#C99A5F', '#B88942'),
          'secondary',
          color('#8F7A4F', '#9A8157'),
          'rail',
          color('#7A7A82', '#77777D'),
          'service',
          color('#3D3D44', '#C7C4BE'),
          'path',
          color('#5F5540', '#A89467'),
          color('#4A4A52', '#B7B3AD'),
        ],
        'line-width': [
          'interpolate',
          ['linear'],
          ['zoom'],
          8,
          [
            'match',
            ['get', 'class'],
            'motorway',
            1,
            'trunk',
            0.8,
            'primary',
            0.6,
            0.3,
          ],
          16,
          [
            'match',
            ['get', 'class'],
            'motorway',
            11,
            'trunk',
            8,
            'primary',
            6.5,
            [
              'match',
              ['get', 'class'],
              'service',
              1.5,
              'path',
              1,
              4,
            ],
          ],
        ],
      },
    },
    {
      'id': 'gsi-transportation-name',
      'type': 'symbol',
      'source': 'gsi',
      'source-layer': 'transportation_name',
      'minzoom': 13,
      'layout': {
        'symbol-placement': 'line',
        'text-field': _name,
        'text-font': mapFont,
        'text-size': 11,
      },
      'paint': {
        'text-color': color('#D9B877', '#725B25'),
        'text-halo-color': halo,
        'text-halo-width': 1.2,
      },
    },
    {
      'id': 'gsi-water-name',
      'type': 'symbol',
      'source': 'gsi',
      'source-layer': 'water_name',
      'layout': {
        'text-field': _name,
        'text-font': mapFont,
        'text-size': 12,
        'text-letter-spacing': 0.05,
      },
      'paint': {
        'text-color': color('#7CB3DE', '#326D9A'),
        'text-halo-color': halo,
        'text-halo-width': 1.2,
      },
    },
    {
      'id': 'gsi-mountain-peak',
      'type': 'symbol',
      'source': 'gsi',
      'source-layer': 'mountain_peak',
      'layout': {
        'text-field': [
          'format',
          _name,
          {},
          '\n',
          {},
          [
            'concat',
            [
              'to-string',
              ['get', 'ele'],
            ],
            'm',
          ],
          {'font-scale': 0.85},
        ],
        'text-font': mapFont,
        'text-size': 12,
        'text-anchor': 'top',
        'text-offset': [0, 0.4],
        'text-justify': 'center',
      },
      'paint': {
        'text-color': color('#D99A6C', '#875332'),
        'text-halo-color': halo,
        'text-halo-width': 1.4,
      },
    },
    {
      'id': 'gsi-aerodrome-label',
      'type': 'symbol',
      'source': 'gsi',
      'source-layer': 'aerodrome_label',
      'layout': {'text-field': _name, 'text-font': mapFont, 'text-size': 13},
      'paint': {
        'text-color': color('#A89ADB', '#66539C'),
        'text-halo-color': halo,
        'text-halo-width': 1.4,
      },
    },
    {
      'id': 'gsi-place',
      'type': 'symbol',
      'source': 'gsi',
      'source-layer': 'place',
      'layout': {
        'text-field': _name,
        'text-font': mapFont,
        'text-size': [
          'match',
          ['get', 'class'],
          'country',
          18,
          'city',
          15,
          'town',
          13,
          'village',
          11,
          10,
        ],
      },
      'paint': {
        'text-color': text,
        'text-halo-color': halo,
        'text-halo-width': 1.4,
      },
    },
    {
      'id': 'gsi-poi',
      'type': 'symbol',
      'source': 'gsi',
      'source-layer': 'poi',
      'minzoom': 14,
      'layout': {
        'text-field': _name,
        'text-font': mapFont,
        'text-size': 10,
        'text-offset': [0, 0.6],
        'text-anchor': 'top',
      },
      'paint': {
        'text-color': color('#A9B4C2', '#555D68'),
        'text-halo-color': halo,
        'text-halo-width': 1,
      },
    },
    {
      'id': 'gsi-housenumber',
      'type': 'symbol',
      'source': 'gsi',
      'source-layer': 'housenumber',
      'minzoom': 16,
      'layout': {
        'text-field': ['get', 'housenumber'],
        'text-font': mapFont,
        'text-size': 9,
      },
      'paint': {'text-color': color('#9A958A', '#6F6A5F')},
    },
  ];
}

List<StyleLayer> _baseLayers(_Palette palette) => [
  {
    'id': 'background',
    'type': 'background',
    'paint': {'background-color': palette.background},
  },
  for (final (id, sourceLayer) in const [
    ('global', 'global'),
    ('county', 'city'),
    ('town', 'town'),
  ])
    {
      'id': id,
      'type': 'fill',
      'source': 'map',
      'source-layer': sourceLayer,
      'paint': {'fill-color': palette.fill, 'fill-opacity': 1},
    },
];

List<StyleLayer> _borderLayers(_Palette palette) => [
  {
    'id': 'town-outline',
    'type': 'line',
    'source': 'map',
    'source-layer': 'town',
    'paint': {
      'line-color': palette.townOutline,
      'line-width': 0.4,
      'line-opacity': 0.7,
    },
  },
  {
    'id': 'county-outline',
    'type': 'line',
    'source': 'map',
    'source-layer': 'city',
    'paint': {'line-color': palette.outline, 'line-width': 1},
  },
];

const StyleLayer _hillshade = {
  'id': 'terrain-hillshade',
  'type': 'hillshade',
  'source': 'terrain',
  'paint': {
    'hillshade-illumination-direction': 335,
    'hillshade-exaggeration': 0.3,
    'hillshade-shadow-color': '#000000',
    'hillshade-highlight-color': '#FFFFFF',
    'hillshade-accent-color': '#000000',
  },
};

/// The style of [base] in [theme], with [overlay] over it. The sources of the
/// overlay are in it without data: the map widget writes that.
Map<String, Object?> mapStyle(
  MapBase base,
  Brightness theme, {
  MapOverlay overlay = MapOverlay.none,
}) {
  final palette = _palette(theme);
  return {
    'version': 8,
    'name': 'ExpTech',
    'glyphs': mapGlyphs,
    // A mark that changes, changes at once.
    'transition': {'duration': 0, 'delay': 0},
    'sources': {
      'map': {
        'type': 'vector',
        'tiles': const [basemapTiles],
        'minzoom': 0,
        'maxzoom': 9,
      },
      if (base == MapBase.terrain)
        'terrain': {
          'type': 'raster-dem',
          'tiles': const [terrainTiles],
          'encoding': 'mapbox',
          'tileSize': 512,
          'minzoom': 0,
          'maxzoom': 11,
          'bounds': const [110, 10, 132, 35],
        },
      if (base == MapBase.streets)
        'gsi': {
          'type': 'vector',
          'tiles': const [streetTiles],
          'minzoom': 0,
          'maxzoom': 14,
          'bounds': const [114.28579, 10.32677, 122.3283, 26.43722],
        },
      for (final id in overlay.sources.keys)
        id: {'type': 'geojson', 'data': emptyCollection},
    },
    'layers': [
      ..._baseLayers(palette),
      if (base == MapBase.terrain) _hillshade,
      if (base == MapBase.streets) ..._streetLayers(theme),
      ..._borderLayers(palette),
      ...overlay.layers,
    ],
  };
}
