import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart' show RenderRepaintBoundary;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/display/spectro_palette.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/wave/spectro_texture.dart';
import 'package:quakeneko_pocket/shared/wave/time_axis.dart';
import 'package:quakeneko_pocket/shared/wave/wave_plot.dart';
import 'package:quakeneko_pocket/shared/wave/xy_chrome.dart';

import '../../support/frames.dart';

QnfrGrid _grid({
  int k0 = 0,
  int cols = 200,
  int revision = 1,
  int? patchK0,
  int? patchCols,
  int? patchBase,
}) => QnfrGrid(
  k0: k0,
  dt: 1,
  cols: cols,
  bins: 4,
  fMin: 0,
  fMax: 10,
  fNyq: 10,
  dbMin: 0,
  dbMax: 100,
  hasPayload: true,
  freqTicks: const [],
  revision: revision,
  patchK0: patchK0,
  patchCols: patchCols,
  patchBase: patchBase,
);

QnfrXy _spectrum() => QnfrXy(
  kind: QnfrXyKind.spectra,
  xMin: 0.1,
  xMax: 10,
  yMin: -200,
  yMax: -80,
  xLog: true,
  xLabel: 'axis.frequency_hz',
  yLabel: 'axis.psd_acceleration',
  units: QnfrXyUnits.values.first,
  missing: const [],
  t0: 0,
  t1: 60,
  channels: const ['TW.NACB..BHZ'],
  filter: null,
  welch: const QnfrWelch(segmentS: 20, overlap: 0.5, segments: 5),
  response: QnfrXyResponse.removed,
  peak: (1, -100),
  references: const [
    QnfrXyCurve(name: 'NLNM', points: [(0.1, -180), (10, -170)]),
  ],
  event: null,
  samples: Float32List.fromList([0.1, -150, 1, -100, 10, -140]),
);

