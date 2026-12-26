/// In-memory [EngineHub] for tests.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';

/// Windows a test answers for.
final class FakeEngineHub implements EngineHub {
  @override
  final FakeEngineWindow live = FakeEngineWindow()
    ..answers['open_manual_window'] = 'manual-1';

  @override
  FakeEngineWindow? desk;

  int _desks = 0;

  @override
  Future<FakeEngineWindow> openDesk() async =>
      desk ??= FakeEngineWindow(label: 'manual-${++_desks}');

  @override
  Future<void> closeDesk() async => desk = null;

  @override
  Future<void> dispose() async {}
}

/// Records commands and lets a test push frames and notices.
///
/// Notices are not replayed to a late listener, unlike the real window's.
final class FakeEngineWindow implements EngineWindow {
  /// The live window unless [label] says otherwise.
  FakeEngineWindow({this.label = 'main'});

  final StreamController<Uint8List> _frames =
      StreamController<Uint8List>.broadcast();
  final StreamController<EngineNotice> _notices =
      StreamController<EngineNotice>.broadcast();

  @override
  final String label;

  /// Every command so far, with its arguments.
  final List<(String, Map<String, Object?>)> calls = [];

  /// What a command answers: a value, an [Exception] to throw, or a function
  /// of its arguments that gives either. Null for a command that is not here.
  final Map<String, Object?> answers = {};

  /// Arguments of the last [command], or null when it was not called.
  Map<String, Object?>? lastArgs(String command) {
    for (final (name, args) in calls.reversed) {
      if (name == command) return args;
    }
    return null;
  }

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
  Future<Object?> invoke(
    String command, [
    Map<String, Object?> args = const {},
  ]) async {
    calls.add((command, args));
    var answer = answers[command];
    if (answer is Object? Function(Map<String, Object?>)) answer = answer(args);
    if (answer is Exception) throw answer;
    return answer;
  }

  @override
  Future<Uint8List> invokeBytes(
    String command, [
    Map<String, Object?> args = const {},
  ]) async => await invoke(command, args) as Uint8List? ?? Uint8List(0);
}
