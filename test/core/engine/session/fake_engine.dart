import 'dart:async';

import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';
import 'package:quakeneko_pocket/core/engine/session/boot_cache.dart';

import '../notices.dart';

/// An engine window that records commands and answers with [answer].
final class FakeEngine {
  FakeEngine({this.answer = _nothing});

  static Object? _nothing(String command, JsonMap args) => null;

  /// The reply of a command; throw to refuse it.
  Object? Function(String command, JsonMap args) answer;

  /// Every command sent, with its arguments.
  final List<(String, JsonMap)> sent = [];

  final StreamController<EngineNotice> _notices = StreamController.broadcast(
    sync: true,
  );

  Stream<EngineNotice> get notices => _notices.stream;

  void push(String type, [JsonMap data = const {}]) =>
      _notices.add(notice(type, data));

  Future<Object?> invoke(String command, JsonMap args) async {
    sent.add((command, args));
    return answer(command, args);
  }

  /// The `cmd` of every command of one kind.
  List<Object?> commands(String command) => [
    for (final (name, args) in sent)
      if (name == command) args['cmd'],
  ];

  Future<void> close() => _notices.close();
}

/// The boot cache's storage in memory.
final class MemoryBootStorage implements BootStorage {
  MemoryBootStorage([this.text]);

  String? text;
  int writes = 0;

  @override
  String? read() => text;

  @override
  void write(String text) {
    this.text = text;
    writes += 1;
  }
}

/// Lets the microtasks and the zero timers run.
Future<void> settle() => Future<void>.delayed(Duration.zero);
