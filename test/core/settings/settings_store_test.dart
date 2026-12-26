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

  test('a switch is stored as one, and told', () async {
    final db = _openMemoryDb();
    addTearDown(db.close);
    final store = await SettingsStore.open(db);
    var told = 0;
    store.addListener(() => told++);
    expect(store.getBool(SettingKeys.autoTables3d), isNull);
    await store.setBool(SettingKeys.autoTables3d, false);
    await store.setBool(SettingKeys.autoTables3d, true);
    await store.setBool(SettingKeys.autoTables3d, true);
    expect(told, 2);

    final reopened = await SettingsStore.open(db);
    expect(reopened.getBool(SettingKeys.autoTables3d), isTrue);
    // A value of another type is no answer.
    expect(
      SettingsStore.inMemory({SettingKeys.autoTables3d.name: 'yes'})
          .getBool(SettingKeys.autoTables3d),
      isNull,
    );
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

  test('a flag round-trips, and nothing else reads as one', () async {
    final db = _openMemoryDb();
    addTearDown(db.close);
    final store = await SettingsStore.open(db);
    expect(store.getBool(SettingKeys.keepMonitoring), isNull);
    var told = 0;
    store.addListener(() => told++);
    await store.setBool(SettingKeys.keepMonitoring, true);
    await store.setBool(SettingKeys.keepMonitoring, true);
    expect(told, 1);
    final reopened = await SettingsStore.open(db);
    expect(reopened.getBool(SettingKeys.keepMonitoring), isTrue);
    expect(
      SettingsStore.inMemory({SettingKeys.keepMonitoring.name: 'true'})
          .getBool(SettingKeys.keepMonitoring),
      isNull,
    );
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
