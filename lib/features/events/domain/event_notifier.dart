/// How the monitor reaches a user who is not looking at the page.
library;

/// The two sounds of the monitor.
enum AlertTone {
  /// An event the engine alerts about.
  alert,

  /// A new event below the alert threshold; softer.
  detected,
}

/// Plays a tone once.
typedef PlayTone = void Function(AlertTone tone);

/// One system notification.
///
/// `id` is the automatic event's: a second one for the same event replaces the
/// first.
typedef EventMessage = ({String id, String title, String body});

/// The system's notifications.
///
/// The question for the permission is asked only through [request], which
/// belongs to the moment the user turns the notifications on. An alert is a bad
/// moment to ask: the answer comes too late for it.
abstract interface class EventNotifier {
  /// Whether the system shows this app's notifications. Asks nobody.
  Future<bool> granted();

  /// Asks the user when the system still lets the app ask, and answers what
  /// holds now.
  Future<bool> request();

  /// Shows [message], with the system's own sound when [sound].
  ///
  /// [channel] is what the system's settings call this kind of notification.
  Future<void> show(
    EventMessage message, {
    required String channel,
    required bool sound,
  });

  /// Tells [onTap] the automatic event of each notification the user taps from
  /// now on, and first the one that started the app, if one did.
  ///
  /// A notification counts once: the system names the one that started the app
  /// again after a hot restart, and when Android makes the activity again.
  Future<void> listen(void Function(String id) onTap);
}
