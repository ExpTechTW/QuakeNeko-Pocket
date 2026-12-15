/// [WaveFeed] that forwards to a [WaveRepository] under test.
library;

import 'dart:async';

import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/features/wave/data/wave_repository.dart';
import 'package:quakeneko_pocket/features/wave/domain/connection_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/engine_stats.dart';
import 'package:quakeneko_pocket/features/wave/domain/nslc.dart';
import 'package:quakeneko_pocket/features/wave/domain/viewport_request.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_feed.dart';

/// The feed [WaveController] tests and the home waveform tests share.
///
/// [closed] completes when [dispose] finishes, so a test can wait until the
/// repository streams are shut.
final class FakeWaveFeed implements WaveFeed {
  /// [repository] is the in-memory engine the test pushes frames into.
  FakeWaveFeed(this._repository, [this._closed]);

  final WaveRepository _repository;
  final Completer<void>? _closed;

  @override
  Stream<QnfrFrame> get frames => _repository.frames;

  @override
  Stream<ConnectionState> get connection => _repository.connection;

  @override
  Stream<EngineStats> get stats => _repository.stats;

  @override
  Future<void> connectDefault() => _repository.connectDefault();

  @override
  Future<void> subscribe(List<Nslc> channels) =>
      _repository.subscribe(channels);

  @override
  Future<void> unsubscribe(List<Nslc> channels) =>
      _repository.unsubscribe(channels);

  @override
  Future<void> setViewport(ViewportRequest request) =>
      _repository.setViewport(request);

  @override
  Future<void> dispose() {
    final result = _repository.dispose();
    final closed = _closed;
    if (closed != null) unawaited(result.whenComplete(closed.complete));
    return result;
  }
}
