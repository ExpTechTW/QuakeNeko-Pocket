/// Tells the engine when the app goes out of sight and comes back.
library;

import 'package:flutter/widgets.dart';

/// The app's one listener for the engine's sake.
///
/// `hidden` is the moment on both systems: `inactive` also comes while the
/// app is still on screen, under the notification shade or in split view.
/// What has to happen is the engine's business, in
/// `rust/src/lifecycle.rs`.
final class EngineLifecycle {
  /// Calls [onHide], [onShow] and [onDetach] until [dispose].
  EngineLifecycle({
    required VoidCallback onHide,
    required VoidCallback onShow,
    required VoidCallback onDetach,
  }) : _listener = AppLifecycleListener(
         onHide: onHide,
         onShow: onShow,
         onDetach: onDetach,
       );

  final AppLifecycleListener _listener;

  /// Stops listening.
  void dispose() => _listener.dispose();
}
