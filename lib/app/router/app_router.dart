/// The application's route table.
///
/// The only file that imports page widgets. Navigate by name
/// (`context.pushNamed(AppRoutes.settings)`).
library;

import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:quakeneko_pocket/app/debug/gallery_page.dart';
import 'package:quakeneko_pocket/features/home/presentation/home_page.dart';
import 'package:quakeneko_pocket/features/settings/presentation/settings_page.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_channel_panel.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_plot_panel.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_status_chip.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';

/// Routes for home and settings, and the component gallery in debug builds.
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.homePath,
  routes: [
    GoRoute(
      path: AppRoutes.homePath,
      name: AppRoutes.home,
      builder: (_, _) => const HomePage(
        statusTrailing: WaveStatusChip(),
        sidePanel: WaveChannelPanel(),
        mainPanel: WavePlotPanel(),
      ),
    ),
    GoRoute(
      path: AppRoutes.settingsPath,
      name: AppRoutes.settings,
      builder: (_, _) => const SettingsPage(),
    ),
    // `kDebugMode` is a constant, so a release build drops the page with it.
    if (kDebugMode)
      GoRoute(
        path: AppRoutes.galleryPath,
        name: AppRoutes.gallery,
        builder: (_, _) => const GalleryPage(),
      ),
  ],
);
