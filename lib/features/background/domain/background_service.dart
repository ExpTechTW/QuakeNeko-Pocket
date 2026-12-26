/// What keeps the process running while the app is out of sight.
library;

/// The notification that stands for the running monitor, and its button.
typedef BackgroundNotice = ({
  String title,
  String body,
  String stop,
  String channel,
});

/// Why the system would not keep the app running, or not show that it does.
enum BackgroundObstacle {
  /// The app may not post notifications, or not this kind. The service would
  /// run, but nobody could see that it does.
  blocked,

  /// The user restricted the app's battery use, and the system then ends a
  /// service once the app is hidden.
  restricted,

  /// Any other refusal, such as a start while the app is hidden.
  refused,
}

/// What the service says without being asked.
sealed class BackgroundEvent {
  const BackgroundEvent();
}

/// It runs, and its notification is there.
final class BackgroundRunning extends BackgroundEvent {
  /// It runs.
  const BackgroundRunning();
}

/// It does not run, and its notification is gone: told to stop, not allowed to
/// start, or ended by the system.
final class BackgroundEnded extends BackgroundEvent {
  /// It ended because of [obstacle], null when it was told to.
  const BackgroundEnded(this.obstacle);

  /// What stands in the way.
  final BackgroundObstacle? obstacle;
}

/// The user pressed the notification's stop button.
final class BackgroundStopPressed extends BackgroundEvent {
  /// The press.
  const BackgroundStopPressed();
}

/// The system's way to let an app work on while it is hidden.
///
/// Whether it runs is only what an event said: a call to [show] is a wish, and
/// the system may refuse it now or take it back later.
abstract interface class BackgroundService {
  /// Whether this system has one. iOS does not, for what the monitor does.
  bool get supported;

  /// Hears the events from now on; one listener at a time, null for none.
  set onEvent(void Function(BackgroundEvent event)? listener);

  /// What would stand in the way of a start now.
  Future<BackgroundObstacle?> obstacle();

  /// Opens the system's page for the app's notifications.
  Future<void> openSettings();

  /// Starts the service with [notice], or changes the notification of the one
  /// that runs. Answered by [BackgroundRunning] or [BackgroundEnded].
  Future<void> show(BackgroundNotice notice);

  /// Ends the service, and the notification with it.
  Future<void> stop();
}
