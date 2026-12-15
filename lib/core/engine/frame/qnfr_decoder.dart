/// Reader for a version-1 `QNFR` frame.
///
/// Pure Dart: no Flutter, no Rust bridge. The layout is `qn-engine`'s `frame`
/// module, and the field mapping matches `apps/desktop/src/engine/frame.ts`.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';

/// Decode one version-1 frame.
///
/// Throws [QnfrFormatException] when the magic, version, lengths, JSON, or a
/// row's place in the `f32` region is wrong.
///
/// Sample lists view [bytes] when [bytes] is 4-byte aligned and the host is
/// little-endian. The payload itself is padded to a 4-byte boundary from the
/// start of the frame, which does not help when `offsetInBytes` is not a
/// multiple of 4 — `Float32List` cannot view that address. In that case the
/// payload is copied into an aligned buffer and the row slices view the copy.
QnfrFrame decodeQnfr(Uint8List bytes) {
  final split = _split(bytes);
  final meta = _object(_decodeJson(split.json), 'frame');
  final samples = _payload(bytes, split.payloadAt);
  return QnfrFrame(
    viewport: _string(meta, 'viewport', 'viewport'),
    now: _double(_field(meta, 'now'), 'now'),
    t0: _double(_field(meta, 't0'), 't0'),
    t1: _double(_field(meta, 't1'), 't1'),
    dt: _double(_field(meta, 'dt'), 'dt'),
    k0: _int(_field(meta, 'k0'), 'k0'),
    rows: _rows(_field(meta, 'rows'), samples),
    ticks: _list(_field(meta, 'ticks'), 'ticks', _tick),
    helicorder: _helicorder(_field(meta, 'helicorder')),
  );
}

final class _Split {
  const _Split({required this.json, required this.payloadAt});

  final String json;
  final int payloadAt;
}

_Split _split(Uint8List bytes) {
  if (bytes.length < 12) {
    throw const QnfrFormatException('truncated frame');
  }
  // QNFR. Compared as bytes so a short or binary prefix cannot become a string.
  if (bytes[0] != 0x51 ||
      bytes[1] != 0x4e ||
      bytes[2] != 0x46 ||
      bytes[3] != 0x52) {
    throw const QnfrFormatException('bad frame magic');
  }
  final data = ByteData.sublistView(bytes);
  final version = data.getUint16(4, Endian.little);
  if (version != 1) {
    throw QnfrFormatException('unsupported frame version $version');
  }
  // Byte 6 is a reserved u16. The desktop decoder ignores it, zero or not.
  final jsonLen = data.getUint32(8, Endian.little);
  final jsonEnd = 12 + jsonLen;
  if (jsonEnd > bytes.length) {
    throw const QnfrFormatException('truncated frame');
  }
  final pad = (4 - (jsonLen % 4)) % 4;
  final payloadAt = jsonEnd + pad;
  if (payloadAt > bytes.length) {
    throw const QnfrFormatException('truncated frame');
  }
  return _Split(json: _jsonText(bytes, jsonEnd), payloadAt: payloadAt);
}

String _jsonText(Uint8List bytes, int jsonEnd) {
  try {
    return utf8.decode(Uint8List.sublistView(bytes, 12, jsonEnd));
  } on FormatException {
    throw const QnfrFormatException('frame metadata is not valid utf-8');
  }
}

Object? _decodeJson(String text) {
  try {
    return jsonDecode(text);
  } on FormatException {
    throw const QnfrFormatException('frame metadata is not valid json');
  }
}

/// Little-endian `f32` payload, a view when the address allows it.
Float32List _payload(Uint8List bytes, int payloadAt) {
  final floatBytes = bytes.length - payloadAt;
  if (floatBytes % 4 != 0) {
    throw const QnfrFormatException('truncated frame payload');
  }
  final count = floatBytes ~/ 4;
  final absolute = bytes.offsetInBytes + payloadAt;
  if (absolute % 4 == 0 && Endian.host == Endian.little) {
    // Indexes are in elements of the source list. [bytes] is a `Uint8List`,
    // so this window is a byte range, not a float range. The per-row slices
    // below are taken from the `Float32List` and those indexes are floats.
    return Float32List.sublistView(bytes, payloadAt, payloadAt + floatBytes);
  }
  final copy = Uint8List(floatBytes);
  copy.setRange(0, floatBytes, bytes, payloadAt);
  if (Endian.host == Endian.little) {
    return Float32List.sublistView(copy);
  }
  final data = ByteData.sublistView(copy);
  final out = Float32List(count);
  for (var i = 0; i < count; i++) {
    out[i] = data.getFloat32(i * 4, Endian.little);
  }
  return out;
}

