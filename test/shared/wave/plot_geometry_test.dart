import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/shared/wave/plot_edges.dart';
import 'package:quakeneko_pocket/shared/wave/plot_geometry.dart';

import '../../support/frames.dart';

void main() {
  test('edges place a time and read it back', () {
    const edges = PlotEdges(100, 50);
    expect(edges.xOf(125, 400), 200);
    expect(edges.timeAt(200, 400), 125);
    expect(edges.right, 150);
    expect(const PlotEdges.between(100, 150), edges);
    expect(PlotEdges.none.isValid, isFalse);
  });

  test('a snapped edge moves by whole device pixels', () {
    // 600 s over 1500 pixels: 0.4 s each.
    PlotEdges at(double left) => PlotEdges(left, 600).snapped(1500);
    expect(at(1000.1).left, closeTo(1000, 1e-9));
    expect(at(1000.1), at(1000.19));
    expect(at(1000.3).left - at(1000.1).left, closeTo(0.4, 1e-9));
    expect(at(1000.3).span, 600);
    expect(const PlotEdges(3.3, 0).snapped(100).left, 3.3);
    expect(const PlotEdges(3.3, 10).snapped(0).left, 3.3);
  });

  test('the margin is three device pixels, at most a tenth of the row', () {
    expect(traceInset(100, 1), 3);
    expect(traceInset(100, 3), 1);
    expect(traceInset(20, 1), 2);
    expect(traceInset(100, 0), 3);
  });

  test('a column spans its pair, a hole draws nothing', () {
    final quads = columnQuads(
      Float32List.fromList([-1, 1, double.nan, 1, 0, 0]),
      3,
      columnWidth: 2,
      mapY: valueMap(yMin: -1, yMax: 1, top: 10, bottom: 30),
      dpr: 2,
    );
    expect(quads, hasLength(16));
    // Top left and bottom right of the first.
    expect(quads.sublist(0, 2), [0, 10]);
    expect(quads[7], 30);
    expect(quads[6], closeTo(2.025, 1e-5));
    // The third pair is flat, and still seen.
    expect(quads[8], 4);
    expect(quads[15] - quads[9], closeTo(0.75, 1e-5));
    expect((quads[15] + quads[9]) / 2, closeTo(20, 1e-5));
  });

  test('a column is never thinner than a device pixel', () {
    final quads = columnQuads(
      Float32List.fromList([0, 1]),
      1,
      columnWidth: 0.1,
      mapY: (value) => value,
      dpr: 2,
    );
    expect(quads[2], greaterThanOrEqualTo(0.5));
  });

  test('a row without a range is drawn in its middle', () {
    final mapY = valueMap(yMin: 5, yMax: 5, top: 0, bottom: 40);
    expect(mapY(5), 20);
    expect(mapY(double.maxFinite), 20);
  });

  test('a line has a quad per stretch and breaks at a hole', () {
    final quads = lineQuads(
      Float32List.fromList([0, 0, 10, 0, double.nan, 0, 20, 0, 20, 10]),
      2,
    );
    expect(quads, hasLength(16));
    // Along x: half the width past both ends, and to both sides.
    expect(quads.sublist(0, 8), [-1, 1, 11, 1, -1, -1, 11, -1]);
    expect(lineQuads(Float32List.fromList([0, 0]), 2), isEmpty);
  });

  group('stretches without samples', () {
    List<CoverageSpan> spans(
      List<(CoverageState, double, double)> coverage, {
      QnfrMode mode = QnfrMode.columns,
      double spanS = 600,
    }) => coverageSpans(
      frameRow(
        'TW.NACB..BHZ',
        mode: mode,
        coverage: [
          for (final (state, t0, t1) in coverage)
            QnfrCoverage(state: state, t0: t0, t1: t1),
        ],
      ),
      spanS,
    );

    test('held samples and the ordinary delay draw nothing', () {
      expect(
        spans([
          (CoverageState.held, 0, 10),
          (CoverageState.empty, 10, 20),
          (CoverageState.failed, 20, 30),
          (CoverageState.loading, 30, 40),
          (CoverageState.unknown, 50, 60),
          (CoverageState.awaiting, 60, 70),
        ]),
        [
          (t0: 10.0, t1: 20.0, fill: CoverageFill.gap),
          (t0: 20.0, t1: 30.0, fill: CoverageFill.failed),
          (t0: 30.0, t1: 40.0, fill: CoverageFill.loading),
          (t0: 50.0, t1: 60.0, fill: CoverageFill.gap),
        ],
      );
    });

    test('single packets do not become a bar code', () {
      const packets = [
        (CoverageState.empty, 0.0, 5.0),
        (CoverageState.held, 5.0, 6.0),
        (CoverageState.empty, 6.0, 12.0),
      ];
      expect(spans(packets), hasLength(2));
      expect(spans(packets, mode: QnfrMode.spectrogram), [
        (t0: 0.0, t1: 12.0, fill: CoverageFill.gap),
      ]);
      expect(
        spans([(CoverageState.empty, 0, 5), (CoverageState.empty, 5.4, 6)]),
        hasLength(1),
      );
      expect(spans(packets, mode: QnfrMode.xy), isEmpty);
    });
  });

  test('a grid shows only its band, half a bin above each row', () {
    QnfrGrid grid(double fMin, double fMax, double fNyq) => QnfrGrid(
      k0: 0,
      dt: 1,
      cols: 1,
      bins: 100,
      fMin: fMin,
      fMax: fMax,
      fNyq: fNyq,
      dbMin: 0,
      dbMax: 1,
      hasPayload: true,
      freqTicks: const [],
    );
    expect(spectroSourceRows(grid(0, 50, 50)), (top: 0.5, height: 100.0));
    expect(spectroSourceRows(grid(0, 25, 50)), (top: 50.5, height: 50.0));
    expect(spectroSourceRows(grid(10, 20, 0)), (top: 0.5, height: 50.0));
  });
}
