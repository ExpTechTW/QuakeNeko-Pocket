import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../../support/frames.dart';

QnfrRow _row(QnfrMode mode, List<double> samples) =>
    frameRow('TW.NACB..BHZ', mode: mode, samples: samples);

QnfrFrame _frame(QnfrRow row) =>
    frameOf([row], t0: 900, t1: 910, dt: 0.5, k0: 1800);

void main() {
  test('a channel on one line', () {
    expect(rowParts('TW.NACB..BHZ'), (station: 'NACB', channel: 'BHZ'));
    expect(rowParts('IU.TATO.00.BHZ'), (station: 'TATO', channel: 'BHZ'));
    expect(rowLabel('TW.NACB..BHZ'), 'NACB BHZ');
    expect(rowLabel('IU.TATO.00.BHZ'), 'TATO BHZ');
    expect(rowLabel('NACB'), 'NACB');
  });

  test('the clock is the epoch plus a fixed offset', () {
    expect(formatClock(0, 0), '00:00:00');
    expect(
      formatClock(1700000000, 8 * 3600),
      formatClock(1700000000 + 8 * 3600, 0),
    );
    expect(formatClock(-1, 0), '23:59:59');
    expect(formatClock(double.nan, 0), '—');
  });

  test('a value', () {
    expect(formatValue(1.234), '1.23');
    expect(formatValue(0), '0.00');
    expect(formatValue(1234), '1.23e+3');
    expect(formatValue(-0.001), '-1.00e-3');
    expect(formatValue(double.nan), '—');
  });

  test("a row's scale fits in five characters", () {
    expect(
      [
        3520.0,
        -3520.0,
        1234567.0,
        2.5e9,
        999600.0,
        999.7,
        352.4,
        12.34,
        1.234,
        10.0,
        0.0123,
        0.0042,
        0.0,
        double.nan,
      ].map(formatScale),
      [
        '3.5k',
        '-3.5k',
        '1.2M',
        '2.5G',
        '1M',
        '1k',
        '352',
        '12',
        '1.2',
        '10',
        '0.012',
        '4.2e-3',
        '0',
        '—',
      ],
    );
  });

  test('a length is in hours, minutes or seconds', () {
    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(formatSpan(5.2, l10n), l10n.waveSeconds(n: '5.2'));
    expect(formatSpan(57, l10n), l10n.heliMinutes(n: '1'));
    expect(formatSpan(150, l10n), l10n.heliMinutes(n: '2.5'));
    expect(formatSpan(3420, l10n), l10n.heliHours(n: '1'));
    expect(formatSpan(5400, l10n), l10n.heliHours(n: '1.5'));
    expect(formatSpan(double.nan, l10n), l10n.waveSeconds(n: '0'));
  });

  test('a probability has two decimals, or a dash', () {
    expect(probabilityText(0.4249), '0.42');
    expect(probabilityText(null), '—');
    expect(probabilityText(double.nan), '—');
  });

  test('the value under a time', () {
    final columns = _row(QnfrMode.columns, [1, 2, 3, 5, double.nan, 4]);
    final frame = _frame(columns);
    expect(sampleValue(frame, columns, 900.2), 1.5);
    expect(sampleValue(frame, columns, 900.5), 4);
    expect(sampleValue(frame, columns, 901.1), isNull);
    expect(sampleValue(frame, columns, 899.9), isNull);
    expect(sampleValue(frame, columns, 901.5), isNull);

    final line = _row(QnfrMode.polyline, [0, 1, 1, 2, 2, double.nan]);
    expect(sampleValue(_frame(line), line, 900.4), 1);
    expect(sampleValue(_frame(line), line, 901.9), 2);
    final grid = _row(QnfrMode.spectrogram, [0, 1]);
    expect(sampleValue(_frame(grid), grid, 900), isNull);
  });
}
