/// The application's route table.
///
/// The only file that imports page widgets. Navigate with [AppRoutes].
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/app/debug/gallery_page.dart';
import 'package:quakeneko_pocket/app/router/window_nav.dart';
import 'package:quakeneko_pocket/app/window/app_windows.dart';
import 'package:quakeneko_pocket/app/window/desk_window.dart';
import 'package:quakeneko_pocket/app/window/helicorder_route.dart';
import 'package:quakeneko_pocket/app/window/window_modals.dart';
import 'package:quakeneko_pocket/app/window/window_page.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_page.dart';
import 'package:quakeneko_pocket/features/events/domain/event_notifier.dart';
import 'package:quakeneko_pocket/features/log/presentation/log_page.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/settings_page.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';

/// The monitor wall, the review desk, and the pages over each.
final GoRouter appRouter = createRouter();

/// A router of its own, for a test.
GoRouter createRouter() => GoRouter(
  initialLocation: AppRoutes.wall,
  routes: [
    GoRoute(
      path: AppRoutes.wall,
      builder: (_, _) => const WindowPage(),
      routes: [
        GoRoute(
          path: AppRoutes.deskSegment,
          builder: (_, _) => const DeskWindow(child: WindowPage()),
          routes: _pagesOver(WindowMode.desk),
        ),
        ..._pagesOver(WindowMode.live),
      ],
    ),
    // `kDebugMode` is a constant, so a release build drops the page with it.
    if (kDebugMode)
      GoRoute(path: AppRoutes.gallery, builder: (_, _) => const GalleryPage()),
  ],
);

/// The pages that open over [window] and show its data.
List<GoRoute> _pagesOver(WindowMode window) {
  GoRoute page(
    String path,
    Widget Function(BuildContext context, Map<String, String> query) build,
  ) => GoRoute(
    path: path,
    builder: (context, state) {
      final child = Builder(
        builder: (context) => build(context, state.uri.queryParameters),
      );
      return switch (window) {
        WindowMode.live => child,
        WindowMode.desk => DeskWindow(child: child),
      };
    },
  );

  return [
    page(
      AppRoutes.helicorderSegment,
      (_, query) => HelicorderRoute(channel: query[AppRoutes.channelParam]),
    ),
    page(AppRoutes.analysisSegment, (context, query) {
      double? time(String param) => double.tryParse(query[param] ?? '');
      return AnalysisPage(
        nslc: query[AppRoutes.channelParam] ?? '',
        t0: time(AppRoutes.t0Param),
        t1: time(AppRoutes.t1Param),
        onBack: context.pop,
        onOpenResponses: () =>
            WindowNav(context, window).settings(SettingsSection.responses),
        onImportResponses: (paths) => unawaited(askResponses(context, paths)),
      );
    }),
    page(AppRoutes.logSegment, (_, _) => const LogPage()),
    page(AppRoutes.settingsSegment, (context, query) {
      final windows = context.read<AppWindows>();
      return SettingsPage(
        initialSection: SettingsSection.values
            .asNameMap()[query[AppRoutes.sectionParam]],
        onOpenLog: WindowNav(context, window).log,
        notifications: (
          granted: windows.notifier.granted,
          request: windows.notifier.request,
        ),
        onTestSound: () => windows.playTone(AlertTone.alert),
        background: (
          state: windows.background,
          choose: windows.background.choose,
        ),
      );
    }),
  ];
}
