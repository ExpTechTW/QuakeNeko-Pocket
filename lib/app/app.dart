/// Root widget: providers, localisation, theme, and the router.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/app/router/app_router.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/di/core_providers.dart';
import 'package:quakeneko_pocket/core/di/shared_deps.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/features/wave/data/wave_repository.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_providers.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// The root widget of the application.
class QnpApp extends StatelessWidget {
  /// Installs [deps] and builds the router app.
  const QnpApp({super.key, required this.deps});

  /// Shared infrastructure: settings, the engine versions, and the engines.
  final SharedDeps deps;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ...coreProviders(deps),
        ...waveProviders(openRepository: WaveRepository.new),
      ],
      child: Consumer<SettingsStore>(
        builder: (context, settings, _) {
          return MaterialApp.router(
            onGenerateTitle: (context) => AppLocalizations.of(context).appName,
            debugShowCheckedModeBanner: false,
            theme: qnThemeData(brightness: Brightness.light),
            darkTheme: qnThemeData(brightness: Brightness.dark),
            themeMode: _themeModeOf(settings),
            locale: AppLanguage.fromTag(settings.getString(SettingKeys.locale))
                ?.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLanguage.locales,
            localeListResolutionCallback: AppLanguage.resolve,
            routerConfig: appRouter,
          );
        },
      ),
    );
  }
}

/// Dark until the user says otherwise, as on the desktop: a monitor is watched
/// at night, and a system that switches at sunrise should not switch it.
ThemeMode _themeModeOf(SettingsStore settings) {
  return switch (settings.getString(SettingKeys.themeMode)) {
    SettingKeys.themeLight => ThemeMode.light,
    SettingKeys.themeSystem => ThemeMode.system,
    _ => ThemeMode.dark,
  };
}
