import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/session/boot_cache.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/settings_boot_storage.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_layout.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;
import 'package:sqlite_async/sqlite_async.dart';

import 'fake_engine.dart';
import 'fake_settings.dart';

void main() {
  /// Runs an app over [settings]: the engine's first view, then [act].
  Future<void> run(
    SettingsStore settings,
    Future<void> Function(ConfigMirror mirror) act,
  ) async {
    final store = FakeSettings();
    final mirror = ConfigMirror(
      notices: store.engine.notices,
      invoke: store.engine.invoke,
      storage: SettingsBootStorage(settings),
    );
    store.publish();
    await act(mirror);
    await settle();
    mirror.dispose();
    await store.close();
  }

  test('a first start has no look to restore', () {
    final storage = SettingsBootStorage(SettingsStore.inMemory());
    expect(storage.read(), isNull);
    expect(BootCache.read(storage), isNull);
  });

  test(
    'the next start draws its first frame in the look of the last',
    () async {
      final settings = SettingsStore.inMemory();
      final layout = WorkspaceState.monitor()
          .setLeft(tab: LeftTab.channels, collapsed: true)
          .setLeftWidth(410);
      await run(settings, (mirror) async {
        await mirror.updateGeneral(
          (general) => general.copyWith(theme: ThemeSetting.light),
        );
        await mirror.updateDisplay(
          (display) => display.copyWith(density: Density.spacious),
        );
        mirror.cacheWorkspace(layoutDoc(layout, 300));
      });

      // No engine has answered yet.
      final engine = FakeSettings();
      final next = ConfigMirror(
        notices: engine.engine.notices,
        invoke: engine.engine.invoke,
        storage: SettingsBootStorage(settings),
      );
      expect(next.ready, isFalse);
      expect(next.general.value.theme, ThemeSetting.light);
      expect(next.density.value, Density.spacious);
      final first = readLayout(next.boot?.workspace, WorkspaceState.monitor());
      expect(first.left, layout.left);
      expect(first.leftWidth, 410);
      next.dispose();
      await engine.close();
    },
  );

  test('it is in the database', () async {
    // One synchronous connection, so `:memory:` is a single database.
    final db = SqliteDatabase.singleConnection(
      SqliteConnection.synchronousWrapper(sqlite3.sqlite3.openInMemory()),
    );
    addTearDown(db.close);
    final storage = SettingsBootStorage(await SettingsStore.open(db));
    storage.write('{"revision":7}');
    await settle();
    final reopened = await SettingsStore.open(db);
    expect(reopened.getString(SettingKeys.bootCache), '{"revision":7}');
    expect(BootCache.read(SettingsBootStorage(reopened))?.revision, 7);
  });

  test('a broken cache is no cache', () {
    final storage = SettingsBootStorage(SettingsStore.inMemory())
      ..write('{broken');
    expect(BootCache.read(storage), isNull);
  });
}
