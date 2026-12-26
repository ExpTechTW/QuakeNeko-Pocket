/// The pages that open over a window.
library;

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_section.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';

/// Opens pages over the window of a page.
final class WindowNav {
  /// For the page of [_context] in the window [_window].
  const WindowNav(this._context, this._window);

  final BuildContext _context;
  final WindowMode _window;

  /// The helicorder of [channel].
  void helicorder([String? channel]) =>
      _push(AppRoutes.helicorder(_window, channel));

  /// The analysis of [channel], over [t0]–[t1] when they are given.
  void analysis(String channel, [double? t0, double? t1]) =>
      _push(AppRoutes.analysis(_window, channel, t0: t0, t1: t1));

  /// The runtime log.
  void log() => _push(AppRoutes.log(_window));

  /// The settings, at [section].
  void settings([SettingsSection? section]) =>
      _push(AppRoutes.settings(_window, section?.name));

  void _push(String location) => _context.push<void>(location).ignore();
}
