/// What the waveform screen needs from the engine side.
library;

import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/features/wave/domain/connection_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/engine_stats.dart';
import 'package:quakeneko_pocket/features/wave/domain/nslc.dart';
import 'package:quakeneko_pocket/features/wave/domain/viewport_request.dart';

/// The repository methods the waveform screen uses.
///
/// Presentation cannot import the data layer (`tool/check/layering.sh`), so
/// it depends on this, and `WaveRepository` implements it.
abstract interface class WaveFeed {
  /// Decoded frames.
  Stream<QnfrFrame> get frames;

  /// Status notices.
  Stream<ConnectionState> get connection;

  /// Stats notices.
  Stream<EngineStats> get stats;

  /// Opens the default source and subscribes the default channels.
  Future<void> connectDefault();

  /// `subscribe_channels` for [channels].
  Future<void> subscribe(List<Nslc> channels);

  /// `unsubscribe_channels` for [channels].
  Future<void> unsubscribe(List<Nslc> channels);

  /// `set_viewport`.
  Future<void> setViewport(ViewportRequest request);

  /// Cancels the engine listeners and closes the three streams.
  Future<void> dispose();
}
