import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr_decoder.dart';

/// Slack for an `f32` that went through JSON text. The fixtures themselves are
/// dyadic, so this is not a fuzzy compare of arbitrary waveform samples.
const _tolerance = 1e-5;

const _fixtures = <String>[
  'columns_basic',
  'polyline_basic',
  'spectrogram_payload',
  'spectrogram_reuse',
  'xy_basic',
  'helicorder_basic',
  'empty_rows',
];

void main() {
  for (final name in _fixtures) {
    test('$name matches its golden json', () {
      expectFrame(decodeQnfr(fixtureBytes(name)), fixtureJson(name));
    });

    test('$name decodes from an unaligned view', () {
      final bytes = fixtureBytes(name);
      final json = fixtureJson(name);
      for (final shift in [1, 2, 3]) {
        final padded = Uint8List(bytes.length + shift);
        padded.setRange(shift, shift + bytes.length, bytes);
        final view = Uint8List.sublistView(padded, shift);
        expect(view.offsetInBytes % 4, isNot(0));
        expect(view.length, bytes.length);
        expectFrame(decodeQnfr(view), json);
      }
    });
  }

  test('aligned samples view the source bytes', () {
    final bytes = Uint8List.fromList(fixtureBytes('columns_basic'));
    final frame = decodeQnfr(bytes);
    final samples = frame.rows.first.samples;
    // `.buffer` is a new wrapper on each read, so identity does not hold.
    // Equality does, and writing a sample shows up in the caller's bytes.
    expect(samples.buffer, bytes.buffer);
    expect(samples.offsetInBytes % 4, 0);
    expect(frame.rows[1].samples.buffer, bytes.buffer);

    final original = samples[0];
    samples[0] = original + 1;
    final data = ByteData.sublistView(bytes);
    final at = samples.offsetInBytes - bytes.offsetInBytes;
    expect(
      data.getFloat32(at, Endian.little),
      closeTo(original + 1, _tolerance),
    );
  });

  test('bad magic throws', () {
    final bytes = Uint8List.fromList(fixtureBytes('empty_rows'));
    bytes[0] = 0;
    expectReason(bytes, 'magic');
  });

  test('version 2 throws', () {
    final bytes = Uint8List.fromList(fixtureBytes('empty_rows'));
    ByteData.sublistView(bytes).setUint16(4, 2, Endian.little);
    expectReason(bytes, 'version');
  });

  test('a truncated header or payload throws', () {
    final bytes = fixtureBytes('columns_basic');
    expectReason(Uint8List.sublistView(bytes, 0, 8), 'truncated');
    expectReason(
      Uint8List.sublistView(bytes, 0, bytes.length - 1),
      'truncated',
    );
  });

  test('a row that runs past the payload throws', () {
    final json = jsonEncode({
      'viewport': 'v',
      'now': 0,
      't0': 0,
      't1': 1,
      'dt': 1,
      'k0': 0,
      'rows': [_row(count: 1), _row(label: 'B', count: 2)],
      'ticks': <dynamic>[],
    });
    // First row takes one pair. The second asks for two pairs and only one
    // pair is left.
    expectReason(buildQnfr(utf8.encode(json), 4), 'offset');
  });

  test('bad json and bad utf-8 throw', () {
    expectReason(buildQnfr(utf8.encode('{'), 0), 'json');
    expectReason(buildQnfr(<int>[0xff], 0), 'utf-8');
  });

  test('omitted optional fields follow the typescript defaults', () {
    final json = jsonEncode({
      'viewport': 'defaults',
      'now': 1,
      't0': 0,
      't1': 1,
      'dt': 1,
      'k0': 0,
      'rows': [
        {
          'label': 'A',
          'rate': 1,
          'y_min': -1,
          'y_max': 1,
          'latency_s': null,
          'mode': 'waterfall',
          'count': 1,
          'coverage': <dynamic>[],
          'arrivals': [
            {'phase': 'S', 'time': 0.5},
          ],
        },
        {
          'label': 'B',
          'rate': 1,
          'y_min': 0,
          'y_max': 1,
          'latency_s': null,
          'mode': 'spectrogram',
          'count': 2,
          'coverage': <dynamic>[],
          'grid': {
            'k0': 4,
            'dt': 0.5,
            'cols': 2,
            'bins': 2,
            'f_max': 10,
            'db_min': -20,
            'db_max': 0,
            'has_payload': true,
          },
        },
        {
          'label': 'C',
          'rate': 1,
          'y_min': -1,
          'y_max': 1,
          'latency_s': null,
          'mode': 'xy',
          'count': 0,
          'coverage': <dynamic>[],
          'xy': {
            'kind': 'particle',
            'x_min': -1,
            'x_max': 1,
            'y_min': -1,
            'y_max': 1,
            'x_log': false,
            'x_label': 'axis.east',
            'y_label': 'axis.north',
          },
        },
      ],
      'ticks': [
        {'t': 0, 'major': true, 'label': null},
      ],
      'helicorder': {
        'line_s': 60,
        'lines': [0],
        'now_line': null,
        'now_offset_s': null,
        'half': 1,
      },
    });
    final frame = decodeQnfr(buildQnfr(utf8.encode(json), 6));

    expect(frame.rows[0].mode, 'columns');
    expect(frame.rows[0].picks, isEmpty);
    expect(frame.rows[0].arrivals, hasLength(1));
    expect(frame.rows[0].arrivals.single.phase, 'S');
    expect(frame.rows[0].arrivals.single.time, closeTo(0.5, _tolerance));

    final grid = frame.rows[1].grid;
    expect(grid, isNotNull);
    expect(grid!.fMin, 0);
    expect(grid.fMax, 10);
    expect(grid.fNyq, 10);
    expect(grid.freqTicks, isEmpty);
    expect(frame.rows[1].samples, hasLength(4));

    final xy = frame.rows[2].xy;
    expect(xy, isNotNull);
    expect(xy!.kind, 'particle');
    expect(xy.xTicks, isEmpty);
    expect(xy.yTicks, isEmpty);
    expect(xy.missing, isEmpty);
    expect(frame.rows[2].samples, isEmpty);

    expect(frame.ticks.single.label, isNull);
    expect(frame.helicorder, isNotNull);
    expect(frame.helicorder!.nowLine, isNull);
    expect(frame.helicorder!.nowOffsetS, isNull);
  });
}

