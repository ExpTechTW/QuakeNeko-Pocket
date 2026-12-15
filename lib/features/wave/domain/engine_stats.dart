/// Counters from a `stats` notice.
///
/// Missing fields become a quiet default. A wrong JSON type becomes that same
/// default and does not throw; the data layer is what logs.
library;

import 'package:quakeneko_pocket/features/wave/domain/nslc.dart';

/// One stats snapshot. [latencies] is keyed by `NET.STA.LOC.CHA`.
final class EngineStats {
  /// [latencies] is copied and not modifiable.
  EngineStats({
    required this.now,
    required this.packetsPerS,
    required this.medianLatencyS,
    required this.ntpSynced,
    required this.ntpOffsetS,
    required this.ntpServer,
    required Map<String, double?> latencies,
  }) : latencies = Map<String, double?>.unmodifiable(latencies);

  /// Data-clock now, UTC epoch seconds. `0` when the notice omitted it.
  final double now;

  /// Packets per second. `0` when omitted.
  final double packetsPerS;

  /// Middle of the finite delays, or null when the engine has none.
  final double? medianLatencyS;

  /// Whether SNTP has a sample. False when `ntp` is missing.
  final bool ntpSynced;

  /// Clock offset in seconds. `0` when missing.
  final double ntpOffsetS;

  /// NTP server name. Empty when missing.
  final String ntpServer;

  /// Per-stream delay in seconds. A null value is a row whose `latency_s`
  /// was missing or not a number.
  final Map<String, double?> latencies;

  /// Reads a notice object. [notice] is the JSON object, `type` included.
  ///
  /// Fields are read even when `type` is absent. A `latency` entry whose
  /// stream code cannot be read is skipped.
  factory EngineStats.fromNotice(Map<String, Object?> notice) {
    final ntp = notice['ntp'];
    return EngineStats(
      now: _doubleOr(notice['now'], 0),
      packetsPerS: _doubleOr(notice['packets_per_s'], 0),
      medianLatencyS: _doubleOrNull(notice['median_latency_s']),
      ntpSynced: _boolOr(_field(ntp, 'synced'), false),
      ntpOffsetS: _doubleOr(_field(ntp, 'offset_s'), 0),
      ntpServer: _stringOr(_field(ntp, 'server'), ''),
      latencies: _latencies(notice['latency']),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is EngineStats &&
      other.now == now &&
      other.packetsPerS == packetsPerS &&
      other.medianLatencyS == medianLatencyS &&
      other.ntpSynced == ntpSynced &&
      other.ntpOffsetS == ntpOffsetS &&
      other.ntpServer == ntpServer &&
      _sameLatencies(other.latencies, latencies);

  @override
  int get hashCode => Object.hash(
    EngineStats,
    now,
    packetsPerS,
    medianLatencyS,
    ntpSynced,
    ntpOffsetS,
    ntpServer,
    _hashLatencies(latencies),
  );
}

Map<String, double?> _latencies(Object? raw) {
  final out = <String, double?>{};
  for (final item in _list(raw)) {
    final nslc = _nslc(_field(item, 'nslc'));
    if (nslc == null) continue;
    out[nslc.code] = _doubleOrNull(_field(item, 'latency_s'));
  }
  return out;
}

Nslc? _nslc(Object? raw) {
  if (raw is String) return Nslc.parse(raw);
  final net = _field(raw, 'net');
  final sta = _field(raw, 'sta');
  final cha = _field(raw, 'cha');
  if (net is! String || sta is! String || cha is! String) return null;
  if (sta.isEmpty || cha.isEmpty) return null;
  final locRaw = _field(raw, 'loc');
  if (locRaw != null && locRaw is! String) return null;
  final loc = locRaw is String ? locRaw : '';
  return Nslc.parse('$net.$sta.$loc.$cha');
}

/// One field of a JSON object.
///
/// `jsonDecode` yields `Map<String, dynamic>`. A map literal nested under
/// `Object?` is often `Map<String, Object>` or `Map<String, String>`. Those
/// are not subtypes of each other, so the lookup walks entries.
Object? _field(Object? value, String key) {
  if (value is Map<String, Object?>) return value[key];
  if (value is Map<String, dynamic>) return value[key] as Object?;
  if (value is! Map) return null;
  for (final entry in value.entries) {
    if (entry.key == key) return entry.value as Object?;
  }
  return null;
}

List<Object?> _list(Object? raw) {
  if (raw is List<Object?>) return raw;
  if (raw is! List) return const [];
  return [for (final item in raw) item as Object?];
}

double _doubleOr(Object? value, double fallback) {
  if (value is num) return value.toDouble();
  return fallback;
}

double? _doubleOrNull(Object? value) {
  if (value is num) return value.toDouble();
  return null;
}

bool _boolOr(Object? value, bool fallback) {
  if (value is bool) return value;
  return fallback;
}

String _stringOr(Object? value, String fallback) {
  if (value is String) return value;
  return fallback;
}

bool _sameLatencies(Map<String, double?> a, Map<String, double?> b) {
  if (a.length != b.length) return false;
  for (final entry in a.entries) {
    if (!b.containsKey(entry.key) || b[entry.key] != entry.value) return false;
  }
  return true;
}

int _hashLatencies(Map<String, double?> latencies) {
  final keys = latencies.keys.toList()..sort();
  return Object.hashAll([
    for (final key in keys) Object.hash(key, latencies[key]),
  ]);
}
