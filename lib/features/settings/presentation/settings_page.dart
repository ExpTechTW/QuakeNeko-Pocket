/// Language and theme. Both are written through [SettingsStore].
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// Settings: follow-system / English / Traditional Chinese, and theme.
class SettingsPage extends StatelessWidget {
  /// Creates the settings page.
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = context.watch<SettingsStore>();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsLabel)),
      body: ListView(
        children: [
          _SectionTitle(l10n.languageSection),
          _ChoiceGroup<_Language>(
            groupValue: _languageOf(settings),
            onChanged: (value) {
              if (value == null) return;
              unawaited(_writeLanguage(settings, value));
            },
            options: [
              (_Language.system, l10n.followSystem),
              (_Language.english, l10n.languageEnglish),
              (_Language.traditionalChinese, l10n.languageTraditionalChinese),
            ],
          ),
          _SectionTitle(l10n.themeSection),
          _ChoiceGroup<_Theme>(
            groupValue: _themeOf(settings),
            onChanged: (value) {
              if (value == null) return;
              unawaited(_writeTheme(settings, value));
            },
            options: [
              (_Theme.system, l10n.followSystem),
              (_Theme.light, l10n.themeLight),
              (_Theme.dark, l10n.themeDark),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(text, style: Theme.of(context).textTheme.titleSmall),
    );
  }
}

class _ChoiceGroup<T> extends StatelessWidget {
  const _ChoiceGroup({
    required this.groupValue,
    required this.onChanged,
    required this.options,
  });

  final T groupValue;
  final ValueChanged<T?> onChanged;
  final List<(T, String)> options;

  @override
  Widget build(BuildContext context) {
    return RadioGroup<T>(
      groupValue: groupValue,
      onChanged: onChanged,
      child: Column(
        children: [
          for (final (value, label) in options)
            RadioListTile<T>(value: value, title: Text(label)),
        ],
      ),
    );
  }
}

enum _Language { system, english, traditionalChinese }

enum _Theme { system, light, dark }

_Language _languageOf(SettingsStore settings) {
  return switch (settings.getString(SettingKeys.locale)) {
    SettingKeys.localeEnglish => _Language.english,
    SettingKeys.localeTraditionalChinese => _Language.traditionalChinese,
    _ => _Language.system,
  };
}

Future<void> _writeLanguage(SettingsStore settings, _Language language) {
  return switch (language) {
    _Language.system => settings.remove(SettingKeys.locale),
    _Language.english => settings.setString(
      SettingKeys.locale,
      SettingKeys.localeEnglish,
    ),
    _Language.traditionalChinese => settings.setString(
      SettingKeys.locale,
      SettingKeys.localeTraditionalChinese,
    ),
  };
}

_Theme _themeOf(SettingsStore settings) {
  return switch (settings.getString(SettingKeys.themeMode)) {
    SettingKeys.themeLight => _Theme.light,
    SettingKeys.themeDark => _Theme.dark,
    _ => _Theme.system,
  };
}

Future<void> _writeTheme(SettingsStore settings, _Theme theme) {
  return switch (theme) {
    _Theme.system => settings.remove(SettingKeys.themeMode),
    _Theme.light => settings.setString(
      SettingKeys.themeMode,
      SettingKeys.themeLight,
    ),
    _Theme.dark => settings.setString(
      SettingKeys.themeMode,
      SettingKeys.themeDark,
    ),
  };
}