Uint8List fixtureBytes(String name) {
  return File('test/fixtures/qnfr/$name.qnfr').readAsBytesSync();
}

Map<String, dynamic> fixtureJson(String name) {
  final decoded = jsonDecode(
    File('test/fixtures/qnfr/$name.json').readAsStringSync(),
  );
  if (decoded is! Map<String, dynamic>) {
    fail('$name.json is not an object');
  }
  return decoded;
}

void expectReason(Uint8List bytes, String fragment) {
  QnfrFormatException? caught;
  try {
    decodeQnfr(bytes);
  } on QnfrFormatException catch (error) {
    caught = error;
  }
  final error = caught;
  expect(error, isNotNull, reason: 'expected QnfrFormatException');
  if (error == null) return;
  expect(error.reason, contains(fragment));
}

Uint8List buildQnfr(List<int> jsonBytes, int sampleFloats) {
  final pad = (4 - jsonBytes.length % 4) % 4;
  final out = Uint8List(12 + jsonBytes.length + pad + sampleFloats * 4);
  out[0] = 0x51;
  out[1] = 0x4e;
  out[2] = 0x46;
  out[3] = 0x52;
  final data = ByteData.sublistView(out);
  data.setUint16(4, 1, Endian.little);
  data.setUint32(8, jsonBytes.length, Endian.little);
  out.setRange(12, 12 + jsonBytes.length, jsonBytes);
  return out;
}

