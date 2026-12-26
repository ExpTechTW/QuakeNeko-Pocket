import 'dart:convert';
import 'dart:ui' show Brightness;

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/app/theme/qn_colors.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/features/map/domain/map_marks.dart';
import 'package:quakeneko_pocket/features/map/presentation/locate_overlay.dart';
import 'package:quakeneko_pocket/features/map/presentation/mark_shapes.dart';
import 'package:quakeneko_pocket/shared/map/map_layers.dart';
import 'package:quakeneko_pocket/shared/map/map_style.dart';

import '../map_fixtures.dart';

void main() {
  const themes = [QnColors.dark, QnColors.light];
  List<StyleLayer> layersIn(QnColors colors) =>
      locateLayers(colors, codeSize: 10, numberSize: 11);
  StyleLayer layer(QnColors colors, String id) =>
      layersIn(colors).firstWhere((item) => item['id'] == id);
  Map<String, Object?> paint(QnColors colors, String id) =>
      layer(colors, id)['paint']! as Map<String, Object?>;
  List<Map<String, Object?>> properties(GeoJson data) => [
    for (final feature in data['features']! as List<Object?>)
      (feature! as Map<String, Object?>)['properties']! as Map<String, Object?>,
  ];

  test('the layers are the desktop\'s, with the labels on top', () {
    expect(layersIn(QnColors.dark).map((item) => item['id']), [
      'catalog',
      'catalog-loaded',
      'auto',
      'auto-newest',
      'auto-opened',
      'workspace',
      'workspace-current',
      'arrival-s',
      'arrival-p',
      'arrival-erh',
      'origin-erh',
      'origin-erh-line',
      'stations-mag-ring',
      'stations-located-ring',
      'stations',
      'stations-health',
      'reference',
      'origin',
      'station-codes',
      'workspace-labels',
    ]);
  });

  test('a layer that needs a font has a source to itself', () {
    final layers = layersIn(QnColors.dark);
    final fonts = {
      for (final layer in layers)
        if (jsonEncode(layer).contains('text-font')) layer['source'],
    };
    expect(fonts, {MapSource.codes, MapSource.numbers});
    for (final layer in layers) {
      if (fonts.contains(layer['source'])) {
        expect(jsonEncode(layer), contains('text-font'));
      }
    }
  });

  test('the accent is for the current event alone', () {
    for (final colors in themes) {
      final accent = OverlayInk(colors).accent;
      expect(
        [
          for (final layer in layersIn(colors))
            if (jsonEncode(layer).contains(accent)) layer['id'],
        ],
        [
          'catalog-loaded',
          'auto-opened',
          'workspace-current',
          'origin-erh',
          'origin-erh-line',
          // The number of the current event.
          'workspace-labels',
        ],
      );
    }
  });

  test('every colour is a token of the theme', () {
    for (final colors in themes) {
      final ink = OverlayInk(colors);
      final allowed = {
        ink.accent,
        ink.muted,
        ink.foreground,
        ink.background,
        ink.phaseP,
        ink.phaseS,
        ink.ok,
        ink.warn,
        ink.danger,
        mapTransparent,
      };
      final used = RegExp(r'#[0-9a-fA-F]{3,8}\b|rgba?\([^)]*\)')
          .allMatches(jsonEncode(layersIn(colors)))
          .map((match) => match[0]);
      expect(used.toSet().difference(allowed), isEmpty);
    }
    expect(
      OverlayInk(QnColors.dark).phaseS,
      isNot(OverlayInk(QnColors.light).phaseS),
    );
  });

  test('an automatic event is solid when final and outlined while open', () {
    for (final colors in themes) {
      final ink = OverlayInk(colors);
      const finished = [
        '==',
        ['get', 'final'],
        true,
      ];
      expect(paint(colors, 'auto')['circle-color'], [
        'case',
        finished,
        ink.foreground,
        mapTransparent,
      ]);
      expect(paint(colors, 'auto')['circle-stroke-color'], [
        'case',
        finished,
        ink.background,
        ink.foreground,
      ]);
      expect(paint(colors, 'auto-newest')['circle-color'], mapTransparent);
      expect(
        paint(colors, 'auto-newest')['circle-stroke-color'],
        ink.foreground,
      );
    }
  });

  test('the arrival circles have the colours of the picks', () {
    for (final colors in themes) {
      final ink = OverlayInk(colors);
      expect(paint(colors, 'arrival-p')['line-color'], ink.phaseP);
      expect(paint(colors, 'arrival-s')['line-color'], ink.phaseS);
      expect(paint(colors, 'arrival-s')['line-dasharray'], [5, 3]);
      expect(paint(colors, 'arrival-p'), isNot(contains('line-dasharray')));
    }
  });

  test('the images are the star and the two badges, drawn per theme', () {
    final dark = MarkImages.of(QnColors.dark);
    expect(dark.map((image) => image.name), [
      MarkImages.star,
      MarkImages.warn,
      MarkImages.danger,
    ]);
    expect(MarkImages.of(QnColors.dark), dark);
    expect(MarkImages.of(QnColors.light), isNot(dark));
    expect(QnColors.dark.brightness, Brightness.dark);
    final names = jsonEncode(layersIn(QnColors.dark));
    for (final image in dark) {
      expect(names, contains(image.name));
    }
  });

  test('the star stays inside its square, a pixel below the middle', () {
    const half = starSize / 2;
    final points = starPoints(
      half,
      half + 1,
      outer: half - 2,
      inner: starSize / 5,
    );
    expect(points, hasLength(10));
    expect(points.first.x, closeTo(half, 1e-6));
    expect(points.first.y, closeTo(3, 1e-6));
    for (final (:x, :y) in points) {
      expect(x, inInclusiveRange(0, starSize));
      expect(y, inInclusiveRange(0, starSize));
    }
  });

  test('a station says how it is drawn, and its code apart', () {
    final marks = stationMarks(
      [nacb, yhnb, sslb],
      shown: {'TW.NACB'},
      forLocation: {'TW.NACB'},
      qc: {'TW.YHNB': 'dead'},
    );
    expect(properties(stationCollection(marks)), [
      {
        'code': 'TW.NACB',
        'shown': true,
        'health': 'none',
        'use': 'used',
        'located': true,
      },
      {
        'code': 'TW.YHNB',
        'shown': false,
        'health': 'none',
        'use': 'excluded',
        'located': false,
      },
    ]);
    expect(properties(codeCollection(marks)), [
      {'text': 'NACB', 'use': 'used'},
      {'text': 'YHNB', 'use': 'excluded'},
    ]);
  });

  test('the origin brings its error circle and the catalogue\'s place', () {
    List<Object?> kinds(EventView? event) => [
      for (final item in properties(originCollection(event))) item['kind'],
    ];
    expect(kinds(null), isEmpty);
    expect(kinds(eventOf()), isEmpty);
    expect(
      kinds(eventOf({'origin': originJson(), 'reference': referenceJson()})),
      ['erh', 'origin', 'reference'],
    );
    expect(kinds(eventOf({'origin': originJson(erh: null)})), ['origin']);
    expect(kinds(eventOf({'reference': referenceJson()})), ['reference']);
  });

  test('the number of an event stands clear of its circle', () {
    final marks = workspaceMarks([
      workspaceEvent('small', 1, magnitude: 1),
      workspaceEvent('big', 2, magnitude: 9),
    ], currentId: 'big');
    final numbers = properties(numberCollection(marks));
    expect({for (final item in numbers) item['text']}, {'#1', '#2'});
    int gap(String text) =>
        numbers.firstWhere((item) => item['text'] == text)['gap']! as int;
    expect(gap('#2'), greaterThan(gap('#1')));
    expect(
      numbers.firstWhere((item) => item['text'] == '#2')['current'],
      isTrue,
    );
  });
}
