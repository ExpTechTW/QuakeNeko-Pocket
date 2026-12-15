/// In-memory [EngineClient] for waveform tests.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/engine_client.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';

/// Records commands and lets a test push frames and notices.
final class FakeEngineClient implements EngineClient {
  final StreamController<Uint8List> _frames =
      StreamController<Uint8List>.broadcast();
  final StreamController<EngineNotice> _notices =
      StreamController<EngineNotice>.broadcast();

  /// Command names, in call order.
  final List<String> calls = [];

  /// Last `connect_sources` payload.
  List<Map<String, Object?>>? sources;

  /// Last `connect_sources` refresh flag.
  bool? refresh;

  /// Last `subscribe_channels` codes.
  List<String>? subscribed;

  /// Last `unsubscribe_channels` codes.
  List<String>? unsubscribed;

  /// Last `set_viewport` object.
  Map<String, Object?>? viewport;

  /// Last `remove_viewport` id.
  String? removedId;

  /// Last search query.
  String? searchQuery;

  /// Last search limit.
  int? searchLimit;

  /// What [searchAvailableStreams] returns.
  List<String> searchResult = const [];

  /// Thrown from [connectSources] when set.
  Object? connectFailure;

  /// Whether a frame listener is still attached.
  bool get framesHasListener => _frames.hasListener;

  /// Whether a notice listener is still attached.
  bool get noticesHasListener => _notices.hasListener;

  /// Pushes one QNFR payload.
  void addFrame(Uint8List bytes) => _frames.add(bytes);

  /// Pushes one notice.
  void addNotice(EngineNotice notice) => _notices.add(notice);

  @override
  Stream<Uint8List> get frames => _frames.stream;

  @override
  Stream<EngineNotice> get notices => _notices.stream;

  @override
  Future<void> setViewport(Map<String, Object?> spec) async {
    calls.add('setViewport');
    viewport = spec;
  }

  @override
  Future<void> setHelicorder(Map<String, Object?> spec) async {}

  @override
  Future<void> removeViewport(String id) async {
    calls.add('removeViewport');
    removedId = id;
  }

  @override
  Future<void> connectDefault() async {
    calls.add('connectDefault');
  }

  @override
  Future<void> connectSources(
    List<Map<String, Object?>> sources, {
    required bool refresh,
  }) async {
    calls.add('connectSources');
    this.sources = sources;
    this.refresh = refresh;
    final failure = connectFailure;
    if (failure != null) throw failure;
  }

  @override
  Future<void> subscribeChannels(List<String> nslcs) async {
    calls.add('subscribeChannels');
    subscribed = nslcs;
  }

  @override
  Future<void> unsubscribeChannels(List<String> nslcs) async {
    calls.add('unsubscribeChannels');
    unsubscribed = nslcs;
  }

  @override
  Future<List<String>> searchAvailableStreams(
    String query, {
    required int limit,
  }) async {
    calls.add('searchAvailableStreams');
    searchQuery = query;
    searchLimit = limit;
    return searchResult;
  }

  @override
  Future<String> listAvailableStations() async => '[]';

  @override
  Future<void> disconnect() async {
    calls.add('disconnect');
  }

  @override
  Future<void> dispose() async {}
}
