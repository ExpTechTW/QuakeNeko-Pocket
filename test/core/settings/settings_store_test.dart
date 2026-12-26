import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;
import 'package:sqlite_async/sqlite_async.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('memory database round-trips locale and themeMode', () async {
    final db = _openMemoryDb();
    addTearDown(db.close);

    final store = await SettingsStore.open(db);
    expect(store.getString(SettingKeys.locale), isNull);
    expect(store.getString(SettingKeys.themeMode), isNull);

    await store.setString(SettingKeys.locale, 'zh-TW');
    await store.setString(SettingKeys.themeMode, SettingKeys.themeDark);

    final reopened = await SettingsStore.open(db);
    expect(reopened.getString(SettingKeys.locale), 'zh-TW');
    expect(reopened.getString(SettingKeys.themeMode), SettingKeys.themeDark);
  });

  test('in-memory store round-trips locale and themeMode', () async {
    final store = SettingsStore.inMemory();
    await store.setString(SettingKeys.locale, 'en');
    await store.setString(SettingKeys.themeMode, SettingKeys.themeLight);

    expect(store.getString(SettingKeys.locale), 'en');
    expect(store.getString(SettingKeys.themeMode), SettingKeys.themeLight);

    await store.remove(SettingKeys.locale);
    expect(store.getString(SettingKeys.locale), isNull);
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
