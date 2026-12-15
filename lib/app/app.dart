/// Root widget: providers, localisation, theme, and the router.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/app/router/app_router.dart';
import 'package:quakeneko_pocket/core/di/core_providers.dart';
import 'package:quakeneko_pocket/core/di/shared_deps.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/features/wave/data/wave_repository.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_providers.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// Seed for the Material 3 colour schemes.
const Color _seed = Color(0xFF1F4B99);

/// The root widget of the application.
class QnpApp extends StatelessWidget {
  /// Installs [deps] and builds the router app.
  const QnpApp({super.key, required this.deps});

  /// Shared infrastructure: settings, the engine versions, and the session.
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
            theme: _theme(Brightness.light),
            darkTheme: _theme(Brightness.dark),
            themeMode: _themeModeOf(settings),
            locale: _localeOf(settings),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: appRouter,
          );
        },
      ),
    );
  }
}

/// Material 3 theme for [brightness].
///
/// `useMaterial3` defaults to true. The constructor argument is deprecated, so
/// the scheme comes from [ColorScheme.fromSeed] and the flag is left alone.
ThemeData _theme(Brightness brightness) {
  return ThemeData(
    brightness: brightness,
    colorScheme: ColorScheme.fromSeed(seedColor: _seed, brightness: brightness),
  );
}

Locale? _localeOf(SettingsStore settings) {
  return switch (settings.getString(SettingKeys.locale)) {
    SettingKeys.localeEnglish => const Locale('en'),
    SettingKeys.localeTraditionalChinese => const Locale('zh', 'TW'),
    _ => null,
  };
}

ThemeMode _themeModeOf(SettingsStore settings) {
  return switch (settings.getString(SettingKeys.themeMode)) {
    SettingKeys.themeLight => ThemeMode.light,
    SettingKeys.themeDark => ThemeMode.dark,
    _ => ThemeMode.system,
  };
}
