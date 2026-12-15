/// [EngineClient] on top of [EngineSession].
library;

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/bridge/api/session.dart';
import 'package:quakeneko_pocket/core/engine/engine_client.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';

/// Splits the session's one stream into frames and notices.
final class RustEngineClient implements EngineClient {
  /// Listens to [session] until [dispose].
  RustEngineClient(this._session) {
    _subscription = _session.messages().listen(
      _onMessage,
      onError: (Object error, StackTrace stackTrace) {
        Log.handle(error, stackTrace, 'engine stream');
      },
    );
  }

  final EngineSession _session;
  final StreamController<Uint8List> _frames =
      StreamController<Uint8List>.broadcast();
  final StreamController<EngineNotice> _notices =
      StreamController<EngineNotice>.broadcast();
  StreamSubscription<EngineMessage>? _subscription;
  bool _closed = false;

  @override
  Stream<Uint8List> get frames => _frames.stream;

  @override
  Stream<EngineNotice> get notices => _notices.stream;

  void _onMessage(EngineMessage message) {
    switch (message) {
      case EngineMessage_Frame(:final field0):
        if (!_frames.isClosed) _frames.add(field0);
      case EngineMessage_Notice(:final field0):
        final notice = EngineNotice.fromJson(field0);
        if (notice != null && !_notices.isClosed) _notices.add(notice);
    }
  }

  @override
  Future<void> setViewport(Map<String, Object?> spec) {
    return _session.setViewport(specJson: jsonEncode(spec));
  }

  @override
  Future<void> setHelicorder(Map<String, Object?> spec) {
    return _session.setHelicorder(specJson: jsonEncode(spec));
  }

  @override
  Future<void> removeViewport(String id) {
    return _session.removeViewport(id: id);
  }

  @override
  Future<void> connectDefault() => _session.connectDefault();

  @override
  Future<void> connectSources(
    List<Map<String, Object?>> sources, {
    required bool refresh,
  }) {
    return _session.connectSources(
      sourcesJson: jsonEncode(sources),
      refresh: refresh,
    );
  }

  @override
  Future<void> subscribeChannels(List<String> nslcs) {
    return _session.subscribeChannels(nslcs: nslcs);
  }

  @override
  Future<void> unsubscribeChannels(List<String> nslcs) {
    return _session.unsubscribeChannels(nslcs: nslcs);
  }

  @override
  Future<List<String>> searchAvailableStreams(
    String query, {
    required int limit,
  }) {
    return _session.searchAvailableStreams(query: query, limit: limit);
  }

  @override
  Future<String> listAvailableStations() => _session.listAvailableStations();

  @override
  Future<void> disconnect() => _session.disconnect();

  @override
  Future<void> dispose() async {
    if (_closed) return;
    _closed = true;
    await _subscription?.cancel();
    await _session.shutdown();
    await _frames.close();
    await _notices.close();
  }
}
