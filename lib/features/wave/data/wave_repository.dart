/// Sends waveform commands and splits the engine streams.
///
/// Frames that are not version-1 QNFR are logged and dropped. The three
/// streams here are broadcast and do not error for that reason.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/engine_client.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr_decoder.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/features/wave/domain/connection_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/data_source.dart';
import 'package:quakeneko_pocket/features/wave/domain/default_channels.dart';
import 'package:quakeneko_pocket/features/wave/domain/engine_stats.dart';
import 'package:quakeneko_pocket/features/wave/domain/nslc.dart';
import 'package:quakeneko_pocket/features/wave/domain/viewport_request.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_feed.dart';

/// The waveform feature's view of one [EngineClient].
///
/// The owner — the provider that will hold this — calls [dispose] from
/// `onDispose`.
final class WaveRepository implements WaveFeed {
  /// Listens to [client] until [dispose].
  WaveRepository(this._client) {
    _frameSubscription = _client.frames.listen(
      _onFrame,
      onError: _onFrameError,
    );
    _noticeSubscription = _client.notices.listen(
      _onNotice,
      onError: _onNoticeError,
    );
  }

  final EngineClient _client;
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

  /// Connects [defaultDataSource] and subscribes [defaultChannels].
  ///
  /// Does not call `EngineClient.connectDefault`. That command is
  /// `SourceConfig::taiwan()`, which waits on `INFO STREAMS`. The live test
  /// in `rust/src/api/session.rs` opens the socket with `connect_sources`
  /// (`refresh: false`) and then `subscribe_channels` for the explicit
  /// streams. `set_viewport` is [setViewport]: `px_width` is the device
  /// width, which this layer does not know, so a placeholder viewport is not
  /// sent.
  @override
  Future<void> connectDefault() async {
    await _client.connectSources([defaultDataSource.toJson()], refresh: false);
    await subscribe(defaultChannels);
  }

  /// `subscribe_channels`. Codes are `NET.STA.LOC.CHA`.
  @override
  Future<void> subscribe(List<Nslc> channels) {
    return _client.subscribeChannels([for (final nslc in channels) nslc.code]);
  }

  /// `unsubscribe_channels`.
  @override
  Future<void> unsubscribe(List<Nslc> channels) {
    return _client.unsubscribeChannels([
      for (final nslc in channels) nslc.code,
    ]);
  }

  /// `set_viewport`.
  @override
  Future<void> setViewport(ViewportRequest request) {
    return _client.setViewport(request.toJson());
  }

  /// `remove_viewport`.
  Future<void> removeViewport(String id) => _client.removeViewport(id);

  /// Drops every source.
  Future<void> disconnect() => _client.disconnect();

  /// Substring search. A code [Nslc.parse] rejects is skipped.
  Future<List<Nslc>> searchStreams(String query, {int limit = 60}) async {
    final raw = await _client.searchAvailableStreams(query, limit: limit);
    final found = <Nslc>[];
    for (final code in raw) {
      final nslc = Nslc.parse(code);
      if (nslc != null) found.add(nslc);
    }
    return found;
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
