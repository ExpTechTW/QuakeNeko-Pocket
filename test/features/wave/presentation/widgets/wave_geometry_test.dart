import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_geometry.dart';

void main() {
  test('column x matches the desktop clip placement', () {
    // columnPlacement(900, 1, 900, 100) → col0 = -1, colW = 0.02.
    // Pixel x = (clip + 1) / 2 * width, so a 200 px plot starts at 0
    // and one column is 2 px wide.
    const width = 200.0;
    final origin = columnX(
      k: 900,
      dt: 1,
      left: 900,
      span: 100,
      width: width,
      lo: 0,
      hi: 1,
    );
    expect(origin, isNotNull);
    expect(origin!.x0, 0);
    expect(origin.x1, 2);

    // k = 910 sits 10 s into the same window: clip col0 = -0.8, pixel x = 20.
    final later = columnX(
      k: 910,
      dt: 1,
      left: 900,
      span: 100,
      width: width,
      lo: -1,
      hi: 1,
    );
    expect(later!.x0, 20);
    expect(later.x1, 22);
  });

  test('non-finite columns are omitted', () {
    expect(
      columnX(
        k: 1,
        dt: 1,
        left: 0,
        span: 10,
        width: 100,
        lo: double.nan,
        hi: 1,
      ),
      isNull,
    );
    expect(
      columnX(
        k: 1,
        dt: 1,
        left: 0,
        span: 10,
        width: 100,
        lo: 1,
        hi: double.nan,
      ),
      isNull,
    );
    expect(
      columnX(
        k: 1,
        dt: 1,
        left: 0,
        span: 10,
        width: 100,
        lo: double.infinity,
        hi: 1,
      ),
      isNull,
    );
  });

  test('value y maps the row ends and a flat range stays finite', () {
    expect(valueY(value: -2, yMin: -2, yMax: 2, top: 10, bottom: 90), 90);
    expect(valueY(value: 2, yMin: -2, yMax: 2, top: 10, bottom: 90), 10);
    expect(valueY(value: 0, yMin: -2, yMax: 2, top: 10, bottom: 90), 50);
    // yMin == yMax must not divide by zero. The sample sits on the midline.
    expect(valueY(value: 5, yMin: 1, yMax: 1, top: 0, bottom: 40), 20);
    expect(valueY(value: double.nan, yMin: 0, yMax: 1, top: 0, bottom: 40), 20);
  });

  test('live right edge moves with elapsed time and a fixed window does not', () {
    // Desktop liveEdges: now 1000, 500 ms after arrival, span 100 → left 900.5.
    final live = waveWindow(
      live: true,
      spanS: 100,
      frameNow: 1000,
      fixedT1: 1000,
      elapsedS: 0.5,
    );
    expect(live.right, 1000.5);
    expect(live.left, 900.5);

    final fixed = waveWindow(
      live: false,
      spanS: 100,
      fixedT1: 1000,
      frameNow: 1000,
      elapsedS: 5,
    );
    expect(fixed.right, 1000);
    expect(fixed.left, 900);

    final fromFrame = waveWindow(
      live: false,
      spanS: 50,
      frameT1: 2000,
      frameNow: 2000,
      elapsedS: 3,
    );
    expect(fromFrame.right, 2000);
    expect(fromFrame.left, 1950);
  });

  test('overlapping tick labels keep the line and hide the text', () {
    final placed = placeWaveTicks(
      left: 0,
      right: 100,
      plotWidth: 100,
      minGap: 8,
      ticks: const [
        WaveTickInput(t: 50, major: true, label: 'cccc', labelWidth: 30),
        WaveTickInput(t: 0, major: true, label: 'aaaa', labelWidth: 30),
        WaveTickInput(t: 20, major: true, label: 'bbbb', labelWidth: 30),
        WaveTickInput(t: 40, major: false, label: '', labelWidth: 0),
        WaveTickInput(t: 90, major: true, label: 'dddd', labelWidth: 30),
        WaveTickInput(t: 120, major: true, label: 'late', labelWidth: 20),
      ],
    );
    expect(placed.map((tick) => tick.t), [0, 20, 40, 50, 90]);
    expect(placed.map((tick) => tick.showLabel), [
      true,
      false,
      false,
      true,
      false,
    ]);
    expect(placed[3].x, 50);
    expect(placed[3].labelX, 54);
  });

  test('coverage spans map to x and held or awaiting draw nothing', () {
    final empty = coverageX(
      state: 'empty',
      t0: 10,
      t1: 30,
      left: 0,
      span: 100,
      width: 200,
    );
    expect(empty!.kind, WaveCoverageKind.empty);
    expect(empty.x0, 20);
    expect(empty.x1, 60);

    expect(coverageKindOf('unknown'), WaveCoverageKind.empty);
    expect(coverageKindOf('failed'), WaveCoverageKind.failed);
    expect(coverageKindOf('loading'), WaveCoverageKind.loading);
    expect(coverageKindOf('held'), isNull);
    expect(coverageKindOf('awaiting'), isNull);
    expect(
      coverageX(
        state: 'awaiting',
        t0: 0,
        t1: 10,
        left: 0,
        span: 100,
        width: 200,
      ),
      isNull,
    );
    expect(
      coverageX(state: 'held', t0: 0, t1: 10, left: 0, span: 100, width: 200),
      isNull,
    );
  });

  test('left snaps to a whole device pixel', () {
    // 100 s across 1000 device px is 0.1 s per pixel.
    expect(snapLeft(10.04, 100, 1000), closeTo(10.0, 1e-9));
    expect(snapLeft(10.06, 100, 1000), closeTo(10.1, 1e-9));
    expect(snapLeft(10.04, 0, 1000), 10.04);
    expect(snapLeft(10.04, 100, 0), 10.04);
    expect(snapLeft(double.nan, 100, 1000), isNaN);

    const span = 100.0;
    const devicePx = 1000.0;
    const dt = 0.37;
    double phase(double left) {
      final x = (5 * dt - snapLeft(left, span, devicePx)) / (span / devicePx);
      return x - x.floorToDouble();
    }

    final first = phase(0.013);
    for (final left in [0.21, 0.5, 3.333, 17.08]) {
      expect(phase(left), closeTo(first, 1e-6));
    }

    final snapped = snapLeft(900.06, 100, 1000);
    final column = columnX(
      k: 900,
      dt: 1,
      left: snapped,
      span: 100,
      width: 200,
      lo: 0,
      hi: 1,
    );
    // 900.06 snaps to 900.1, so column 900 starts 0.1 s before the plot.
    expect(column!.x0, closeTo(-0.2, 1e-6));
  });

  test('anchor x puts the anchor on the right edge', () {
    expect(anchorX(t: 1000, anchor: 1000, span: 100, width: 200), 200);
    expect(anchorX(t: 900, anchor: 1000, span: 100, width: 200), 0);
    // Column 900 covers [900, 901). Its centre matches columnX when the
    // window starts one span before the anchor.
    final column = columnX(
      k: 900,
      dt: 1,
      left: 900,
      span: 100,
      width: 200,
      lo: 0,
      hi: 1,
    );
    final centre = anchorX(t: 900.5, anchor: 1000, span: 100, width: 200);
    expect(centre, closeTo(column!.x0 + (column.x1 - column.x0) / 2, 1e-9));
    expect(anchorX(t: 1, anchor: 1, span: 0, width: 10), isNaN);
    expect(anchorX(t: double.nan, anchor: 1, span: 10, width: 10), isNaN);
  });

  test('shift snaps to a whole device pixel', () {
    // 1 s of a 4 s span across 11 px is 2.75 logical px.
    // 2.75 * dpr 2.75 = 7.5625 device px, which rounds to 8, then back to 8/2.75.
    const dpr = 2.75;
    final shift = snapShiftPx(
      elapsedS: 1,
      spanS: 4,
      width: 11,
      devicePixelRatio: dpr,
    );
    expect(shift, closeTo(8 / dpr, 1e-12));
    expect(shift * dpr, closeTo(8, 1e-9));

    // 4 logical px * 2.75 = 11 device px, already whole.
    final aligned = snapShiftPx(
      elapsedS: 4,
      spanS: 11,
      width: 11,
      devicePixelRatio: dpr,
    );
    expect(aligned, closeTo(4, 1e-12));
    expect(aligned * dpr, closeTo(11, 1e-9));

    expect(
      snapShiftPx(elapsedS: 1, spanS: 0, width: 11, devicePixelRatio: dpr),
      0,
    );
    expect(
      snapShiftPx(
        elapsedS: double.nan,
        spanS: 4,
        width: 11,
        devicePixelRatio: dpr,
      ),
      0,
    );
  });

  test('short label keeps the station and the component', () {
    expect(rowShortLabel('TW.NACB..BHZ'), 'NACB BHZ');
    expect(rowShortLabel('TW.NACB.00.BHZ'), 'NACB BHZ');
    expect(rowShortLabel('NACB'), 'NACB');
  });
}
