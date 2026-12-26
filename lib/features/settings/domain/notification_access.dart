/// The system's permission to post notifications.
library;

/// Asks the system whether the app may post notifications.
///
/// `granted` only looks. `request` shows the system's question when it still
/// can, and answers what the user said.
typedef NotificationAccess = ({
  Future<bool> Function() granted,
  Future<bool> Function() request,
});
