/// The engine as the app talks to it. Widget tests supply a fake.
///
/// The Rust side is a port of the desktop shell, so the two halves of its
/// interface are the desktop's: commands go in by name with JSON arguments,
/// notices and frames come out. A window here is what a webview is there.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/engine_notice.dart';

/// Every engine of the process.
abstract interface class EngineHub {
  /// The monitor wall, label `main`. Its engine opens the saved sources and
  /// the monitor by itself when the app starts, and runs until [dispose].
  EngineWindow get live;

  /// The open review desks, labels `manual-N`, in the order they were opened.
  List<EngineWindow> get desks;

  /// Opens a new, empty review desk on an offline engine of its own.
  ///
  /// With [event], an `EventRef`, the engine chooses as the desktop does: the
  /// newest desk without unsaved changes is handed it, and only without such a
  /// desk a new one. Throws a [DeskLimitException] when a new one would be one
  /// too many.
  Future<EngineWindow> openDesk({Map<String, Object?>? event});

  /// Stops the engine of the desk [label]. Unsaved changes are lost: ask first.
  /// Does nothing when no such desk is open.
  Future<void> closeDesk(String label);

  /// Whether the monitor may go on while the app is out of sight; until this
  /// is told so, it stops there. True only while something keeps the process
  /// running. A change counts at once, also while the app is hidden.
  void keepMonitor({required bool outOfSight});

  /// Stops every engine. A second call is safe.
  Future<void> dispose();
}

/// One window's engine.
abstract interface class EngineWindow {
  /// `main`, or `manual-N` for a desk. A number is not used again.
  String get label;

  /// QNFR payloads of every viewport of this window. Broadcast, and not
  /// replayed: a frame can hold only what changed since the one before it, so
  /// a listener that starts later begins with the next `set_viewport`.
  Stream<Uint8List> get frames;

  /// The engine's notices. A new listener first gets the latest notice of
  /// each retained type, in the desktop's order, and then every notice as it
  /// comes.
  ///
  /// A `review` hand-off goes to the listeners there are, once. When there is
  /// none yet it waits for the first, so a desk's `EngineSession` is created
  /// before its `ConfigMirror`: the other way round the event is lost.
  Stream<EngineNotice> get notices;

  /// Runs a desktop command and returns its decoded JSON result, null for a
  /// command without one. [args] has the command's argument names in
  /// snake_case. Throws [EngineCommandException] when the engine refuses.
  ///
  /// Commands run in the order they are called, except the ones that wait for
  /// a server or a file: those run beside the others.
  Future<Object?> invoke(
    String command, [
    Map<String, Object?> args = const {},
  ]);

  /// [invoke] for a command that answers with an image.
  Future<Uint8List> invokeBytes(
    String command, [
    Map<String, Object?> args = const {},
  ]);
}

/// The engine refused a command, or it failed.
final class EngineCommandException implements Exception {
  /// [message] is the engine's own text, the one the desktop shows.
  const EngineCommandException(this.message);

  /// What went wrong. In English, or a message key such as `stale_revision`.
  final String message;

  @override
  String toString() => 'EngineCommandException: $message';
}

/// The command came after its window closed, so nothing ran it.
final class WindowClosedException extends EngineCommandException {
  /// [command] for the window [label].
  const WindowClosedException(String command, String label)
    : super('$command: the window $label is closed');
}

/// As many review desks are open as the engine allows: one has to close before
/// another opens.
final class DeskLimitException implements Exception {
  /// Says so.
  const DeskLimitException();

  @override
  String toString() => 'DeskLimitException: too many review desks are open';
}

/// Used when the library or the hub does not start. Every command throws.
/// [EngineWindow.notices] yields a `status` in phase `error` and a `problem`,
/// so a listener shows the engine as absent and not as connecting.
final class UnavailableEngineHub implements EngineHub {
  /// A hub that never reaches the native library.
  const UnavailableEngineHub();

  @override
  EngineWindow get live => const _UnavailableWindow();

  @override
  List<EngineWindow> get desks => const [];

  @override
  Future<EngineWindow> openDesk({Map<String, Object?>? event}) async =>
      throw _unavailable;

  @override
  Future<void> closeDesk(String label) async {}

  @override
  void keepMonitor({required bool outOfSight}) {}

  @override
  Future<void> dispose() async {}
}

const _unavailable = EngineCommandException('engine unavailable');

final class _UnavailableWindow implements EngineWindow {
  const _UnavailableWindow();

  @override
  String get label => 'main';

  @override
  Stream<Uint8List> get frames => const Stream<Uint8List>.empty();

  @override
  Stream<EngineNotice> get notices => Stream<EngineNotice>.multi((listener) {
    listener
      ..add(
        EngineNotice(
          type: 'status',
          data: {
            'source': '',
            'phase': 'error',
            'detail': _unavailable.message,
          },
        ),
      )
      ..add(
        EngineNotice(type: 'problem', data: {'message': _unavailable.message}),
      );
  });

  @override
  Future<Object?> invoke(
    String command, [
    Map<String, Object?> args = const {},
  ]) async => throw _unavailable;

  @override
  Future<Uint8List> invokeBytes(
    String command, [
    Map<String, Object?> args = const {},
  ]) async => throw _unavailable;
}