void main() {
  group('the pictures of a spectrogram', () {
    late SpectroTexture texture;
    late Float32List cells;

    void update(QnfrGrid grid, {double dbMax = 100}) => texture.update(
      grid,
      cells,
      palette: SpectroPalette.inferno,
      dbMin: 0,
      dbMax: dbMax,
    );

    setUp(() {
      texture = SpectroTexture();
      cells = Float32List.fromList(List.generate(800, (i) => i % 100));
    });
    tearDown(() => texture.dispose());

    test('are made once per tile, and not again for the same grid', () {
      update(_grid());
      expect(texture.debugUploads, 4);
      update(_grid());
      expect(texture.debugUploads, 4);
    });

    test('of a patch are only the tiles it touches', () {
      update(_grid());
      cells[199 * 4] = 7;
      update(_grid(revision: 2, patchK0: 199, patchCols: 1, patchBase: 1));
      expect(texture.debugUploads, 5);
    });

    test('of a patch that was missed are found by comparing', () {
      update(_grid());
      cells[0] = 7;
      cells[199 * 4] = 7;
      // The patch of column 0 was never seen here.
      update(_grid(revision: 3, patchK0: 199, patchCols: 1, patchBase: 2));
      expect(texture.debugUploads, 6);
    });

    test('move with their time when the window moves on', () {
      update(_grid());
      cells = Float32List.fromList([
        ...cells.sublist(4),
        for (var bin = 0; bin < 4; bin++) 50,
      ]);
      update(_grid(k0: 1, revision: 2));
      // The first lost a column, the last gained one.
      expect(texture.debugUploads, 6);
    });

    test('arrive later, and are told of', () async {
      final arrived = Completer<void>();
      var count = 0;
      final own = SpectroTexture(
        onPicture: () {
          if (++count == 4) arrived.complete();
        },
      );
      addTearDown(own.dispose);
      own.update(
        _grid(),
        cells,
        palette: SpectroPalette.inferno,
        dbMin: 0,
        dbMax: 100,
      );
      expect(count, 0);
      await arrived.future;
      final recorder = ui.PictureRecorder();
      own.paint(
        ui.Canvas(recorder),
        const Rect.fromLTWH(0, 0, 200, 4),
        const PlotEdges(0, 200),
        1,
      );
      final picture = recorder.endRecording();
      final image = await picture.toImage(200, 4);
      final bytes = await image.toByteData();
      picture.dispose();
      image.dispose();
      // The lowest bin is centred on the second line from below: the first is
      // half a bin of 0 Hz, which no cell covers.
      final lut = spectroPaletteLut(SpectroPalette.inferno);
      final level = (41 * 2.55).round();
      expect(
        bytes!.buffer.asUint8List((2 * 200 + 10) * 4, 4),
        lut.buffer.asUint8List(level * 4, 4),
      );
    });

    test('are all made anew for other colours', () {
      update(_grid());
      update(_grid(), dbMax: 50);
      expect(texture.debugUploads, 8);
    });
  });

  group('the plot', () {
    late ValueNotifier<PlotEdges> edges;
    late ScrollController scroll;

    setUp(() {
      edges = ValueNotifier(const PlotEdges(0, 60));
      scroll = ScrollController();
    });
    tearDown(() {
      edges.dispose();
      scroll.dispose();
    });

    final rows = [
      for (var i = 0; i < 10; i++)
        frameRow(
          'TW.A$i..BHZ',
          samples: [
            for (var k = 0; k < 600; k++) ...[-0.5, 0.5],
          ],
        ),
    ];

    Future<WavePlotState> pump(
      WidgetTester tester,
      QnfrFrame frame, {
      double rowHeight = 50,
    }) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: qnThemeData(brightness: Brightness.dark),
          home: Stack(
            children: [
              Positioned.fill(
                child: WavePlot(
                  frame: frame,
                  edges: edges,
                  rowHeight: rowHeight,
                  scroll: scroll,
                ),
              ),
              Positioned.fill(
                child: ListView.builder(
                  controller: scroll,
                  itemExtent: rowHeight,
                  itemCount: frame.rows.length,
                  itemBuilder: (_, _) => const SizedBox(),
                ),
              ),
            ],
          ),
        ),
      );
      return tester.state(find.byType(WavePlot));
    }

    testWidgets('prepares only rows in view, once', (tester) async {
      tester.view
        ..physicalSize = const Size(400, 200)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final state = await pump(tester, frameOf(rows));
      expect(state.debugMeshBuilds, 4);

      // A live edge moves the plot and prepares nothing.
      for (var i = 1; i <= 20; i++) {
        edges.value = PlotEdges(i * 0.2, 60);
        await tester.pump();
      }
      expect(state.debugMeshBuilds, 4);

      scroll.jumpTo(100);
      await tester.pump();
      expect(state.debugMeshBuilds, 6);
      scroll.jumpTo(0);
      await tester.pump();
      expect(state.debugMeshBuilds, 6);

      // Another span is another width of every column.
      edges.value = const PlotEdges(0, 30);
      await tester.pump();
      expect(state.debugMeshBuilds, 10);
    });

    testWidgets('puts a column at its time', (tester) async {
      tester.view
        ..physicalSize = const Size(600, 100)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      // One second of samples at 30 s, as high as the row.
      final row = frameRow(
        'TW.A..BHZ',
        samples: [
          for (var k = 0; k < 10; k++) ...[-1, 1],
        ],
      );
      await pump(tester, frameOf([row], k0: 300), rowHeight: 100);
      Future<Color> pixel(int x) async {
        final boundary = tester.renderObject<RenderRepaintBoundary>(
          find.descendant(
            of: find.byType(WavePlot),
            matching: find.byType(RepaintBoundary),
          ),
        );
        final bytes = await tester.runAsync(() async {
          final image = await boundary.toImage();
          final data = await image.toByteData(
            format: ui.ImageByteFormat.rawRgba,
          );
          image.dispose();
          return data;
        });
        final at = (30 * 600 + x) * 4;
        return Color.fromARGB(
          bytes!.getUint8(at + 3),
          bytes.getUint8(at),
          bytes.getUint8(at + 1),
          bytes.getUint8(at + 2),
        );
      }

      expect((await pixel(305)).a, 1);
      expect((await pixel(295)).a, 0);
      expect((await pixel(315)).a, 0);
      edges.value = const PlotEdges(10, 60);
      await tester.pump();
      expect((await pixel(205)).a, 1);
      expect((await pixel(305)).a, 0);
    });
  });

  testWidgets('an axis and an XY row fit in any size', (tester) async {
    final edges = ValueNotifier(const PlotEdges(0, 60));
    addTearDown(edges.dispose);
    final xy = _spectrum();
    final row = frameRow(
      'TW.NACB..BHZ',
      mode: QnfrMode.xy,
      samples: xy.samples,
      xy: xy,
    );
    final frame = frameOf([row]);
    addTearDown(tester.view.reset);
    for (final size in const [
      Size(200, 60),
      Size(320, 180),
      Size(700, 300),
      Size(1200, 700),
    ]) {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      await tester.pumpWidget(
        MaterialApp(
          theme: qnThemeData(brightness: Brightness.light),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Column(
            children: [
              Expanded(
                child: LayoutBuilder(
                  builder: (context, box) => Stack(
                    fit: StackFit.expand,
                    children: [
                      WavePlot(
                        frame: frame,
                        edges: edges,
                        rowHeight: box.maxHeight,
                      ),
                      XyChrome(row: row, offsetSeconds: 28800),
                    ],
                  ),
                ),
              ),
              TimeAxis(
                edges: edges,
                offsetSeconds: 28800,
                ticks: const [
                  QnfrTick(t: 0, major: true, label: '08:00:00'),
                  QnfrTick(t: 30, major: true, label: '08:00:30'),
                ],
              ),
            ],
          ),
        ),
      );
      expect(tester.takeException(), isNull, reason: '$size');
    }
    expect(find.textContaining('NACB BHZ'), findsOneWidget);
    expect(find.text('NLNM'), findsOneWidget);
  });
}
