/// The engine as the app talks to it. Widget tests supply a fake.
library;

import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/engine_notice.dart';

/// Commands and the two streams that come out of one engine session.
///
/// The Rust side has a single pump. [frames] and [notices] are that pump
/// split in two. Nothing here connects a source; the caller does.
abstract interface class EngineClient {
  /// QNFR payloads. Viewport `analyze` never appears.
  Stream<Uint8List> get frames;

  /// Desktop `notice_json` objects. A bad payload is omitted.
  Stream<EngineNotice> get notices;

  /// Desktop `set_viewport`. [spec] is a `ViewportSpec` object.
  Future<void> setViewport(Map<String, Object?> spec);

  /// Desktop `set_helicorder`. [spec] is a `HelicorderSpec` object.
  Future<void> setHelicorder(Map<String, Object?> spec);

  /// Desktop `remove_viewport`.
  Future<void> removeViewport(String id);

  /// Desktop `connect`: the Taiwan EarthScope source.
  Future<void> connectDefault();

  /// Desktop `connect_sources`.
  Future<void> connectSources(
    List<Map<String, Object?>> sources, {
    required bool refresh,
  });

  /// Desktop `subscribe_channels`. Each entry is `NET.STA.LOC.CHA`.
  Future<void> subscribeChannels(List<String> nslcs);

  /// Desktop `unsubscribe_channels`.
  Future<void> unsubscribeChannels(List<String> nslcs);

  /// Desktop `search_available_streams`.
  Future<List<String>> searchAvailableStreams(
    String query, {
    required int limit,
  });

  /// Desktop `list_available_stations`, the JSON array as text.
  Future<String> listAvailableStations();

  /// Desktop `disconnect`.
  Future<void> disconnect();

  /// Stops the pump and the engine. A second call is safe.
  Future<void> dispose();
}

/// Used when the library or `EngineSession.start` fails. Commands do nothing.
/// [notices] yields one `problem` so a listener can tell the engine is absent.
final class UnavailableEngineClient implements EngineClient {
  /// A client that never reaches the native library.
  const UnavailableEngineClient();

  static const EngineNotice _problem = EngineNotice(
    type: 'problem',
    data: {'message': 'engine unavailable'},
  );

  @override
  Stream<Uint8List> get frames => const Stream<Uint8List>.empty();

  @override
  Stream<EngineNotice> get notices =>
      Stream<EngineNotice>.multi((controller) => controller.add(_problem));

  @override
  Future<void> setViewport(Map<String, Object?> spec) async {}

  @override
  Future<void> setHelicorder(Map<String, Object?> spec) async {}

  @override
  Future<void> removeViewport(String id) async {}

  @override
  Future<void> connectDefault() async {}

  @override
  Future<void> connectSources(
    List<Map<String, Object?>> sources, {
    required bool refresh,
  }) async {}

  @override
  Future<void> subscribeChannels(List<String> nslcs) async {}

  @override
  Future<void> unsubscribeChannels(List<String> nslcs) async {}

  @override
  Future<List<String>> searchAvailableStreams(
    String query, {
    required int limit,
  }) async => const [];

  @override
  Future<String> listAvailableStations() async => '[]';

  @override
  Future<void> disconnect() async {}

  @override
  Future<void> dispose() async {}
}
