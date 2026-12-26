/// Keeps the engine's language the one on screen.
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';

/// The language of the interface, and of what the engine writes.
///
/// The engine always has a language. While the app follows the system, this
/// writes the system's into the engine's settings, so a share image is not in
/// Chinese under an English interface.
final class LanguageSync extends ChangeNotifier with WidgetsBindingObserver {
  /// Starts to follow. Call [dispose] at the end.
  LanguageSync(this._settings, this._config) {
    WidgetsBinding.instance.addObserver(this);
    _config.general.addListener(_onGeneral);
    _config.addListener(_push);
    _push();
  }

  final SettingsStore _settings;
  final ConfigMirror _config;

  /// Whether the app follows the system's language.
  bool get followsSystem => _settings.getString(SettingKeys.language) == null;

  /// The language on screen.
  AppLanguage get language => followsSystem
      ? _system
      : AppLanguage.fromTag(_config.general.value.locale.wire) ?? _system;

  /// Shows [next] from now on; null follows the system.
  Future<void> choose(AppLanguage? next) async {
    if (next == null) {
      await _settings.remove(SettingKeys.language);
      _push();
    } else {
      await _settings.setString(SettingKeys.language, 'chosen');
      await _write(next);
    }
    notifyListeners();
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    if (!followsSystem) return;
    _push();
    notifyListeners();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _config.removeListener(_push);
    _config.general.removeListener(_onGeneral);
    super.dispose();
  }

  AppLanguage get _system {
    final locale = AppLanguage.resolve(
      WidgetsBinding.instance.platformDispatcher.locales,
    );
    return AppLanguage.values.firstWhere(
      (language) => language.locale == locale,
    );
  }

  /// The settings were changed elsewhere: another window, or an import.
  void _onGeneral() {
    if (!followsSystem) notifyListeners();
  }

  /// Once the settings are in: before that, the language read here is the
  /// cache's, and a write would be an answer to a question nobody asked.
  void _push() {
    if (!followsSystem || !_config.ready) return;
    unawaited(_write(_system));
  }

  Future<void> _write(AppLanguage language) {
    final setting = LocaleSetting.values.firstWhere(
      (setting) => setting.wire == language.tag,
    );
    return _config.updateGeneral((g) => g.copyWith(locale: setting));
  }
}
