/// In-memory [EngineHub] for tests.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';

/// Windows a test answers for. The desks open by the engine's rules, `review`
/// and `MAX_DESKS` in `rust/src/hub.rs`, unless a test answers
/// `open_manual_window` itself.
final class FakeEngineHub implements EngineHub {
  /// Without a desk.
  FakeEngineHub() {
    live.answers['open_manual_window'] = _openManualWindow;
  }

  /// As many desks as the engine keeps.
  static const maxDesks = 4;

  @override
  final FakeEngineWindow live = FakeEngineWindow();

  @override
  final List<FakeEngineWindow> desks = [];

  /// The labels of the desks that were closed.
  final List<String> closedDesks = [];

  int _numbers = 0;

  /// The desk opened last, of those that are open.
  FakeEngineWindow? get desk => desks.lastOrNull;

  @override
  Future<FakeEngineWindow> openDesk({Map<String, Object?>? event}) async {
    final String label;
    try {
      label = await live.openManualWindow(event: event);
    } on EngineCommandException catch (error) {
      if (error.message == 'desk_limit') throw const DeskLimitException();
      rethrow;
    }
    for (final desk in desks) {
      if (desk.label == label) return desk;
    }
    final desk = FakeEngineWindow(label: label);
    desks.add(desk);
    return desk;
  }

  @override
  Future<void> closeDesk(String label) async {
    closedDesks.add(label);
    desks.removeWhere((desk) => desk.label == label);
  }

  /// What the hub was last told, null when nothing.
  bool? keepsMonitor;

  @override
  void keepMonitor({required bool outOfSight}) => keepsMonitor = outOfSight;

  @override
  Future<void> dispose() async {}

  Object? _openManualWindow(Map<String, Object?> args) {
    if (args['event'] != null) {
      for (final desk in desks.reversed) {
        if (!desk.hasUnsaved) return desk.label;
      }
    }
    if (desks.length >= maxDesks) {
      return const EngineCommandException('desk_limit');
    }
    final desk = FakeEngineWindow(label: 'manual-${++_numbers}');
    desks.add(desk);
    return desk.label;
  }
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

  Object? _event;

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
  void addNotice(EngineNotice notice) {
    if (notice.type == 'event') _event = notice.data['event'];
    _notices.add(notice);
  }

  /// Whether the latest `event` notice tells of unsaved changes.
  bool get hasUnsaved => switch (_event) {
    {'dirty': true} => true,
    {'events': final List<Object?> events} => events.any(
      (event) => event is Map && event['dirty'] == true,
    ),
    _ => false,
  };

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