List<QnfrRow> _rows(Object? value, Float32List samples) {
  final raw = _asList(value, 'rows');
  final rows = <QnfrRow>[];
  var cursor = 0;
  for (final item in raw) {
    final row = _asMap(item, 'row');
    final count = _int(_field(row, 'count'), 'row.count');
    final remaining = samples.length - cursor;
    // Reject before `count * 2`. A hostile count near 2^63 must not wrap a
    // 64-bit product into a plausible length.
    if (count < 0 || count > remaining) {
      throw const QnfrFormatException('row offset is out of range');
    }
    final width = count * 2;
    if (width > remaining) {
      throw const QnfrFormatException('row offset is out of range');
    }
    rows.add(
      QnfrRow(
        label: _string(row, 'label', 'row.label'),
        rate: _double(_field(row, 'rate'), 'row.rate'),
        yMin: _double(_field(row, 'y_min'), 'row.y_min'),
        yMax: _double(_field(row, 'y_max'), 'row.y_max'),
        latencyS: _optionalDouble(row, 'latency_s', 'row.latency_s'),
        mode: _mode(_field(row, 'mode')),
        count: count,
        coverage: _list(_field(row, 'coverage'), 'row.coverage', _coverage),
        picks: _optionalList(row, 'picks', 'row.picks', _pick),
        arrivals: _optionalList(row, 'arrivals', 'row.arrivals', _arrival),
        grid: _grid(_field(row, 'grid')),
        xy: _xy(_field(row, 'xy')),
        samples: Float32List.sublistView(samples, cursor, cursor + width),
      ),
    );
    cursor += width;
  }
  if (cursor != samples.length) {
    throw const QnfrFormatException('frame payload does not match the rows');
  }
  return rows;
}

/// Desktop `decodeFrame` maps every mode other than the three named layouts
/// onto columns, including a missing or non-string mode.
String _mode(Object? value) {
  if (value is String) {
    switch (value) {
      case 'polyline':
      case 'spectrogram':
      case 'xy':
      case 'columns':
        return value;
      default:
        return 'columns';
    }
  }
  return 'columns';
}

QnfrCoverage _coverage(Object? value) {
  final span = _asMap(value, 'coverage');
  return QnfrCoverage(
    state: _string(span, 'state', 'coverage.state'),
    t0: _double(_field(span, 't0'), 'coverage.t0'),
    t1: _double(_field(span, 't1'), 'coverage.t1'),
  );
}

QnfrTick _tick(Object? value) {
  final tick = _asMap(value, 'tick');
  return QnfrTick(
    t: _double(_field(tick, 't'), 'tick.t'),
    major: _bool(_field(tick, 'major'), 'tick.major'),
    label: _optionalString(tick, 'label', 'tick.label'),
  );
}

QnfrPick _pick(Object? value) {
  final pick = _asMap(value, 'pick');
  return QnfrPick(
    phase: _string(pick, 'phase', 'pick.phase'),
    time: _double(_field(pick, 'time'), 'pick.time'),
    polarity: _string(pick, 'polarity', 'pick.polarity'),
    weight: _int(_field(pick, 'weight'), 'pick.weight'),
  );
}

QnfrArrival _arrival(Object? value) {
  final arrival = _asMap(value, 'arrival');
  return QnfrArrival(
    phase: _string(arrival, 'phase', 'arrival.phase'),
    time: _double(_field(arrival, 'time'), 'arrival.time'),
  );
}

QnfrFreqTick _freqTick(Object? value) {
  final tick = _asMap(value, 'freq_tick');
  return QnfrFreqTick(
    f: _double(_field(tick, 'f'), 'freq_tick.f'),
    label: _string(tick, 'label', 'freq_tick.label'),
  );
}

QnfrAxisTick _axisTick(Object? value) {
  final tick = _asMap(value, 'axis_tick');
  return QnfrAxisTick(
    v: _double(_field(tick, 'v'), 'axis_tick.v'),
    label: _string(tick, 'label', 'axis_tick.label'),
  );
}

QnfrGrid? _grid(Object? value) {
  if (value == null) return null;
  final grid = _asMap(value, 'grid');
  final fMax = _double(_field(grid, 'f_max'), 'grid.f_max');
  return QnfrGrid(
    k0: _int(_field(grid, 'k0'), 'grid.k0'),
    dt: _double(_field(grid, 'dt'), 'grid.dt'),
    cols: _int(_field(grid, 'cols'), 'grid.cols'),
    bins: _int(_field(grid, 'bins'), 'grid.bins'),
    fMin: _optionalDouble(grid, 'f_min', 'grid.f_min') ?? 0,
    fMax: fMax,
    fNyq: _optionalDouble(grid, 'f_nyq', 'grid.f_nyq') ?? fMax,
    dbMin: _double(_field(grid, 'db_min'), 'grid.db_min'),
    dbMax: _double(_field(grid, 'db_max'), 'grid.db_max'),
    hasPayload: _bool(_field(grid, 'has_payload'), 'grid.has_payload'),
    freqTicks: _optionalList(grid, 'freq_ticks', 'grid.freq_ticks', _freqTick),
  );
}

