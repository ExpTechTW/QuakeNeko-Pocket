/// Handing the log file to somebody.
library;

/// Where on the screen a share was asked for. A tablet points the share sheet
/// at it, and does not open one without.
typedef LogShareOrigin = ({
  double left,
  double top,
  double width,
  double height,
});

/// The system's share sheet, for the log.
abstract interface class LogShare {
  /// Offers the newest log file in [folder] to other apps, as a copy with its
  /// passwords and tokens masked. False when there is no file yet.
  ///
  /// The page shows the last lines, the file the whole day. The desktop opens
  /// the folder for that, which a phone has no way to show.
  Future<bool> newest(String folder, {LogShareOrigin? origin});
}
