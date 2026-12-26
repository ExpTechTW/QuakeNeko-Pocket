import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr_decoder.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';

import 'qnfr_bytes.dart';

Map<String, Object?> _row([Map<String, Object?> over = const {}]) => {
  'label': 'TW.NACB..BHZ',
  'rate': 20,
  'y_min': -1,
  'y_max': 1,
  'latency_s': null,
  'mode': 'columns',
  'count': 1,
  'coverage': <Object?>[],
  ...over,
};

Map<String, Object?> _frame(
  List<Map<String, Object?>> rows, [
  Map<String, Object?> over = const {},
]) => {
  'viewport': 'main',
  'now': 200,
  't0': 100,
  't1': 200,
  'dt': 1,
  'k0': 100,
  'rows': rows,
  'ticks': <Object?>[],
  ...over,
};

void main() {
  test('the golden frame decodes field for field without copying', () {
    final bytes = engineFixture('frame_v1.bin');
    final frame = decodeQnfr(bytes);
    expect(frame.viewport, 'main');
    expect([frame.now, frame.t0, frame.t1, frame.dt], [1000, 900, 1000, 1]);
    expect(frame.k0, 900);
    final tick = frame.ticks.single;
    expect((tick.t, tick.major, tick.label), (960, true, '00:16:00'));

    final row = frame.rows.single;
    expect(row.label, 'TW.NACB..BHZ');
    expect([row.rate, row.yMin, row.yMax, row.latencyS], [20, -2, 2, 1.5]);
    expect(row.mode, QnfrMode.columns);
    expect(row.count, 2);
    final span = row.coverage.single;
    expect((span.state, span.t0, span.t1), (CoverageState.held, 900, 1000));
    expect(row.picks, isEmpty);
    expect(row.arrivals, isEmpty);
    expect(row.kept, isFalse);
    expect(frame.helicorder, isNull);
    expect(row.samples, [1, 2.5, -3, 4]);
    expect(row.samples.buffer, bytes.buffer);
    expect(row.coverageSeconds(CoverageState.held), 100);
    expect(row.coverageSeconds(CoverageState.empty), 0);
  });

  test('a kept helicorder line has everything but its samples', () {
    final frame = decodeQnfr(engineFixture('frame_v1_kept.bin'));
    expect(frame.viewport, 'helicorder');
    final helicorder = frame.helicorder!;
    expect(helicorder.lineS, 300);
    expect(helicorder.lines, [600, 900]);
    expect(helicorder.nowLine, 1);
    expect(helicorder.nowOffsetS, 100);
    expect(helicorder.half, 2);

    final [kept, sent] = frame.rows;
    expect((kept.label, kept.kept, kept.count), ('08:00', true, 0));
    expect(kept.samples, isEmpty);
    expect((kept.yMin, kept.yMax), (-2, 2));
    final span = kept.coverage.single;
    expect((span.state, span.t0, span.t1), (CoverageState.held, 0, 300));
    expect((sent.label, sent.kept, sent.count), ('09:00', false, 2));
    expect(sent.samples, [5, 6, -7, 8]);
  });

  test('a patch carries only its columns', () {
    final frame = decodeQnfr(engineFixture('frame_v1_patch.bin'));
    final [wave, spectro] = frame.rows;
    expect(wave.grid, isNull);
    expect(wave.samples, [1, 2.5, -3, 4]);
    expect(spectro.mode, QnfrMode.spectrogram);
    expect(spectro.count, 2);
    final grid = spectro.grid!;
    expect((grid.k0, grid.dt, grid.cols, grid.bins), (10, 2, 4, 2));
    expect((grid.hasPayload, grid.isPatch), (true, true));
    expect((grid.patchK0, grid.patchCols), (11, 2));
    expect(grid.patchBase, isNull);
    expect(spectro.samples, [30, -40, isNaN, 60]);
  });

  test('the recorded spectrum and particle motion decode', () {
    final frame = decodeQnfr(engineFixture('xy-30m.bin'));
    final [spectra, particle] = frame.rows;
    expect(spectra.mode, QnfrMode.xy);
    expect(spectra.xy!.kind, QnfrXyKind.spectra);
    expect(spectra.xy!.units, QnfrXyUnits.counts);
    expect(spectra.xy!.yLabel, 'axis.psd_counts');
    expect(spectra.xy!.xLog, isTrue);
    expect(particle.xy!.kind, QnfrXyKind.particle);
    expect(particle.xy!.xLabel, 'axis.east_counts');
    for (final row in frame.rows) {
      expect(row.count, greaterThan(0));
      expect(row.samples, hasLength(row.count * 2));
      expect(row.xy!.samples, same(row.samples));
    }
  });

  test('picks and arrivals decode, and are empty when omitted', () {
    final plain = decodeQnfr(encodeQnfr(_frame([_row()]), [1, 2]));
    expect(plain.rows.single.picks, isEmpty);
    expect(plain.rows.single.arrivals, isEmpty);

    final marked = decodeQnfr(
      encodeQnfr(
        _frame([
          _row({
            'picks': [
              {'phase': 'P', 'time': 150, 'polarity': 'up', 'weight': 2},
              {'phase': 'S', 'time': 160, 'polarity': 'down', 'weight': 1},
            ],
            'arrivals': [
              {'phase': 'P', 'time': 151},
              {'phase': 'S', 'time': 170},
            ],
          }),
        ]),
        [1, 2],
      ),
    ).rows.single;
    expect(marked.picks.map((p) => (p.phase, p.time, p.polarity, p.weight)), [
      ('P', 150.0, Polarity.up, 2),
      ('S', 160.0, Polarity.down, 1),
    ]);
    expect(marked.arrivals.map((a) => (a.phase, a.time)), [
      ('P', 151.0),
      ('S', 170.0),
    ]);
    expect(marked.samples, [1, 2]);
  });

  test('a helicorder that does not follow now has no now line', () {
    final idle = decodeQnfr(
      encodeQnfr(
        _frame(
          [_row()],
          {
            'helicorder': {
              'line_s': 600,
              'lines': [50],
              'now_line': null,
              'now_offset_s': null,
              'half': 1,
            },
          },
        ),
        [1, 2],
      ),
    );
    expect(idle.helicorder!.nowLine, isNull);
    expect(idle.helicorder!.nowOffsetS, isNull);
    expect(idle.helicorder!.lines, [50]);
  });

  test('a spectrogram row decodes with and without a payload', () {
    final grid = {
      'k0': 10,
      'dt': 0.5,
      'cols': 2,
      'bins': 2,
      'f_max': 40,
      'db_min': -20,
      'db_max': 0,
      'has_payload': true,
      'freq_ticks': [
        {'f': 10, 'label': '10'},
        {'f': 40, 'label': '40'},
      ],
    };
    Map<String, Object?> spectro(int count, Map<String, Object?> over) => _row({
      'mode': 'spectrogram',
      'count': count,
      'grid': {...grid, ...over},
    });

    QnfrFrame decode(Map<String, Object?> row, List<double> samples) =>
        decodeQnfr(encodeQnfr(_frame([_row(), row]), [1, 2, ...samples]));

    final loaded = decode(spectro(2, const {}), [10, 20, 30, 40]);
    expect(loaded.rows[0].samples, [1, 2]);
    expect(loaded.rows[1].samples, [10, 20, 30, 40]);
    final whole = loaded.rows[1].grid!;
    expect((whole.fMin, whole.fMax, whole.fNyq), (0, 40, 40));
    expect((whole.dbMin, whole.dbMax), (-20, 0));
    expect((whole.hasPayload, whole.isPatch), (true, false));
    expect(whole.freqTicks.map((tick) => (tick.f, tick.label)), [
      (10.0, '10'),
      (40.0, '40'),
    ]);

    final filtered = decode(
      spectro(2, const {'f_min': 1, 'f_max': 10, 'f_nyq': 50}),
      [10, 20, 30, 40],
    ).rows[1].grid!;
    expect((filtered.fMin, filtered.fMax, filtered.fNyq), (1, 10, 50));

    final withheld = decode(spectro(0, const {'has_payload': false}), const []);
    expect(withheld.rows[0].samples, [1, 2]);
    expect(withheld.rows[1].samples, isEmpty);
    expect(withheld.rows[1].grid!.hasPayload, isFalse);
    expect(withheld.rows[1].grid!.k0, 10);
    expect(withheld.rows[1].grid!.freqTicks, hasLength(2));
  });

  test('an xy row decodes with what it was drawn from', () {
    final spectra = _row({
      'mode': 'xy',
      'count': 2,
      'picks': [
        {'phase': 'P', 'time': 4, 'polarity': 'up', 'weight': 1},
      ],
      'xy': {
        'kind': 'spectra',
        'x_min': 1,
        'x_max': 100,
        'y_min': -40,
        'y_max': 0,
        'x_log': true,
        'x_label': 'axis.frequency_hz',
        'y_label': 'axis.psd_acceleration',
        'units': 'acceleration',
        'missing': ['TW.NACB..BHE'],
        't0': 12.5,
        't1': 19.5,
        'channels': ['TW.NACB..BHZ'],
        'filter': {'kind': 'highpass', 'low_hz': 1},
        'welch': {'segment_s': 6.4, 'overlap': 0.5, 'segments': 17},
        'response': 'removed',
        'peak': [10, -12.5],
        'references': [
          {
            'name': 'NLNM',
            'points': [
              [1, -166.4],
              [10, -163.75],
            ],
          },
        ],
      },
    });
    final row = decodeQnfr(
      encodeQnfr(_frame([_row(), spectra]), [1, 2, 3, 4, 5, 6]),
    ).rows[1];
    expect(row.samples, [3, 4, 5, 6]);
    expect(row.picks.single.phase, 'P');
    final xy = row.xy!;
    expect((xy.xMin, xy.xMax, xy.yMin, xy.yMax), (1, 100, -40, 0));
    expect(xy.xLog, isTrue);
    expect(xy.xLabel, 'axis.frequency_hz');
    expect(xy.yLabel, 'axis.psd_acceleration');
    expect(xy.units, QnfrXyUnits.acceleration);
    expect(xy.missing, ['TW.NACB..BHE']);
    expect((xy.t0, xy.t1), (12.5, 19.5));
    expect(xy.channels, ['TW.NACB..BHZ']);
    expect(xy.filter, const WaveFilter.highpass(lowHz: 1));
    final welch = xy.welch!;
    expect((welch.segmentS, welch.overlap, welch.segments), (6.4, 0.5, 17));
    expect(xy.response, QnfrXyResponse.removed);
    expect(xy.peak, (10, -12.5));
    expect(xy.references.single.name, 'NLNM');
    expect(xy.references.single.points, [(1, -166.4), (10, -163.75)]);
    expect(xy.event, isNull);
    expect(xy.samples, same(row.samples));

    final particle = decodeQnfr(
      encodeQnfr(
        _frame([
          _row({
            'mode': 'xy',
            'count': 0,
            'xy': {
              'kind': 'particle',
              'x_min': -1,
              'x_max': 1,
              'y_min': -1,
              'y_max': 1,
              'x_log': false,
              'x_label': 'axis.east_counts',
              'y_label': 'axis.north_counts',
              'units': 'counts',
              'event': {'back_azimuth_deg': 123.4, 'distance_km': 56.7},
            },
          }),
        ]),
        const [],
      ),
    ).rows.single.xy!;
    expect(particle.kind, QnfrXyKind.particle);
    expect(particle.units, QnfrXyUnits.counts);
    expect(particle.event!.backAzimuthDeg, 123.4);
    expect(particle.event!.distanceKm, 56.7);
    expect(particle.missing, isEmpty);
    expect(particle.references, isEmpty);
  });

  test('a value this build does not know has a fallback', () {
    final row = decodeQnfr(
      encodeQnfr(
        _frame([
          _row({
            'mode': 'waterfall',
            'coverage': [
              {'state': 'queued', 't0': 0, 't1': 1},
            ],
            'picks': [
              {'phase': 'P', 'time': 1, 'polarity': 'sideways', 'weight': 0},
            ],
            'xy': {
              'kind': 'polar',
              'x_min': 0,
              'x_max': 1,
              'y_min': 0,
              'y_max': 1,
              'x_log': false,
              'x_label': 'x',
              'y_label': 'y',
              'units': 'furlongs',
              'response': 'lost',
            },
          }),
        ]),
        [1, 2],
      ),
    ).rows.single;
    expect(row.mode, QnfrMode.columns);
    expect(row.coverage.single.state, CoverageState.unknown);
    expect(row.picks.single.polarity, Polarity.unknown);
    expect(row.xy!.kind, QnfrXyKind.unknown);
    expect(row.xy!.units, QnfrXyUnits.counts);
    expect(row.xy!.response, isNull);
  });

  test('an unaligned payload is copied once for the whole frame', () {
    final bytes = engineFixture('frame_v1_patch.bin');
    final padded = Uint8List(bytes.length + 1)..setAll(1, bytes);
    final frame = decodeQnfr(Uint8List.sublistView(padded, 1));
    expect(frame.rows[0].samples, [1, 2.5, -3, 4]);
    expect(frame.rows[0].samples.buffer, isNot(padded.buffer));
    expect(frame.rows[1].samples.buffer, frame.rows[0].samples.buffer);
  });
}