Map<String, dynamic> _row({String label = 'A', required int count}) {
  return {
    'label': label,
    'rate': 1,
    'y_min': 0,
    'y_max': 1,
    'latency_s': null,
    'mode': 'columns',
    'count': count,
    'coverage': <dynamic>[],
  };
}

void expectFrame(QnfrFrame frame, Map<String, dynamic> json) {
  expect(frame.viewport, json['viewport']);
  expectClose(frame.now, json['now']);
  expectClose(frame.t0, json['t0']);
  expectClose(frame.t1, json['t1']);
  expectClose(frame.dt, json['dt']);
  expectInt(frame.k0, json['k0']);
  expectRows(frame.rows, json['rows']);
  expectTicks(frame.ticks, json['ticks']);
  expectHelicorder(frame.helicorder, json['helicorder']);
}

void expectRows(List<QnfrRow> rows, dynamic json) {
  final list = asList(json, 'rows');
  expect(rows, hasLength(list.length));
  for (var i = 0; i < rows.length; i++) {
    expectRow(rows[i], asMap(list[i], 'row'));
  }
}

void expectRow(QnfrRow row, Map<String, dynamic> json) {
  expect(row.label, json['label']);
  expectClose(row.rate, json['rate']);
  expectClose(row.yMin, json['yMin']);
  expectClose(row.yMax, json['yMax']);
  expectOptDouble(row.latencyS, json['latencyS']);
  expect(row.mode, json['mode']);
  expectInt(row.count, json['count']);
  expect(row.samples, hasLength(row.count * 2));
  expectCoverage(row.coverage, json['coverage']);
  expectPicks(row.picks, json['picks']);
  expectArrivals(row.arrivals, json['arrivals']);
  expectGrid(row.grid, json['grid']);
  expectXy(row.xy, json['xy']);
  expectDoubles(row.samples, json['samples']);
}

void expectCoverage(List<QnfrCoverage> spans, dynamic json) {
  final list = asList(json, 'coverage');
  expect(spans, hasLength(list.length));
  for (var i = 0; i < spans.length; i++) {
    final span = asMap(list[i], 'coverage');
    expect(spans[i].state, span['state']);
    expectClose(spans[i].t0, span['t0']);
    expectClose(spans[i].t1, span['t1']);
  }
}

void expectPicks(List<QnfrPick> picks, dynamic json) {
  final list = asList(json, 'picks');
  expect(picks, hasLength(list.length));
  for (var i = 0; i < picks.length; i++) {
    final pick = asMap(list[i], 'pick');
    expect(picks[i].phase, pick['phase']);
    expectClose(picks[i].time, pick['time']);
    expect(picks[i].polarity, pick['polarity']);
    expectInt(picks[i].weight, pick['weight']);
  }
}

void expectArrivals(List<QnfrArrival> arrivals, dynamic json) {
  final list = asList(json, 'arrivals');
  expect(arrivals, hasLength(list.length));
  for (var i = 0; i < arrivals.length; i++) {
    final arrival = asMap(list[i], 'arrival');
    expect(arrivals[i].phase, arrival['phase']);
    expectClose(arrivals[i].time, arrival['time']);
  }
}

void expectTicks(List<QnfrTick> ticks, dynamic json) {
  final list = asList(json, 'ticks');
  expect(ticks, hasLength(list.length));
  for (var i = 0; i < ticks.length; i++) {
    final tick = asMap(list[i], 'tick');
    expectClose(ticks[i].t, tick['t']);
    expect(ticks[i].major, tick['major']);
    expect(ticks[i].label, tick['label']);
  }
}

