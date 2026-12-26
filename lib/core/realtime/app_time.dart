/// Calibrated time, and the source that supplies it.
///
/// `EngineTimeSource` is the [TimeSource] of the Rust engine's NTP clock. Until
/// [AppTime.install] puts it in place, [ZeroOffsetTimeSource] reports the device
/// clock with a zero correction.
library;

/// A replaceable reading of "now".
///
/// [offset] is what [AppTime.utc] adds to the device's UTC instant. A positive
/// offset means the device clock is behind the calibrated clock.
abstract interface class TimeSource {
  /// Calibrated current time in UTC.
  DateTime utcNow();

  /// Correction added to device UTC. Zero when this source is not calibrated.
  Duration get offset;

  /// Whether [offset] came from a completed sync rather than a default.
  bool get isSynced;

  /// Best-effort resync. A source with nothing to ask returns immediately.
  Future<void> sync();
}

/// Device clock, zero offset. The stand-in until a real source is installed.
final class ZeroOffsetTimeSource implements TimeSource {
  /// A source that never corrects the device clock.
  const ZeroOffsetTimeSource();

  @override
  Duration get offset => Duration.zero;

  @override
  bool get isSynced => false;

  @override
  Future<void> sync() async {}

  @override
  DateTime utcNow() => DateTime.now().toUtc(); // wall-clock: uncalibrated device clock
}

/// Global calibrated time.
///
/// [utc] is the corrected UTC instant. [utc8] is that instant shifted by
/// Taiwan's fixed +8 offset: its year/month/day/hour fields read as Taipei
/// wall time, and the [DateTime] stays flagged UTC.
abstract final class AppTime {
  AppTime._();

  static TimeSource _source = const ZeroOffsetTimeSource();

  /// Replaces the calibration source. The default is a zero offset.
  static void install(TimeSource source) {
    _source = source;
  }

  /// Calibrated current time in UTC.
  static DateTime get utc => _source.utcNow();

  /// [utc] at Taiwan's fixed +8 offset.
  static DateTime get utc8 => taipei(utc);

  /// [utc] at Taiwan's fixed +8 offset — its calendar fields read as Taipei
  /// wall time regardless of the device timezone (UTC-flagged).
  static DateTime taipei(DateTime utc) =>
      utc.toUtc().add(const Duration(hours: 8));

  /// Whether the installed source has completed a sync.
  static bool get isSynced => _source.isSynced;

  /// The correction added to device time to obtain calibrated time.
  static Duration get calibratedTimeOffset => _source.offset;

  /// Re-expresses a timestamp minted by the device clock in calibrated time.
  static DateTime fromDevice(DateTime deviceStamp) =>
      deviceStamp.toUtc().add(calibratedTimeOffset);

  /// Asks the installed source to resync.
  static Future<void> sync() => _source.sync();
}
