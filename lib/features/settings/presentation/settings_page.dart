/// Language and theme. Both are written through [SettingsStore].
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Settings: follow the system or one of the five languages, and theme.
class SettingsPage extends StatelessWidget {
  /// Creates the settings page.
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = context.watch<SettingsStore>();
    return Scaffold(
      backgroundColor: context.qnColors.panel,
      body: SafeArea(
        child: QnPanelFrame(
          bar: QnBar(
            children: [
              QnButton.icon(
                icon: Icons.arrow_back,
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                onPressed: () => Navigator.of(context).maybePop(),
              ),
              Expanded(
                child: Text(
                  l10n.actionSettings,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.qnText.uiStrong,
                ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            children: [
              _Language(
                value: AppLanguage.fromTag(
                  settings.getString(SettingKeys.locale),
                ),
                onSelected: (value) =>
                    unawaited(_writeLanguage(settings, value)),
              ),
              _Choice<_Theme>(
                title: l10n.settingsTheme,
                value: _themeOf(settings),
                onSelected: (value) => unawaited(_writeTheme(settings, value)),
                options: [
                  (_Theme.dark, l10n.settingsThemeDark),
                  (_Theme.light, l10n.settingsThemeLight),
                  (_Theme.system, l10n.settingsThemeSystem),
                ],
              ),
              if (kDebugMode)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: QnButton(
                    // For the people who build the app; a release has neither
                    // the button nor the page.
                    label: 'Component gallery',
                    onPressed: () => context.pushNamed(AppRoutes.gallery),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One setting with a few exclusive values, all in view.
class _Choice<T> extends StatelessWidget {
  const _Choice({
    required this.title,
    required this.value,
    required this.onSelected,
    required this.options,
  });

  final String title;
  final T value;
  final ValueChanged<T> onSelected;
  final List<(T, String)> options;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.qnText.smMuted),
        QnSegmented<T>(
          semanticLabel: title,
          segments: [
            for (final (value, label) in options)
              QnSegment(value: value, label: label),
          ],
          value: value,
          onSelected: onSelected,
        ),
      ],
    ),
  );
}

/// The language, as a menu: six names do not fit beside each other on a phone.
class _Language extends StatelessWidget {
  const _Language({required this.value, required this.onSelected});

  /// Null follows the system; nothing is stored for it.
  final AppLanguage? value;
  final ValueChanged<AppLanguage?> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    String name(AppLanguage? language) =>
        language?.label(l10n) ?? l10n.settingsLanguageSystem;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.settingsLanguage, style: context.qnText.smMuted),
          QnMenuButton(
            label: name(value),
            semanticLabel: '${l10n.settingsLanguage}: ${name(value)}',
            entries: (context) => [
              for (final language in [null, ...AppLanguage.values])
                QnMenuItem(
                  label: name(language),
                  checked: language == value,
                  onPressed: () => onSelected(language),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

enum _Theme { dark, light, system }

Future<void> _writeLanguage(SettingsStore settings, AppLanguage? language) {
  return language == null
      ? settings.remove(SettingKeys.locale)
      : settings.setString(SettingKeys.locale, language.tag);
}

_Theme _themeOf(SettingsStore settings) {
  return switch (settings.getString(SettingKeys.themeMode)) {
    SettingKeys.themeLight => _Theme.light,
    SettingKeys.themeSystem => _Theme.system,
    _ => _Theme.dark,
  };
}

Future<void> _writeTheme(SettingsStore settings, _Theme theme) {
  return settings.setString(SettingKeys.themeMode, switch (theme) {
    _Theme.dark => SettingKeys.themeDark,
    _Theme.light => SettingKeys.themeLight,
    _Theme.system => SettingKeys.themeSystem,
  });
}
