import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/chart_axis.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/features/helicorder/domain/helicorder.dart';

import '../../../support/frames.dart';
import '../../../support/spectro_frames.dart';

const _lines = <double>[1000, 1900, 2800, 3700];

QnfrCoverage _span(CoverageState state, [double t0 = 0, double t1 = 900]) =>
    QnfrCoverage(state: state, t0: t0, t1: t1);

void main() {
  test('line labels keep clear of each other and start with the first', () {
    expect(labelStep(28, 10), 1);
    expect(labelStep(14, 10), 1);
    expect(labelStep(13.9, 10), 2);
    expect(labelStep(7, 10), 2);
    expect(labelStep(4, 10), 4);
    expect(labelStep(0, 10), maxLines);
    // Larger type takes more lines.
    expect(labelStep(14, 14), 2);
  });

  test('a new day is written though its line has no turn', () {
    const labels = [
      '12-24 22:00', '22:15', '22:30', '22:45', '23:00', '23:15', //
      '23:30', '23:45', '12-25 00:00', '00:15', '00:30', '00:45',
    ];
    expect(writtenLabels(labels, 1), [for (var i = 0; i < 12; i++) i]);
    // Every third is 0, 3, 6, 9: the ones beside midnight give way.
    expect(writtenLabels(labels, 3), [0, 3, 8]);
    // Two dates too close: the later one names the day of what follows.
    expect(writtenLabels(['12-24 23:45', '12-25 00:00', '00:15', '00:30'], 3), [
      1,
    ]);
    expect(writtenLabels(['', ''], 1), isEmpty);
    expect(writtenLabels(const [], 3), isEmpty);
  });

  test('a fraction of a line is a time', () {
    expect(lineTime(1700000000, 0.25, 900), 1700000225);
    expect(lineTime(100, 0, 900), 100);
    expect(lineTime(100, 1, 600), 700);
    expect(lineTime(100, 1.4, 600), 700);
    expect(lineTime(100, -0.2, 600), 100);
  });

  test('the now line stays inside its line', () {
    expect(nowOffset(300, 10, 900), 310);
    expect(nowOffset(890, 20, 900), 900);
    expect(nowOffset(5, -10, 900), 0);
    expect(nowOffset(0, 0, 0), 0);
  });

  test('the first channel is the first vertical one', () {
    Station station(String sta, List<String> chas) => Station(
      net: 'TW',
      sta: sta,
      name: '',
      channels: [for (final cha in chas) StationChannel(loc: '', cha: cha)],
    );
    expect(
      defaultChannel([
        station('KMNB', ['BHE', 'BHN']),
        station('NACB', ['BHZ', 'BHN']),
      ]),
      'TW.NACB..BHZ',
    );
    expect(
      defaultChannel([
        station('KMNB', ['BHE', 'BHN']),
      ]),
      'TW.KMNB..BHE',
    );
    expect(defaultChannel(const []), isNull);
  });

  test('the engine draws 288 lines at most', () {
    expect(lineCount(12, 15), 48);
    expect(lineCount(24, 5), 288);
    expect(lineCount(48, 5), 288);
    expect(lineCount(48, 0), 1);
    expect(heliSpanSeconds(2, 300), 7200);
    expect(heliSpanSeconds(48, 3600), 172800);
    // 48 h of 5-minute lines is cut to 24 h.
    expect(heliSpanSeconds(48, 300), 86400);
    expect(heliSpanSeconds(12, 0), 0);
  });

  test('a finger reads the line under it, clamped to the plot', () {
    expect(pointerTime(_lines, 900, 0.5, 0.1), 1450);
    expect(pointerTime(_lines, 900, 0.25, 0.3), 2125);
    expect(pointerTime(_lines, 900, 0, 0.99), 3700);
    expect(pointerTime(_lines, 900, 1.5, 2), 4600);
    expect(pointerTime(_lines, 900, -1, -0.5), 1000);
    expect(pointerTime(const [], 900, 0.5, 0.5), isNull);
    expect(pointerTime(_lines, 0, 0.5, 0.5), isNull);
    expect(pointerTime(_lines, 900, double.nan, 0.5), isNull);
  });

  test('a mark is drawn on every line it touches', () {
    expect(bandSegments(_lines, 900, 1225, 1450), [
      (line: 0, x0: 0.25, x1: 0.5),
    ]);
    // Across the break between two lines.
    expect(bandSegments(_lines, 900, 2575, 3025), [
      (line: 1, x0: 0.75, x1: 1.0),
      (line: 2, x0: 0.0, x1: 0.25),
    ]);
    // Longer than a line: the middle one is covered whole.
    expect(bandSegments(_lines, 900, 1450, 3250), [
      (line: 0, x0: 0.5, x1: 1.0),
      (line: 1, x0: 0.0, x1: 1.0),
      (line: 2, x0: 0.0, x1: 0.5),
    ]);
    // Partly before the first line or after the last.
    expect(bandSegments(_lines, 900, 500, 1090), [(line: 0, x0: 0.0, x1: 0.1)]);
    expect(bandSegments(_lines, 900, 4510, 9000), [
      (line: 3, x0: 0.9, x1: 1.0),
    ]);
    // Off the plot, empty or reversed.
    expect(bandSegments(_lines, 900, 0, 1000), isEmpty);
    expect(bandSegments(_lines, 900, 4600, 5000), isEmpty);
    expect(bandSegments(_lines, 900, 2000, 2000), isEmpty);
    expect(bandSegments(_lines, 900, 2100, 2000), isEmpty);
    expect(bandSegments(_lines, 0, 1000, 2000), isEmpty);
  });

  test('an event stands on the line that holds its time', () {
    expect(markAt(_lines, 900, 1000), (line: 0, x: 0.0));
    expect(markAt(_lines, 900, 2125), (line: 1, x: 0.25));
    // The end of a line belongs to the next one.
    expect(markAt(_lines, 900, 1900), (line: 1, x: 0.0));
    expect(markAt(_lines, 900, 4600), isNull);
    expect(markAt(_lines, 900, 999), isNull);
    expect(markAt(_lines, 900, null), isNull);
    expect(markAt(_lines, 900, double.nan), isNull);
  });

  test('a mark covers five minutes around the time', () {
    final mark = markOf(5000);
    expect(mark, (t0: 4940.0, t1: 5240.0));
    expect(markTime(mark), 5000);
  });

  test('a scroll is a quarter span, and reaching now follows it again', () {
    final span = heliSpanSeconds(12, 900);
    expect(span, 43200);
    // Back from following now, and further.
    expect(scrollEnd(null, 100000, span, -1), 89200);
    expect(scrollEnd(89200, 100000, span, -1), 78400);
    expect(scrollEnd(78400, 100000, span, 1), 89200);
    // Forward onto or past now.
    expect(scrollEnd(89200, 100000, span, 1), isNull);
    expect(scrollEnd(95000, 100000, span, 1), isNull);
    expect(scrollEnd(null, 100000, span, 1), isNull);
    // The clock has moved on since the step back.
    expect(scrollEnd(89200, 100500, span, 1), isNull);
    // More than half a step short of now stays where it is.
    expect(scrollEnd(78400, 101000, span, 1), 89200);
    // Without a clock.
    expect(scrollEnd(null, double.nan, span, -1), isNull);
    expect(scrollEnd(50000, double.nan, span, 1), 60800);
  });

  test('a channel is named NET.STA LOC CHA', () {
    expect(channelText('TW.NACB..BHZ'), 'TW.NACB BHZ');
    expect(channelText('IU.TATO.00.BHZ'), 'IU.TATO 00 BHZ');
    expect(channelText('broken'), 'broken');
  });

  test('minute labels keep clear of each other and of the title', () {
    QnfrTick tick(double t, {String? label, bool major = true}) =>
        QnfrTick(t: t, major: major, label: label);
    final ticks = [
      for (final t in <double>[0, 300, 600]) tick(t, label: '${t ~/ 60}'),
    ];
    final axis = minuteAxis(
      [...ticks, tick(60, major: false)],
      lineS: 900,
      width: 600,
      charWidth: 6.5,
      reserve: 20,
    );
    expect(
      [for (final line in axis.lines) (line.x, line.major)],
      [(0.0, true), (40.0, false), (200.0, true), (400.0, true)],
    );
    expect(
      [for (final label in axis.labels) (label.text, label.left)],
      [('0', 0.0), ('5', 200 - 6.5 / 2), ('10', 400 - 6.5)],
    );
    // One that would reach the title is dropped, not squeezed.
    expect(580, greaterThan(600 - 20 - tickGap));
    final tight = minuteAxis(
      [tick(870, label: '14')],
      lineS: 900,
      width: 600,
      charWidth: 6.5,
      reserve: 20,
    );
    expect(tight.lines, hasLength(1));
    expect(tight.labels, isEmpty);
    final none = minuteAxis(
      ticks,
      lineS: 0,
      width: 600,
      charWidth: 6.5,
      reserve: 0,
    );
    expect(none.lines, isEmpty);
    expect(none.labels, isEmpty);
  });

  test('a page is empty only when every line is a confirmed gap', () {
    QnfrFrame page(List<List<QnfrCoverage>> lines) =>
        heliFrame([for (final spans in lines) frameRow('', coverage: spans)]);
    const empty = CoverageState.empty;
    const failed = CoverageState.failed;
    expect(
      confirmedGap(
        page([
          [_span(empty)],
          [_span(failed), _span(empty)],
        ]),
      ),
      isTrue,
    );
    // On its way, held, or not said.
    for (final state in [CoverageState.loading, CoverageState.held]) {
      expect(
        confirmedGap(
          page([
            [_span(empty)],
            [_span(state)],
          ]),
        ),
        isFalse,
      );
    }
    expect(
      confirmedGap(
        page([
          [_span(empty)],
          [],
        ]),
      ),
      isFalse,
    );
    expect(confirmedGap(page([])), isFalse);
  });

  test('stopped data is said with its age', () {
    const held = CoverageState.held;
    QnfrFrame page({int? nowLine = 1}) => heliFrame([
      frameRow('', coverage: [_span(held)]),
      frameRow('', coverage: [_span(held, 0, 100), _span(held, 200, 300)]),
    ], nowLine: nowLine);
    // The second line starts at 900, and its newest sample is at 1200.
    expect(stoppedAgeS(page(), 1200), isNull);
    expect(stoppedAgeS(page(), 1200 + 180), isNull);
    expect(stoppedAgeS(page(), 1200 + 181), 181);
    // A page of the past is not late.
    expect(stoppedAgeS(page(nowLine: null), 99999), isNull);
    // Nothing on the newest line: the line before it says it.
    expect(
      stoppedAgeS(
        heliFrame([
          frameRow('', coverage: [_span(held, 0, 800)]),
          frameRow('', coverage: [_span(CoverageState.empty, 0, 300)]),
        ], nowLine: 1),
        1200,
      ),
      400,
    );
    // Nothing at all is the other notice's to say.
    expect(stoppedAgeS(heliFrame([frameRow('')], nowLine: 0), 1200), isNull);
  });
}
