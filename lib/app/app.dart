/// Root widget: providers, localisation, theme, and the router.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/window/language_sync.dart';
import 'package:quakeneko_pocket/app/router/app_router.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/di/core_providers.dart';
import 'package:quakeneko_pocket/core/di/shared_deps.dart';
import 'package:quakeneko_pocket/core/engine/session/settings_boot_storage.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/wave/data/wave_repository.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_providers.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/shell/shell_layout.dart';

/// The root widget of the application.
class QnpApp extends StatefulWidget {
  /// Installs [deps] and builds the router app.
  const QnpApp({super.key, required this.deps});

  /// Shared infrastructure: settings, the engine versions, and the engines.
  final SharedDeps deps;

  @override
  State<QnpApp> createState() => _QnpAppState();
}

class _QnpAppState extends State<QnpApp> {
  WindowScope? _live;
  late final DeskHost _desk;
  late final LanguageSync _language;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_live != null) return;
    final deps = widget.deps;
    final view = View.of(context);
    final live = _live = WindowScope.live(
      deps.hub.live,
      // Until the user's own layout is known, a phone starts with the waves
      // alone: three columns do not fit it.
      folded:
          ShellMode.of(view.physicalSize / view.devicePixelRatio) !=
          ShellMode.tablet,
      storage: SettingsBootStorage(deps.settings),
      time: deps.time,
    );
    _desk = DeskHost(deps.hub);
    _language = LanguageSync(deps.settings, live.config);
  }

  @override
  void dispose() {
    _language.dispose();
    _desk.dispose();
    _live?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final live = _live!;
    final config = live.config;
    return MultiProvider(
      providers: [
        ...coreProviders(widget.deps),
        ...windowProviders(live),
        ChangeNotifierProvider<DeskHost>.value(value: _desk),
        ChangeNotifierProvider<LanguageSync>.value(value: _language),
        ...waveProviders(openRepository: WaveRepository.new),
      ],
      child: ListenableBuilder(
        listenable: Listenable.merge([
          config.general,
          config.density,
          _language,
        ]),
        builder: (context, _) {
          final density = config.density.value;
          return MaterialApp.router(
            onGenerateTitle: (context) => AppLocalizations.of(context).appName,
            debugShowCheckedModeBanner: false,
            theme: qnThemeData(brightness: Brightness.light, density: density),
            darkTheme: qnThemeData(
              brightness: Brightness.dark,
              density: density,
            ),
            themeMode: config.general.value.theme.mode,
            locale: _language.language.locale,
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
