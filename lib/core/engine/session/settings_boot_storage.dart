/// The boot cache in the app's own settings table.
library;

import 'dart:async';

import 'package:quakeneko_pocket/core/engine/session/boot_cache.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';

/// Keeps the look of the first frame under [SettingKeys.bootCache].
///
/// The store holds its table in memory, so a read is synchronous: the first
/// frame does not wait. A write that fails is logged by the store and costs one
/// frame in the old look at the next start.
final class SettingsBootStorage implements BootStorage {
  /// Over an open store.
  const SettingsBootStorage(this._settings);

  final SettingsStore _settings;

  @override
  String? read() => _settings.getString(SettingKeys.bootCache);

  @override
  void write(String text) =>
      unawaited(_settings.setString(SettingKeys.bootCache, text));
}
