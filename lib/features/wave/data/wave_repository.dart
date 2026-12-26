/// Sends the viewport and splits the engine streams.
///
/// The engine opens the sources and keeps the subscriptions by itself, so
/// what is drawn is all there is to ask for.
///
/// Frames that are not version-1 QNFR are logged and dropped. The three
/// streams here are broadcast and do not error for that reason.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr_decoder.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/features/wave/domain/connection_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/engine_stats.dart';
import 'package:quakeneko_pocket/features/wave/domain/viewport_request.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_feed.dart';

/// The waveform feature's view of one [EngineWindow].
///
/// The owner — the provider that will hold this — calls [dispose] from
/// `onDispose`.
final class WaveRepository implements WaveFeed {
  /// Listens to [window] until [dispose].
  WaveRepository(this._window) {
    _frameSubscription = _window.frames.listen(
      _onFrame,
      onError: _onFrameError,
    );
    _noticeSubscription = _window.notices.listen(
      _onNotice,
      onError: _onNoticeError,
    );
  }

  final EngineWindow _window;
  final StreamController<QnfrFrame> _frames =
      StreamController<QnfrFrame>.broadcast();
  final StreamController<ConnectionState> _connection =
      StreamController<ConnectionState>.broadcast();
  final StreamController<EngineStats> _stats =
      StreamController<EngineStats>.broadcast();
  late final StreamSubscription<Uint8List> _frameSubscription;
  late final StreamSubscription<EngineNotice> _noticeSubscription;
  bool _disposed = false;

  /// Decoded frames. A bad payload never arrives here.
  @override
  Stream<QnfrFrame> get frames => _frames.stream;

  /// `status` notices, one [ConnectionState] each.
  @override
  Stream<ConnectionState> get connection => _connection.stream;

  /// `stats` notices.
  @override
  Stream<EngineStats> get stats => _stats.stream;

  /// `set_viewport`.
  @override
  Future<void> setViewport(ViewportRequest request) {
    return _window.setViewport(request.toJson());
  }

  /// Cancels the engine listeners and closes [frames], [connection], and
  /// [stats]. A second call does nothing.
  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    await _frameSubscription.cancel();
    await _noticeSubscription.cancel();
    await _frames.close();
    await _connection.close();
    await _stats.close();
  }

  void _onFrame(Uint8List bytes) {
    if (_disposed) return;
    try {
      final frame = decodeQnfr(bytes);
      if (_disposed) return;
      _frames.add(frame);
    } on Object catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'dropped waveform frame');
    }
  }

  void _onFrameError(Object error, StackTrace stackTrace) {
    Log.handle(error, stackTrace, 'waveform frame stream');
  }

  void _onNotice(EngineNotice notice) {
    if (_disposed) return;
    final map = <String, Object?>{'type': notice.type, ...notice.data};
    switch (notice.type) {
      case 'status':
        if (!_connection.isClosed) {
          _connection.add(ConnectionState.fromNotice(map));
        }
      case 'stats':
        if (!_stats.isClosed) _stats.add(EngineStats.fromNotice(map));
    }
  }

  void _onNoticeError(Object error, StackTrace stackTrace) {
    Log.handle(error, stackTrace, 'waveform notice stream');
  }
}
