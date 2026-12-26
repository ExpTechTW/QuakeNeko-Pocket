/// Tolerant readers for the engine's JSON.
///
/// The engine and this app ship together, so a missing field is a bug on one
/// side, not something the user can act on. Reading never throws: a missing or
/// mistyped field becomes the desktop page's default and an unknown enum value
/// becomes the fallback its enum names, so one bad field costs that field and
/// not the whole notice.
library;

import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

/// Annotation of every wire class.
///
/// Lists are not wrapped on read: a getter that wraps returns a new object
/// each time, and the session tells "unchanged" by identity. Every list the
/// readers below return is unmodifiable already.
const Freezed wireModel = Freezed(makeCollectionsUnmodifiable: false);

/// A JSON object as `jsonDecode` returns it.
typedef JsonMap = Map<String, Object?>;

/// An enum whose values have a name on the wire.
abstract interface class WireEnum {
  /// The engine's spelling.
  String get wire;
}

/// The value of [values] spelled [raw], else [fallback].
T wireEnum<T extends WireEnum>(List<T> values, Object? raw, T fallback) =>
    wireEnumOrNull(values, raw) ?? fallback;

/// The value of [values] spelled [raw], else null.
T? wireEnumOrNull<T extends WireEnum>(List<T> values, Object? raw) {
  if (raw is! String) return null;
  for (final value in values) {
    if (value.wire == raw) return value;
  }
  return null;
}

/// [raw] as a JSON object, or null when it is anything else.
///
/// A map literal in a test is often a `Map<String, Object>`, which is not a
/// [JsonMap]; it is copied, while decoded JSON is returned as it is.
JsonMap? jsonMapOrNull(Object? raw) {
  if (raw is JsonMap) return raw;
  if (raw is! Map) return null;
  return {
    for (final entry in raw.entries)
      if (entry.key case final String key) key: entry.value,
  };
}

/// [raw] as a finite double, else null. JSON has no NaN; a test might.
double? doubleOrNull(Object? raw) {
  if (raw is! num) return null;
  final value = raw.toDouble();
  return value.isFinite ? value : null;
}

/// [raw] as an integer, else null. A whole number may arrive as `3.0`.
int? intOrNull(Object? raw) {
  if (raw is int) return raw;
  if (raw is double && raw.isFinite) return raw.toInt();
  return null;
}

/// Every object in [raw] read with [read]; anything else in it is skipped.
List<T> objectsOf<T>(Object? raw, T Function(Object? json) read) {
  if (raw is! List || raw.isEmpty) return List<T>.unmodifiable(const []);
  return List<T>.unmodifiable([
    for (final item in raw)
      if (item is Map) read(item),
  ]);
}

/// Every string in [raw]; anything else in it is skipped.
List<String> stringsOf(Object? raw) {
  if (raw is! List || raw.isEmpty) return const [];
  return List<String>.unmodifiable(raw.whereType<String>());
}

/// The numbers of [raw] as unboxed doubles, one per item: a plot indexes two
/// arrays together, so an item that is not a number becomes NaN instead of
/// shifting the rest.
List<double> samplesOf(Object? raw) {
  if (raw is! List || raw.isEmpty) return const [];
  final out = Float64List(raw.length);
  for (var i = 0; i < raw.length; i++) {
    final Object? item = raw[i];
    out[i] = item is num ? item.toDouble() : double.nan;
  }
  return out;
}

/// `[min, max]`, or [fallback] when [raw] is not a pair of numbers.
(double, double) rangeOf(Object? raw, (double, double) fallback) {
  if (raw is! List || raw.length < 2) return fallback;
  final low = doubleOrNull(raw[0]);
  final high = doubleOrNull(raw[1]);
  return low == null || high == null ? fallback : (low, high);
}

/// The fields of one JSON object. Anything that is not an object reads as an
/// empty one, so every field gets its default.
extension type const Wire._(JsonMap map) {
  /// Reads [json], or an empty object when it is not one.
  Wire(Object? json) : map = jsonMapOrNull(json) ?? const {};

  /// The field as it came.
  Object? operator [](String key) => map[key];

  /// Whether the sender wrote the field at all, null included.
  bool has(String key) => map.containsKey(key);

  /// A number, else [fallback].
  double number(String key, [double fallback = 0]) =>
      doubleOrNull(map[key]) ?? fallback;

  /// A number, else null.
  double? numberOrNull(String key) => doubleOrNull(map[key]);

  /// A whole number, else [fallback].
  int integer(String key, [int fallback = 0]) =>
      intOrNull(map[key]) ?? fallback;

  /// A whole number, else null.
  int? integerOrNull(String key) => intOrNull(map[key]);

  /// A boolean, else [fallback].
  bool flag(String key, [bool fallback = false]) {
    final value = map[key];
    return value is bool ? value : fallback;
  }

  /// A string, else [fallback].
  String text(String key, [String fallback = '']) {
    final value = map[key];
    return value is String ? value : fallback;
  }

  /// A string, else null.
  String? textOrNull(String key) {
    final value = map[key];
    return value is String ? value : null;
  }

  /// The strings of a list.
  List<String> texts(String key) => stringsOf(map[key]);

  /// The numbers of a plot array.
  List<double> samples(String key) => samplesOf(map[key]);

  /// The objects of a list, read with [read].
  List<T> objects<T>(String key, T Function(Object? json) read) =>
      objectsOf(map[key], read);

  /// An object read with [read], else null.
  T? object<T>(String key, T Function(Object? json) read) {
    final value = map[key];
    return value is Map ? read(value) : null;
  }

  /// A value of a closed set, else [fallback].
  T choice<T extends WireEnum>(String key, List<T> values, T fallback) =>
      wireEnum(values, map[key], fallback);
}
