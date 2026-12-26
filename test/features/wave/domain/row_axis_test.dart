import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/spectro_palette.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/features/wave/domain/row_axis.dart';
import 'package:quakeneko_pocket/features/wave/domain/spectro_axis.dart';

import '../../../support/frames.dart';

QnfrRow _row(
  double yMin,
  double yMax, {
  QnfrMode mode = QnfrMode.columns,
  double rate = 100,
}) => frameRow('TW.A..BHZ', yMin: yMin, yMax: yMax, mode: mode, rate: rate);

QnfrGrid _grid({
  double fMin = 0,
  double fMax = 20,
  double fNyq = 20,
  int cols = 0,
  int bins = 0,
  List<double> ticks = const [],
}) => QnfrGrid(
  k0: 100,
  dt: 2,
  cols: cols,
  bins: bins,
  fMin: fMin,
  fMax: fMax,
  fNyq: fNyq,
  dbMin: 0,
  dbMax: 100,
  hasPayload: true,
  freqTicks: [
    for (final f in ticks) QnfrFreqTick(f: f, label: f.toStringAsFixed(0)),
  ],
);

void main() {
  group('the amplitude axis', () {
    List<String> texts(QnfrRow row, double rowPx, {bool withZero = true}) => [
      for (final tick in amplitudeTicks(
        row,
        rowPx: rowPx,
        insetPx: 3,
        labelPx: 13,
        withZero: withZero,
      ))
        tick.text,
    ];

    test('maps a value inside its margin', () {
      double? y(QnfrRow row, double value) =>
          valueY(row, value, rowPx: 106, insetPx: 3);
      expect(y(_row(-100, 100), 100), 3);
      expect(y(_row(-100, 100), -100), 103);
      expect(y(_row(-100, 100), 0), 53);
      expect(y(_row(-100, 100), 101), isNull);
      expect(y(_row(5, 5), 5), isNull);
    });

    test('writes a true minus sign', () {
      expect([3520.0, -3520.0, 0.0, -12.0].map(scaleTick), [
        '3.5k',
        '−3.5k',
        '0',
        '−12',
      ]);
    });

    test('labels the limits and zero of a tall row', () {
      final row = _row(-3400, 3600);
      final ticks = amplitudeTicks(row, rowPx: 100, insetPx: 3, labelPx: 13);
      expect(ticks.map((tick) => tick.text), ['3.6k', '0', '−3.4k']);
      // Each stays inside the row, moved off its edge by half a label.
      expect(ticks.first.center, 6.5);
      expect(ticks.last.center, 93.5);
      expect(ticks[1].center, closeTo(3 + 3600 / 7000 * 94, 1e-6));
      expect(texts(row, 59), isEmpty);
      expect(texts(_row(-1, 1, mode: QnfrMode.spectrogram), 100), isEmpty);
      expect(texts(_row(1, 1), 100), isEmpty);
      expect(texts(row, 100, withZero: false), ['3.6k', '−3.4k']);
      // Zero gives way to a limit it would land on.
      expect(texts(_row(-100, 9900), 100), ['9.9k', '−100']);
    });

    test('puts the unit beside the scale', () {
      expect(rowMeta(_row(-3500, 3500), 'counts'), (
        scale: '±3.5k counts',
        rate: '100 Hz',
      ));
      expect(rowMeta(_row(0, 100, rate: 20), 'counts'), (
        scale: '±50 counts',
        rate: '20 Hz',
      ));
      expect(rowMeta(_row(0, 1, mode: QnfrMode.spectrogram), 'counts'), (
        scale: null,
        rate: '100 Hz',
      ));
    });

    test('writes a whole rate as it is', () {
      expect([100.0, 12.5, 33.333, 0.0, -20.0, double.nan].map(rateText), [
        '100',
        '12.5',
        '33.3',
        '—',
        '—',
        '—',
      ]);
    });
  });

  group('a spectrogram', () {
    test('reads the nearest cell, the end bins included', () {
      // Two columns of 4 bins, 5 Hz apart: 5, 10, 15 and 20 Hz.
      final row = frameRow(
        'TW.A..BHZ',
        mode: QnfrMode.spectrogram,
        grid: _grid(cols: 2, bins: 4),
        samples: const [10, 11, 12, 13, 20, 21, 22, double.nan],
      );
      expect(spectroCell(row, 200, 0), (hz: 0.0, db: 10.0));
      expect(spectroCell(row, 201.9, 0.5), (hz: 10.0, db: 11.0));
      expect(spectroCell(row, 200, 1), (hz: 20.0, db: 13.0));
      expect(spectroCell(row, 202, 0.75).db, 22);
      expect(spectroCell(row, 202, 1).db, isNull);
      expect(spectroCell(row, 199.9, 0.5).db, isNull);
      expect(spectroCell(row, 204, 0.5).db, isNull);
      expect(spectroCell(row, double.nan, 0.5).db, isNull);
    });

    SpectroAxis axis(QnfrGrid grid, double rowPx, {String title = ''}) =>
        spectroAxis(grid, rowPx: rowPx, title: title, charPx: 6, labelPx: 12);

    test('keeps the highest frequency, with the unit when alone', () {
      final grid = _grid(ticks: const [0, 5, 10, 15, 20]);
      expect(axis(grid, 100).places.map((place) => place.text), [
        '20 Hz',
        '15',
        '10',
        '5',
        '0',
      ]);
      expect(axis(grid, 30).places.first.text, '20 Hz');
      expect(axis(grid, 30).places.length, lessThan(5));
      expect(axis(grid, 11).places, isEmpty);
    });

    test('keeps both edges of a passband', () {
      final places = axis(
        _grid(fMin: 1, fMax: 10, ticks: const [1, 2, 5, 10]),
        40,
      ).places;
      expect(places.first.text, '10 Hz');
      expect(places.last.text, '1');
    });

    test('has a title when the row is tall enough for it', () {
      final grid = _grid(ticks: const [0, 10, 20]);
      const title = 'Frequency (Hz)';
      final tall = axis(grid, 200, title: title);
      expect(tall.hasTitle, isTrue);
      expect(tall.places.first.text, '20');
      expect(tall.labelLeft, 18);
      expect(tall.width, 18 + labelWidthPx('20', 6) + 4);
      final short = axis(grid, 80, title: title);
      expect(short.hasTitle, isFalse);
      expect(short.labelLeft, 4);
      // Nothing to title before the first cells.
      expect(axis(_grid(), 200, title: title).hasTitle, isFalse);
    });

    test('fits the labels of its colour bar to the row', () {
      expect(colourBarLines(48, 12), 3);
      expect(colourBarLines(40, 12), 2);
      expect(colourBarLines(24, 12), 1);
      expect(colourBarLines(0, 12), 0);
    });
  });
}
