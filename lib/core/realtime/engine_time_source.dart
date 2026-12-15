/// Device clock plus the engine's NTP offset.
///
/// A stats notice's `ntp.offset_s` is `NetClock::status().offset_s`
/// (`apps/desktop/src-tauri/src/lib.rs:207`). That value is what
/// `NetClock::now` adds to the local clock (`crates/qn-net/src/sntp.rs:760`).
/// `ClockStatus.offset_s` says so (`crates/qn-net/src/sntp.rs:212`): positive
/// means the server is ahead of the device (`crates/qn-net/src/sntp.rs:128`,
/// the sample `((T2 − T1) + (T3 − T4)) / 2` at line 529).
///
/// [TimeSource.offset] uses the same sign: positive means the device is
/// behind the calibrated clock. `offset_s` is therefore applied as-is.
/// `+0.25` s is [Duration] of 250 ms, added to device UTC. `LinkStats.now`
/// (`crates/qn-engine/src/service.rs:1775`) is the data clock, not this
/// offset, and is not subtracted from the device clock.
library;

import 'package:quakeneko_pocket/core/realtime/app_time.dart';

/// [TimeSource] fed by stats notices. [sync] does nothing: the engine syncs.
final class EngineTimeSource implements TimeSource {
  /// Offset zero, not synced, until [update].
  EngineTimeSource();

  Duration _offset = Duration.zero;
  bool _synced = false;

  /// Stores [offset] and [synced] when either differs from the current value.
  void update({required Duration offset, required bool synced}) {
    if (_offset == offset && _synced == synced) return;
    _offset = offset;
    _synced = synced;
  }

  @override
  Duration get offset => _offset;

  @override
  bool get isSynced => _synced;

  @override
  Future<void> sync() async {}

  @override
  // wall-clock: device UTC plus the NTP offset the engine already measured.
  DateTime utcNow() => DateTime.now().toUtc().add(_offset);
}
