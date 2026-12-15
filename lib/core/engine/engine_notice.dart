/// One JSON notice from the engine, in the desktop `notice_json` shape.
library;

import 'dart:convert';

import 'package:quakeneko_pocket/core/logging/log.dart';

/// A notice the engine published. [type] is the desktop `type` field.
/// [data] is every other field.
final class EngineNotice {
  /// [type] names the notice. [data] holds the rest of the object.
  const EngineNotice({required this.type, required this.data});

  /// Desktop `type` string, such as `status` or `problem`.
  final String type;

  /// Fields other than `type`.
  final Map<String, Object?> data;

  /// Parses one notice object. A bad payload is logged and dropped.
  static EngineNotice? fromJson(String raw) {
    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'engine notice is not json');
      return null;
    }
    if (decoded is! Map) {
      Log.warning('engine notice is not an object');
      return null;
    }
    final type = decoded['type'];
    if (type is! String || type.isEmpty) {
      Log.warning('engine notice has no type');
      return null;
    }
    final data = <String, Object?>{};
    for (final entry in decoded.entries) {
      final key = entry.key;
      if (key is! String || key == 'type') continue;
      data[key] = entry.value;
    }
    return EngineNotice(type: type, data: data);
  }
}
