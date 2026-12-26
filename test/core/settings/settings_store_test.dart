import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;
import 'package:sqlite_async/sqlite_async.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('memory database round-trips two keys', () async {
    final db = _openMemoryDb();
    addTearDown(db.close);

    final store = await SettingsStore.open(db);
    expect(store.getString(SettingKeys.language), isNull);
    expect(store.getString(SettingKeys.bootCache), isNull);

    await store.setString(SettingKeys.language, 'chosen');
    await store.setString(SettingKeys.bootCache, '{}');

    final reopened = await SettingsStore.open(db);
    expect(reopened.getString(SettingKeys.language), 'chosen');
    expect(reopened.getString(SettingKeys.bootCache), '{}');
  });

  test('in-memory store round-trips two keys', () async {
    final store = SettingsStore.inMemory();
    await store.setString(SettingKeys.language, 'chosen');
    await store.setString(SettingKeys.bootCache, '{"revision":1}');

    expect(store.getString(SettingKeys.language), 'chosen');
    expect(store.getString(SettingKeys.bootCache), '{"revision":1}');

    await store.remove(SettingKeys.language);
    expect(store.getString(SettingKeys.language), isNull);
  });
}

/// One synchronous connection, so `:memory:` is a single database.
///
/// sqlite_async's pool would give each connection its own memory database.
SqliteDatabase _openMemoryDb() {
  final connection = SqliteConnection.synchronousWrapper(
    sqlite3.sqlite3.openInMemory(),
  );
  return SqliteDatabase.singleConnection(connection);
}
