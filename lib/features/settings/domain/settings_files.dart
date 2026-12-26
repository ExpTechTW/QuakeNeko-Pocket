/// The files that go into and out of the settings page.
library;

/// Where on the screen a share was asked for. A tablet points the share sheet
/// at it, and does not open one without.
typedef ShareOrigin = ({double left, double top, double width, double height});

/// The system's file picker, share sheet and browser.
///
/// The engine opens every file itself, so all of these are paths. An
/// implementation throws when the system refuses; a user who changes their
/// mind is not an error.
abstract interface class SettingsFiles {
  /// The instrument response files the user chose; empty when none.
  Future<List<String>> pickResponses();

  /// The settings archive the user chose; null when none.
  Future<String?> pickArchive();

  /// Where to write an export called [name] before it is shared. The exports
  /// before it are deleted: each was a copy for one share.
  Future<String> exportPath(String name);

  /// Offers the file at [path] to other apps. False when the user closed the
  /// sheet without taking it.
  Future<bool> share(String path, {ShareOrigin? origin});

  /// Opens [link] in the browser.
  Future<void> openLink(Uri link);
}
