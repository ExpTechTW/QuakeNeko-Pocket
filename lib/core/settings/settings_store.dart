/// The only sanctioned gateway to persisted settings.
///
/// Every method is keyed by a [SettingKey], and no overload accepts a raw
/// [String]. Reads are synchronous: the table is loaded into memory once.
/// Writes update memory immediately, notify listeners, and reach SQLite in
/// the background. A write that fails is logged, not thrown.
///
/// [SettingsStore.inMemory] is the session-only store used when the database
/// cannot be opened, and by tests.
library;

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:sqlite_async/sqlite_async.dart';

/// The table this store owns.
const String settingsTable = 'settings';

/// Typed settings facade over the `settings` table.
final class SettingsStore extends ChangeNotifier {
  SettingsStore._(this._db, this._values);

  final SqliteDatabase? _db;
  final Map<String, Object?> _values;

  /// An in-memory store with no database behind it.
  factory SettingsStore.inMemory([Map<String, Object?> initial = const {}]) {
    return SettingsStore._(null, Map<String, Object?>.of(initial));
  }

  /// Creates the table if needed and loads every row.
  static Future<SettingsStore> open(SqliteDatabase db) async {
    await db.execute(
      'CREATE TABLE IF NOT EXISTS $settingsTable ('
      'key TEXT PRIMARY KEY NOT NULL, '
      'value TEXT NOT NULL)',
    );
    final values = <String, Object?>{};
    for (final row in await db.getAll(
      'SELECT key, value FROM $settingsTable',
    )) {
      final key = row['key'];
      final raw = row['value'];
      if (key is! String || raw is! String) continue;
      try {
        final decoded = jsonDecode(raw);
        if (decoded != null) values[key] = decoded as Object;
      } catch (error, stackTrace) {
        Log.handle(error, stackTrace, 'loading setting $key');
      }
    }
    return SettingsStore._(db, values);
  }

  /// The string stored for [key], or null when absent or not a string.
  String? getString(SettingKey<String> key) {
    final stored = _values[key.name];
    return stored is String ? stored : null;
  }

  /// Writes [value] for [key].
  Future<void> setString(SettingKey<String> key, String value) =>
      _set(key.name, value);

  /// The switch stored for [key], or null when absent or not a switch.
  bool? getBool(SettingKey<bool> key) {
    final stored = _values[key.name];
    return stored is bool ? stored : null;
  }

  /// Writes [value] for [key].
  Future<void> setBool(SettingKey<bool> key, bool value) =>
      _set(key.name, value);

  /// Removes [key]. Absence is how "follow the system" is stored.
  Future<void> remove<T>(SettingKey<T> key) async {
    if (!_values.containsKey(key.name)) return;
    _values.remove(key.name);
    notifyListeners();
    final db = _db;
    if (db == null) return;
    try {
      await db.execute('DELETE FROM $settingsTable WHERE key = ?', [key.name]);
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'removing setting ${key.name}');
    }
  }

  Future<void> _set(String name, Object value) async {
    if (_values[name] == value) return;
    _values[name] = value;
    notifyListeners();
    await _persist(name, value);
  }

  Future<void> _persist(String name, Object value) async {
    final db = _db;
    if (db == null) return;
    try {
      await db.execute(
        'INSERT OR REPLACE INTO $settingsTable (key, value) VALUES (?, ?)',
        [name, jsonEncode(value)],
      );
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'writing setting $name');
    }
  }
}
