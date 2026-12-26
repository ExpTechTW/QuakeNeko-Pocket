import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/spectro_db.dart';

import '../../support/frames.dart';
import '../../support/spectro_frames.dart';

void main() {
  test('rounds a range outwards, and refuses one that is none', () {
    expect(dbBounds(-120.4, -20.2), (min: -121, max: -20));
    expect(dbBounds(3, 3), isNull);
    expect(dbBounds(double.nan, 3), isNull);
    expect(dbBounds(double.infinity, double.negativeInfinity), isNull);
  });

  test('brings an asked range inside the limits', () {
    expect(clampDbBounds(-20.4, 60.6), (min: -20, max: 61));
    expect(clampDbBounds(-900, 900), (min: -240, max: 240));
    expect(clampDbBounds(900, 900), (min: 239, max: 240));
    expect(clampDbBounds(10, 10), isNull);
    expect(clampDbBounds(double.nan, 10), isNull);
  });

  test('a range beyond the sliders moves their ends', () {
    expect(dbSliderEnds(0, 100), (min: -160, max: 180));
    expect(dbSliderEnds(-171, 185), (min: -180, max: 200));
    expect(dbSliderEnds(-300, 300), (min: -240, max: 240));
  });

  test('reads each row and the whole of them from a frame', () {
    final ranges = SpectroRanges.of(
      frameOf([
        spectroRow('A', dbMin: 10.5, dbMax: 80),
        spectroRow('B', rate: 50, dbMin: -5, dbMax: 60.5),
        // No range yet.
        spectroRow('C', rate: 0, dbMax: 0),
        frameRow('D'),
      ]),
    );
    expect(ranges.byRow, {'A': (min: 10, max: 80), 'B': (min: -5, max: 61)});
    expect(ranges.all, (min: -5, max: 80));
    expect(ranges.rates, {'A': 100, 'B': 50, 'D': 100});
    expect(SpectroRanges.of(null).all, isNull);
    expect(ranges.same(SpectroRanges.of(null)), isFalse);
    // The same rounded ranges in the next frame: nothing to rebuild.
    expect(
      SpectroRanges.of(frameOf([spectroRow('A', dbMin: 1.2, dbMax: 9.9)])).same(
        SpectroRanges.of(frameOf([spectroRow('A', dbMin: 1.4, dbMax: 9.6)])),
      ),
      isTrue,
    );
  });

  test('says what a window length means at a sample rate', () {
    expect(spectroWindowHint(5, 100), '500 pts · Δf 0.20 Hz');
    expect(spectroWindowHint(0.25, 20), '8 pts · Δf 2.5 Hz');
    expect(spectroWindowHint(64, 100), '4096 pts · Δf 0.02 Hz');
    expect(spectroWindowHint(5, null), isNull);
    expect(spectroWindowHint(5, 0), isNull);
  });
}
