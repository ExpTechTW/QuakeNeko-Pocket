import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/intensity_scale.dart';
import 'package:quakeneko_pocket/core/engine/model/intensity.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';
import 'package:quakeneko_pocket/features/analysis/domain/intensity.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations_en.dart';

import '../intensity_fixtures.dart';

const _sevenSteps = [IntensityScaleId.cwa, IntensityScaleId.jma];
const _roman = [IntensityScaleId.mmi, IntensityScaleId.csis];

void main() {
  const dot = (label: null, style: belowScaleStyle, rank: -1);

  group('mark', () {
    test('is a ball for a felt CWA or JMA step, with raised signs', () {
      for (final scale in _sevenSteps) {
        expect(intensityMark(reading(4.3, '4', 4), scale), (
          label: '4',
          style: intensityStepStyle('4'),
          rank: 4,
        ));
        expect(intensityMark(reading(5.2, '5-', 5), scale)?.label, '5⁻');
        expect(intensityMark(reading(6.4, '6+', 8), scale), (
          label: '6⁺',
          style: intensityStepStyle('6+'),
          rank: 8,
        ));
      }
    });

    test('is a dot above 0 and under step 1, and nothing at 0', () {
      for (final scale in [..._sevenSteps, IntensityScaleId.cwaOld]) {
        expect(intensityMark(reading(0.3, '0', 0), scale), dot);
        expect(intensityMark(reading(0, '0', 0), scale), isNull);
        expect(intensityMark(reading(-0.5, '0', 0), scale), isNull);
        expect(intensityMark(reading(3, '5弱', 5), scale), isNull);
      }
    });

    test('takes the matching new colour for each class before 2020', () {
      for (var level = 1; level <= 7; level++) {
        expect(
          intensityMark(
            reading(level - 0.2, '$level', level),
            IntensityScaleId.cwaOld,
          ),
          (label: '$level', style: cwaOldStyle(level), rank: level),
        );
      }
      expect(cwaOldStyle(5), intensityStepStyle('5-'));
      expect(cwaOldStyle(6), intensityStepStyle('6-'));
      for (final label in ['5-', '8']) {
        expect(
          intensityMark(reading(5.2, label, 5), IntensityScaleId.cwaOld),
          isNull,
        );
      }
    });

    test('is a long-period class of 1 to 4', () {
      IntensityMark? mark(double value, int level) =>
          intensityMark(reading(value, '$level', level), IntensityScaleId.lpgm);
      expect(mark(18, 2), (label: '2', style: lpgmClassStyle(2), rank: 2));
      expect(mark(150, 4)?.label, '4');
      expect(mark(0.8, 0), dot);
      expect(mark(0, 0), isNull);
    });

    test('is a ball from level II on MMI and CSIS', () {
      for (final scale in _roman) {
        expect(intensityMark(reading(1.2, 'I', 1), scale), dot);
        expect(intensityMark(reading(5.4, 'V', 5), scale), (
          label: 'V',
          style: romanLevelStyle(5),
          rank: 5,
        ));
        expect(intensityMark(reading(0, '', 0), scale), isNull);
      }
    });

    test('is nothing for what was not read', () {
      expect(intensityMark(null, IntensityScaleId.cwa), isNull);
      expect(
        intensityMark(reading(double.nan, '4', 4), IntensityScaleId.cwa),
        isNull,
      );
    });
  });

  test('a station without a response has no reading, whatever was sent', () {
    final strong = quietScales(cwa: reading(6.8, '7', 9));
    for (final status in IntensityStatus.values) {
      final read = stationReading(
        stationAt('TW.X', strong, status: status),
        IntensityScaleId.cwa,
      );
      expect(read?.label, status == IntensityStatus.ok ? '7' : isNull);
    }
    final view = mapOf([
      stationAt('TW.X', strong, status: IntensityStatus.noResponse),
    ]);
    expect(intensityPoints(view, IntensityScaleId.cwa), isEmpty);
    expect(intensityFrame(view), isNull);
    final tip = intensityTip(
      view.stations.single,
      IntensityScaleId.cwa,
      AppLocalizationsEn(),
    );
    expect((tip.reading, tip.peaks), (null, null));
  });

  test('draws the marked stations, the highest last', () {
    final view = mapOf([
      stationAt('TW.HIGH', quietScales(cwa: reading(5.6, '5+', 6))),
      stationAt('TW.DOT', quietScales(cwa: reading(0.2, '0', 0))),
      stationAt('TW.ZERO', quietScales()),
      stationAt('TW.LOW', quietScales(cwa: reading(2.1, '2', 2))),
      stationAt('TW.SHORT', null, status: IntensityStatus.tooShort),
      stationAt('TW.LOST', quietScales(), lat: double.nan),
    ]);
    List<String> codes(IntensityScaleId scale) => [
      for (final point in intensityPoints(view, scale)) point.code,
    ];
    expect(codes(IntensityScaleId.cwa), ['TW.DOT', 'TW.LOW', 'TW.HIGH']);
    // Every quiet station is level I on MMI: a dot, in the engine's order.
    expect(codes(IntensityScaleId.mmi), [
      'TW.HIGH', 'TW.DOT', 'TW.ZERO', 'TW.LOW', //
    ]);
    expect(intensityPoints(null, IntensityScaleId.cwa), isEmpty);
  });

  test("lists each scale's felt steps", () {
    List<String> labels(IntensityScaleId scale) => [
      for (final step in legendSteps(scale)) step.label,
    ];
    expect(labels(IntensityScaleId.cwa), [
      '1', '2', '3', '4', '5⁻', '5⁺', '6⁻', '6⁺', '7', //
    ]);
    expect(labels(IntensityScaleId.jma), labels(IntensityScaleId.cwa));
    expect(labels(IntensityScaleId.cwaOld), [
      '1', '2', '3', '4', '5', '6', '7', //
    ]);
    expect(labels(IntensityScaleId.lpgm), ['1', '2', '3', '4']);
    expect(labels(IntensityScaleId.mmi), [
      'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X', //
    ]);
    expect(labels(IntensityScaleId.csis), [
      ...labels(IntensityScaleId.mmi), 'XI', 'XII', //
    ]);
    // The colours are the marks'.
    expect(legendSteps(IntensityScaleId.cwa)[3].style, intensityStepStyle('4'));
    expect(legendSteps(IntensityScaleId.csis).last.style, romanLevelStyle(12));
  });

  test('frames the stations that were read, once for each set', () {
    final frame = intensityFrame(
      mapOf([
        stationAt('JP.B', quietScales(), lat: 43.4, lon: 145.1),
        stationAt('JP.A', quietScales(), lat: 42.8, lon: 141.6),
        stationAt('JP.C', null, status: IntensityStatus.noResponse),
      ]),
    );
    expect(frame?.key, 'JP.A,JP.B');
    expect(frame?.places, [(lat: 43.4, lon: 145.1), (lat: 42.8, lon: 141.6)]);
    expect(
      intensityFrame(
        mapOf([
          stationAt('JP.A', quietScales()),
          stationAt('JP.B', quietScales()),
        ]),
      )?.key,
      frame?.key,
    );
    expect(intensityFrame(null), isNull);
  });

  test('the tip gives the class, the value and what they were read from', () {
    final l10n = AppLocalizationsEn();
    final station = stationAt(
      'TW.ONE',
      quietScales(
        cwa: reading(4.34, '4', 4),
        cwaOld: reading(3.96, '4', 4),
        lpgm: reading(18.236, '2', 2),
        pgaGal: 41.237,
        pgaAxisGal: 38.5,
        pgvCmS: 6.1,
      ),
    );
    final cwa = intensityTip(station, IntensityScaleId.cwa, l10n);
    expect(cwa.reading, 'Taiwan CWA 2020: 4 (4.3)');
    expect(cwa.peaks, 'PGA 41.24 gal · PGV 6.100 cm/s');
    expect(cwa.instrument, 'TW.ONE..HN');
    expect(
      intensityTip(station, IntensityScaleId.cwaOld, l10n).peaks,
      'Single-axis PGA 38.50 gal · PGV 6.100 cm/s',
    );
    expect(
      intensityTip(station, IntensityScaleId.lpgm, l10n).reading,
      'Japan LPGM: 2 (Sva 18.24 cm/s)',
    );
  });

  test('the caption says which window was read, rounded down', () {
    expect(
      intensityCaption(
        mapOf([stationAt('TW.A', quietScales())], t0: 0.9, t1: 60.9),
        8 * 3600,
        AppLocalizationsEn(),
      ),
      '08:00:00–08:01:00 · 1/1 stations measured',
    );
  });

  test('reads the window that the waves show', () {
    expect(measuredWindow(const TimeWindow.fixed(100, 160), 999), (
      t0: 100.0,
      t1: 160.0,
      live: false,
    ));
    expect(measuredWindow(const TimeWindow.fixed(100, 100), 999), isNull);
    expect(measuredWindow(const TimeWindow.live(300), 1000), (
      t0: 700.0,
      t1: 1000.0,
      live: true,
    ));
    expect(measuredWindow(const TimeWindow.live(300), double.nan), isNull);
  });

  group('schedule', () {
    MeasuredWindow live(double t1) => (t0: t1 - 60, t1: t1, live: true);
    IntensitySchedule answered(IntensitySchedule s) =>
        (asked: s.asked, askedAt: s.askedAt, pending: false, seen: s.seen);

    test('reads a live window every 5 s, never over a running reading', () {
      final first = scheduleRequest(scheduleStart, live(100), Duration.zero);
      expect(first.ask, isTrue);
      const later = Duration(seconds: 10);
      expect(scheduleRequest(first.schedule, live(110), later).ask, isFalse);
      final done = answered(first.schedule);
      expect(
        scheduleRequest(done, live(101), const Duration(seconds: 1)).ask,
        isFalse,
      );
      final again = scheduleRequest(done, live(105), liveRefresh);
      expect(again.ask, isTrue);
      expect(again.schedule.asked, (t0: 45.0, t1: 105.0));
    });

    test('reads a fixed window once it settled, and again every 5 s', () {
      const fixed = (t0: 100.0, t1: 160.0, live: false);
      const tick = Duration(milliseconds: 1);
      var step = scheduleRequest(scheduleStart, fixed, Duration.zero);
      expect(step.ask, isFalse);
      step = scheduleRequest(step.schedule, fixed, settleTime - tick);
      expect(step.ask, isFalse);
      step = scheduleRequest(step.schedule, fixed, settleTime);
      expect(step.ask, isTrue);

      // Another window takes the place of the reading that still runs.
      const moved = (t0: 200.0, t1: 260.0, live: false);
      final from = settleTime + const Duration(milliseconds: 50);
      step = scheduleRequest(step.schedule, moved, from);
      expect(step.ask, isFalse);
      step = scheduleRequest(step.schedule, moved, from + settleTime);
      expect(step.ask, isTrue);

      final done = answered(step.schedule);
      final asked = done.askedAt!;
      expect(scheduleRequest(done, moved, asked + settleTime).ask, isFalse);
      expect(scheduleRequest(done, moved, asked + liveRefresh).ask, isTrue);
      expect(scheduleRequest(done, null, asked + liveRefresh).ask, isFalse);
    });
  });

  test('is shared once a station was measured', () {
    IntensityShareState state(
      int? measured, {
      bool pending = false,
      String? error,
    }) =>
        intensityShareState(measured: measured, pending: pending, error: error);
    // A newer reading that runs or failed leaves the shown one as it is.
    expect(state(1), IntensityShareState.ready);
    expect(state(3, pending: true), IntensityShareState.ready);
    expect(state(3, error: 'boom'), IntensityShareState.ready);
    expect(state(null), IntensityShareState.reading);
    expect(state(null, pending: true), IntensityShareState.reading);
    expect(state(0, pending: true), IntensityShareState.reading);
    expect(state(null, pending: true, error: 'x'), IntensityShareState.reading);
    expect(state(0), IntensityShareState.empty);
    expect(state(0, error: 'boom'), IntensityShareState.empty);
    expect(state(null, error: 'boom'), IntensityShareState.empty);
  });

  test('names the image by the end of its window in the display zone', () {
    final t1 = DateTime.utc(2026, 12, 22, 1, 2, 3).millisecondsSinceEpoch / 1e3;
    expect(intensityFileName(t1, 0), 'quakeneko-intensity-20261222-010203.png');
    expect(
      intensityFileName(t1 + 0.999, 8 * 3600),
      'quakeneko-intensity-20261222-090203.png',
    );
    expect(
      intensityFileName(t1, -5 * 3600),
      'quakeneko-intensity-20261221-200203.png',
    );
    expect(
      intensityFileName(-0.5, 0),
      'quakeneko-intensity-19691231-235959.png',
    );
    for (final odd in [double.nan, double.infinity, 1e20]) {
      expect(intensityFileName(odd, 0), 'quakeneko-intensity.png');
    }
  });
}
