/// Root widget: providers, localisation, theme, and the router.
library;

import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/app/router/app_router.dart';
import 'package:quakeneko_pocket/app/router/wall_front.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/app/window/app_windows.dart';
import 'package:quakeneko_pocket/app/window/open_alert.dart';
import 'package:quakeneko_pocket/core/di/core_providers.dart';
import 'package:quakeneko_pocket/core/di/shared_deps.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/core/window/language_sync.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/events/domain/event_notifier.dart';
import 'package:quakeneko_pocket/features/log/data/device_log_share.dart';
import 'package:quakeneko_pocket/features/log/domain/log_share.dart';
import 'package:quakeneko_pocket/features/settings/data/device_settings_files.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_files.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/files/file_intake.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';
import 'package:quakeneko_pocket/shared/shell/shell_layout.dart';

/// The system's bars over a page of the theme [brightness].
///
/// The page runs under them. Without this Android puts a light panel behind its
/// navigation buttons, and a light page has white signs on it.
SystemUiOverlayStyle systemBars(Brightness brightness) {
  final signs = brightness == Brightness.dark
      ? Brightness.light
      : Brightness.dark;
  return SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: signs,
    // What iOS asks for: the brightness of the page, not of the signs.
    statusBarBrightness: brightness,
    systemStatusBarContrastEnforced: false,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarIconBrightness: signs,
    systemNavigationBarContrastEnforced: false,
  );
}

/// The root widget of the application.
class QnpApp extends StatefulWidget {
  /// Installs [deps] and builds the router app. [router] and [notifier] are a
  /// test's own.
  const QnpApp({super.key, required this.deps, this.router, this.notifier});

  /// Shared infrastructure: settings, the engine versions, and the engines.
  final SharedDeps deps;

  /// The routes; [appRouter] without one.
  final GoRouter? router;

  /// The system's notifications; the device's without one.
  final EventNotifier? notifier;

  @override
  State<QnpApp> createState() => _QnpAppState();
}

class _QnpAppState extends State<QnpApp> {
  late final GoRouter _router = widget.router ?? appRouter;
  AppWindows? _windows;
  OpenAlert? _openAlert;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_windows != null) return;
    final view = View.of(context);
    _windows = AppWindows(
      widget.deps,
      // Until the user's own layout is known, a phone starts with the waves
      // alone: three columns do not fit it.
      folded:
          ShellMode.of(view.physicalSize / view.devicePixelRatio) !=
          ShellMode.tablet,
      showDesk: () => _router.go(AppRoutes.desk),
      showWall: () => _router.go(AppRoutes.wall),
      notifier: widget.notifier,
    );
    _openAlert = OpenAlert(_windows!, WallFront(_router));
  }

  @override
  void dispose() {
    _openAlert?.dispose();
    _windows?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final windows = _windows!;
    final config = windows.live.config;
    final language = windows.language;
    return MultiProvider(
      providers: [
        ...coreProviders(widget.deps),
        ...windowProviders(windows.live),
        Provider<AppWindows>.value(value: windows),
        ChangeNotifierProvider<DeskHost>.value(value: windows.host),
        ChangeNotifierProvider<LanguageSync>.value(value: language),
        Provider<SettingsFiles>.value(value: const DeviceSettingsFiles()),
        Provider<LogShare>.value(value: const DeviceLogShare()),
        // At once: it deletes what the last run left behind.
        Provider<FileIntake>(
          lazy: false,
          create: (_) => FileIntake(),
          dispose: (_, intake) => intake.dispose(),
        ),
      ],
      child: ListenableBuilder(
        listenable: Listenable.merge([
          config.general,
          config.density,
          language,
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
            locale: language.language.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLanguage.locales,
            localeListResolutionCallback: AppLanguage.resolve,
            routerConfig: _router,
            builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
              value: systemBars(Theme.of(context).brightness),
              child: child!,
            ),
          );
        },
      ),
    );
  }
}
