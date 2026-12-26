/// Whether the monitor goes on while the app is out of sight.
library;

/// What the settings page can say about it. Only [on] is a promise.
enum BackgroundState {
  /// This system has no way to do it.
  unsupported,

  /// The user did not ask for it.
  off,

  /// Asked for, and nothing stands in the way.
  on,

  /// Asked for, but the app may not post the notification it needs.
  blocked,

  /// Asked for, but the app's battery use is restricted.
  restricted,

  /// Asked for, and refused by the system for a reason it did not give.
  refused,
}