QnfrXy? _xy(Object? value) {
  if (value == null) return null;
  final xy = _asMap(value, 'xy');
  return QnfrXy(
    kind: _string(xy, 'kind', 'xy.kind'),
    xMin: _double(_field(xy, 'x_min'), 'xy.x_min'),
    xMax: _double(_field(xy, 'x_max'), 'xy.x_max'),
    yMin: _double(_field(xy, 'y_min'), 'xy.y_min'),
    yMax: _double(_field(xy, 'y_max'), 'xy.y_max'),
    xLog: _bool(_field(xy, 'x_log'), 'xy.x_log'),
    xTicks: _optionalList(xy, 'x_ticks', 'xy.x_ticks', _axisTick),
    yTicks: _optionalList(xy, 'y_ticks', 'xy.y_ticks', _axisTick),
    xLabel: _string(xy, 'x_label', 'xy.x_label'),
    yLabel: _string(xy, 'y_label', 'xy.y_label'),
    missing: _optionalStringList(xy, 'missing', 'xy.missing'),
  );
}

QnfrHelicorder? _helicorder(Object? value) {
  if (value == null) return null;
  final heli = _asMap(value, 'helicorder');
  return QnfrHelicorder(
    lineS: _double(_field(heli, 'line_s'), 'helicorder.line_s'),
    lines: _list(_field(heli, 'lines'), 'helicorder.lines', (item) {
      return _double(item, 'helicorder.lines');
    }),
    nowLine: _optionalInt(heli, 'now_line', 'helicorder.now_line'),
    nowOffsetS: _optionalDouble(
      heli,
      'now_offset_s',
      'helicorder.now_offset_s',
    ),
    half: _double(_field(heli, 'half'), 'helicorder.half'),
  );
}

Map<String, dynamic> _object(Object? value, String what) {
  if (value == null) {
    throw QnfrFormatException('$what is missing');
  }
  if (value is! Map<String, dynamic>) {
    throw QnfrFormatException('$what is not an object');
  }
  return value;
}

Map<String, dynamic> _asMap(Object? value, String what) => _object(value, what);

List<Object?> _asList(Object? value, String what) {
  if (value == null) {
    throw QnfrFormatException('$what is missing');
  }
  if (value is! List<dynamic>) {
    throw QnfrFormatException('$what is not a list');
  }
  final out = <Object?>[];
  for (var i = 0; i < value.length; i++) {
    out.add(value[i] as Object?);
  }
  return out;
}

List<T> _list<T>(Object? value, String what, T Function(Object? item) parse) {
  return [for (final item in _asList(value, what)) parse(item)];
}

List<T> _optionalList<T>(
  Map<String, dynamic> map,
  String key,
  String what,
  T Function(Object? item) parse,
) {
  if (!map.containsKey(key) || map[key] == null) return <T>[];
  return _list(_field(map, key), what, parse);
}

List<String> _optionalStringList(
  Map<String, dynamic> map,
  String key,
  String what,
) {
  return _optionalList(map, key, what, (item) {
    if (item is String) return item;
    throw QnfrFormatException('$what is not a string');
  });
}

Object? _field(Map<String, dynamic> map, String key) => map[key] as Object?;

String _string(Map<String, dynamic> map, String key, String what) {
  final value = _field(map, key);
  if (value is String) return value;
  throw QnfrFormatException(
    value == null ? '$what is missing' : '$what is not a string',
  );
}

String? _optionalString(Map<String, dynamic> map, String key, String what) {
  if (!map.containsKey(key) || map[key] == null) return null;
  final value = _field(map, key);
  if (value is String) return value;
  throw QnfrFormatException('$what is not a string');
}

double _double(Object? value, String what) {
  if (value is num) return value.toDouble();
  throw QnfrFormatException(
    value == null ? '$what is missing' : '$what is not a number',
  );
}

double? _optionalDouble(Map<String, dynamic> map, String key, String what) {
  if (!map.containsKey(key) || map[key] == null) return null;
  return _double(_field(map, key), what);
}

int _int(Object? value, String what) {
  if (value is int) return value;
  throw QnfrFormatException(
    value == null ? '$what is missing' : '$what is not an integer',
  );
}

int? _optionalInt(Map<String, dynamic> map, String key, String what) {
  if (!map.containsKey(key) || map[key] == null) return null;
  return _int(_field(map, key), what);
}

bool _bool(Object? value, String what) {
  if (value is bool) return value;
  throw QnfrFormatException(
    value == null ? '$what is missing' : '$what is not a boolean',
  );
}