void expectGrid(QnfrGrid? grid, dynamic json) {
  if (grid == null || json == null) {
    expect(grid, isNull);
    expect(json, isNull);
    return;
  }
  final map = asMap(json, 'grid');
  expectInt(grid.k0, map['k0']);
  expectClose(grid.dt, map['dt']);
  expectInt(grid.cols, map['cols']);
  expectInt(grid.bins, map['bins']);
  expectClose(grid.fMin, map['fMin']);
  expectClose(grid.fMax, map['fMax']);
  expectClose(grid.fNyq, map['fNyq']);
  expectClose(grid.dbMin, map['dbMin']);
  expectClose(grid.dbMax, map['dbMax']);
  expect(grid.hasPayload, map['hasPayload']);
  final ticks = asList(map['freqTicks'], 'freqTicks');
  expect(grid.freqTicks, hasLength(ticks.length));
  for (var i = 0; i < ticks.length; i++) {
    final tick = asMap(ticks[i], 'freqTick');
    expectClose(grid.freqTicks[i].f, tick['f']);
    expect(grid.freqTicks[i].label, tick['label']);
  }
}

void expectXy(QnfrXy? xy, dynamic json) {
  if (xy == null || json == null) {
    expect(xy, isNull);
    expect(json, isNull);
    return;
  }
  final map = asMap(json, 'xy');
  expect(xy.kind, map['kind']);
  expectClose(xy.xMin, map['xMin']);
  expectClose(xy.xMax, map['xMax']);
  expectClose(xy.yMin, map['yMin']);
  expectClose(xy.yMax, map['yMax']);
  expect(xy.xLog, map['xLog']);
  expectAxis(xy.xTicks, map['xTicks']);
  expectAxis(xy.yTicks, map['yTicks']);
  expect(xy.xLabel, map['xLabel']);
  expect(xy.yLabel, map['yLabel']);
  expect(xy.missing, asList(map['missing'], 'missing'));
}

void expectAxis(List<QnfrAxisTick> ticks, dynamic json) {
  final list = asList(json, 'axis');
  expect(ticks, hasLength(list.length));
  for (var i = 0; i < ticks.length; i++) {
    final tick = asMap(list[i], 'axisTick');
    expectClose(ticks[i].v, tick['v']);
    expect(ticks[i].label, tick['label']);
  }
}

void expectHelicorder(QnfrHelicorder? heli, dynamic json) {
  if (heli == null || json == null) {
    expect(heli, isNull);
    expect(json, isNull);
    return;
  }
  final map = asMap(json, 'helicorder');
  expectClose(heli.lineS, map['lineS']);
  expectDoubles(heli.lines, map['lines']);
  expectOptInt(heli.nowLine, map['nowLine']);
  expectOptDouble(heli.nowOffsetS, map['nowOffsetS']);
  expectClose(heli.half, map['half']);
}

void expectDoubles(List<double> actual, dynamic json) {
  final list = asList(json, 'numbers');
  expect(actual, hasLength(list.length));
  for (var i = 0; i < actual.length; i++) {
    expectClose(actual[i], list[i]);
  }
}

void expectClose(double actual, dynamic expected) {
  if (expected is! num) fail('expected a number, got $expected');
  expect(actual, closeTo(expected.toDouble(), _tolerance));
}

void expectOptDouble(double? actual, dynamic expected) {
  if (expected == null) {
    expect(actual, isNull);
    return;
  }
  if (actual == null) fail('expected $expected, got null');
  expectClose(actual, expected);
}

void expectInt(int actual, dynamic expected) {
  if (expected is! int) fail('expected an int, got $expected');
  expect(actual, expected);
}

void expectOptInt(int? actual, dynamic expected) {
  if (expected == null) {
    expect(actual, isNull);
    return;
  }
  if (actual == null) fail('expected $expected, got null');
  expectInt(actual, expected);
}

Map<String, dynamic> asMap(dynamic value, String what) {
  if (value is! Map<String, dynamic>) fail('$what is not an object: $value');
  return value;
}

List<dynamic> asList(dynamic value, String what) {
  if (value is! List<dynamic>) fail('$what is not a list: $value');
  return value;
}
