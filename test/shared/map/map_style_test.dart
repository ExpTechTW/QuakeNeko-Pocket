import 'dart:convert';
import 'dart:ui' show Brightness;

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/app/theme/qn_colors.dart';
import 'package:quakeneko_pocket/shared/map/map_layers.dart';
import 'package:quakeneko_pocket/shared/map/map_style.dart';

const tiles = 'https://static.lb.exptech.dev/api/v1/map/tiles/{z}/{x}/{y}.pbf';
const terrain =
    'https://static.lb.exptech.dev/api/v1/map/terrain/{z}/{x}/{y}.png';
const streets = 'https://static.lb.exptech.dev/api/v1/map/gsi/{z}/{x}/{y}.pbf';

/// The style as the native map reads it.
Map<String, dynamic> styleOf(
  MapBase base,
  Brightness theme, [
  MapOverlay overlay = MapOverlay.none,
]) =>
    jsonDecode(jsonEncode(mapStyle(base, theme, overlay: overlay)))
        as Map<String, dynamic>;

List<Map<String, dynamic>> layersOf(Map<String, dynamic> style) =>
    (style['layers'] as List<dynamic>).cast();

void main() {
  for (final theme in Brightness.values) {
    group('in ${theme.name}', () {
      test('standard is the base map alone', () {
        final style = styleOf(MapBase.standard, theme);
        final sources = style['sources'] as Map<String, dynamic>;
        expect(sources.keys, ['map']);
        expect(sources['map'], {
          'type': 'vector',
          'tiles': [tiles],
          'minzoom': 0,
          'maxzoom': 9,
        });
        expect(layersOf(style).map((layer) => layer['id']), [
          'background',
          'global',
          'county',
          'town',
          'town-outline',
          'county-outline',
        ]);
      });

      test('terrain adds one relief layer under the borders', () {
        final style = styleOf(MapBase.terrain, theme);
        final sources = style['sources'] as Map<String, dynamic>;
        expect(sources.keys, ['map', 'terrain']);
        expect(sources['terrain'], {
          'type': 'raster-dem',
          'tiles': [terrain],
          'encoding': 'mapbox',
          'tileSize': 512,
          'minzoom': 0,
          'maxzoom': 11,
          'bounds': [110, 10, 132, 35],
        });
        final layers = layersOf(style);
        final hills = layers.where((layer) => layer['type'] == 'hillshade');
        expect(hills.single['paint'], {
          'hillshade-shadow-color': '#000000',
          'hillshade-highlight-color': '#FFFFFF',
          'hillshade-accent-color': '#000000',
          'hillshade-exaggeration': 0.3,
          'hillshade-illumination-direction': 335,
        });
        expect(layers[4], hills.single);
      });

      test('streets adds the street tiles without parks and borders', () {
        final style = styleOf(MapBase.streets, theme);
        final sources = style['sources'] as Map<String, dynamic>;
        expect(sources.keys, ['map', 'gsi']);
        expect((sources['gsi'] as Map<String, dynamic>)['tiles'], [streets]);
        final drawn = [
          for (final layer in layersOf(style))
            if (layer['source'] == 'gsi') layer['source-layer'],
        ];
        expect(drawn, hasLength(16));
        expect(drawn, isNot(contains('park')));
        expect(drawn, isNot(contains('boundary')));
      });

      test('every label names the one font the glyphs have', () {
        final style = styleOf(MapBase.streets, theme);
        expect(style['glyphs'], mapGlyphs);
        final labels = [
          for (final layer in layersOf(style))
            if (layer['layout'] case final Map<String, dynamic> layout
                when layout.containsKey('text-field'))
              layout['text-font'],
        ];
        expect(labels, isNotEmpty);
        expect(labels, everyElement(mapFont));
      });

      test('ends with the overlay, whose sources start without data', () {
        final overlay = MapOverlay(
          layers: const [
            {'id': 'dots', 'type': 'circle', 'source': 'dots'},
            {'id': 'rings', 'type': 'circle', 'source': 'dots'},
          ],
          sources: {
            'dots': featureCollection([
              pointFeature((lat: 24, lon: 121), {'code': 'A'}),
            ]),
          },
        );
        for (final base in MapBase.values) {
          final style = styleOf(base, theme, overlay);
          expect(layersOf(style).reversed.take(2).map((layer) => layer['id']), [
            'rings',
            'dots',
          ]);
          expect((style['sources'] as Map<String, dynamic>)['dots'], {
            'type': 'geojson',
            'data': {'type': 'FeatureCollection', 'features': <Object>[]},
          });
        }
      });

      test('the overlay ink is the tokens', () {
        final colors = QnColors.of(theme);
        final ink = OverlayInk(colors);
        expect(ink.accent, mapColor(colors.accent));
        expect(ink.phaseP, isNot(mapColor(colors.phasePPred)));
        expect(ink.phaseS, isNot(mapColor(colors.phaseSPred)));
      });
    });
  }

  test('says who made the data, OpenStreetMap for the streets', () {
    expect(mapAttribution(MapBase.standard), '\u00a9 ExpTech');
    expect(
      mapAttribution(MapBase.streets),
      contains('\u00a9 OpenStreetMap contributors'),
    );
  });

  test('names the sea and the land as the surfaces of a mark', () {
    expect(basemapSurfaces(Brightness.dark).map(mapColor), [
      '#1F2025',
      '#3F4045',
    ]);
    expect(basemapSurfaces(Brightness.light).map(mapColor), [
      '#E0E0E0',
      '#ADADAD',
    ]);
  });

  test('writes GeoJSON with the longitude first', () {
    const a = (lat: 24.0, lon: 121.0);
    const b = (lat: 25.0, lon: 122.0);
    expect(pointFeature(a, {'n': 1}), {
      'type': 'Feature',
      'geometry': {
        'type': 'Point',
        'coordinates': [121.0, 24.0],
      },
      'properties': {'n': 1},
    });
    expect(lineFeature([a, b])['geometry'], {
      'type': 'LineString',
      'coordinates': [
        [121.0, 24.0],
        [122.0, 25.0],
      ],
    });
    expect(polygonFeature([a, b, a])['geometry'], {
      'type': 'Polygon',
      'coordinates': [
        [
          [121.0, 24.0],
          [122.0, 25.0],
          [121.0, 24.0],
        ],
      ],
    });
  });
}
