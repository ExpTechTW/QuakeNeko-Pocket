/// [EngineHub] on top of the Rust bridge.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/bridge/api/hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_lifecycle.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';

/// The process's hub.
///
/// The engines live in Rust and outlast this object: after a hot restart
/// [open] finds them running and takes them over.
final class RustEngineHub implements EngineHub {
  RustEngineHub._(this._page) : live = RustEngineWindow(liveWindow()) {
    _lifecycle = EngineLifecycle(
      onHide: () {
        _hidden = true;
        _suspend();
      },
      onShow: () {
        _hidden = false;
        _inTurn(() => hubResume(page: _page), 'resume');
      },
      onDetach: () => unawaited(dispose()),
    );
  }

  /// Starts the live engine, with its settings store in [dataDir], what it
  /// can download or compute again in [cacheDir], saved events in [eventsDir]
  /// and its log files in [logDir]. A store it cannot open is replaced by one in
  /// memory; it throws when a directory cannot be made.
  static Future<RustEngineHub> open({
    required String dataDir,
    required String cacheDir,
    required String eventsDir,
    required String logDir,
  }) async {
    final page = await hubOpen(
      dataDir: dataDir,
      cacheDir: cacheDir,
      eventsDir: eventsDir,
      logDir: logDir,
    );
    return RustEngineHub._(page);
  }

  /// What this isolate is to the engine, which may be another's by now.
  final int _page;
  late final EngineLifecycle _lifecycle;

  @override
  final RustEngineWindow live;

  /// What the engine answers instead of a label (`DESK_LIMIT` in
  /// `rust/src/hub.rs`).
  static const _limit = 'desk_limit';

  final Map<String, RustEngineWindow> _desks = {};
  Future<void> _deskTurn = Future<void>.value();
  Future<void> _turn = Future<void>.value();
  bool _closed = false;
  bool _hidden = false;
  bool _keepMonitor = false;

  @override
  List<EngineWindow> get desks => List.unmodifiable(_desks.values);

  @override
  Future<EngineWindow> openDesk({Map<String, Object?>? event}) =>
      _afterDesk(() async {
        if (_closed) throw const EngineCommandException('the engine is closed');
        final String label;
        try {
          label = await live.openManualWindow(event: event);
        } on EngineCommandException catch (error) {
          if (error.message == _limit) throw const DeskLimitException();
          rethrow;
        }
        // Closed meanwhile, and the desk with it.
        if (_closed) throw const EngineCommandException('the engine is closed');
        return _desks[label] ??= RustEngineWindow(label);
      });

  @override
  Future<void> closeDesk(String label) => _afterDesk(() async {
    final open = _desks.remove(label);
    if (open == null) return;
    await deskClose(window: label);
    await open.close();
  });

  @override
  void keepMonitor({required bool outOfSight}) {
    if (_keepMonitor == outOfSight) return;
    _keepMonitor = outOfSight;
    if (_hidden && !_closed) _suspend();
  }

  void _suspend() {
    final keep = _keepMonitor;
    _inTurn(() => hubSuspend(page: _page, keepMonitor: keep), 'suspend');
  }

  @override
  Future<void> dispose() async {
    if (_closed) return;
    _closed = true;
    _lifecycle.dispose();
    // Asked for first: the process may not live to see the rest.
    final closing = hubClose(page: _page);
    final open = [..._desks.values];
    _desks.clear();
    for (final desk in open) {
      await desk.close();
    }
    await live.close();
    await closing;
  }

  /// Runs [work] once the desk calls before it are done. An event must not be
  /// handed to a desk that is closing.
  Future<T> _afterDesk<T>(Future<T> Function() work) {
    final result = _deskTurn.then((_) => work());
    _deskTurn = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }

  /// Sends the lifecycle calls one after the other. They run on a thread pool
  /// in Rust, and a suspend that overtakes the resume after it would hold the
  /// frames back for good.
  void _inTurn(Future<void> Function() call, String name) {
    _turn = _turn.then((_) => call()).catchError((
      Object error,
      StackTrace stackTrace,
    ) {
      Log.handle(error, stackTrace, 'engine $name failed');
    });
  }
}

/// A window whose engine runs in Rust.
///
/// It listens to Rust from the start and for as long as it is open, so no
/// notice is lost before the first listener, and keeps what a later one needs.
final class RustEngineWindow implements EngineWindow {
  /// Subscribes to the window [label].
  RustEngineWindow(this.label) : _kinds = retainedNoticeKinds() {
    _subscription = windowMessages(window: label).listen(
      _onMessage,
      onError: (Object error, StackTrace stackTrace) {
        Log.handle(error, stackTrace, 'engine stream of $label');
      },
    );
  }

  /// Not kept for a listener that was not there: it is news only at once.
  static const _alert = 'monitor_alert';
  static const _review = 'review';

  @override
  final String label;

  /// The retained types, in the order a listener gets them.
  final List<String> _kinds;
  final Map<String, EngineNotice> _retained = {};

  /// What came while nobody listened, for the first who does: the latest
  /// notice of a type that is not retained, and the latest hand-off.
  EngineNotice? _missed;
  EngineNotice? _handOff;

  final Set<MultiStreamController<EngineNotice>> _listeners = {};
  final StreamController<Uint8List> _frames =
      StreamController<Uint8List>.broadcast();
  late final StreamSubscription<EngineMessage> _subscription;
  bool _closed = false;

  @override
  Stream<Uint8List> get frames => _frames.stream;

  @override
  late final Stream<EngineNotice> notices = Stream<EngineNotice>.multi(
    _onListen,
    isBroadcast: true,
  );

  @override
  Future<Object?> invoke(
    String command, [
    Map<String, Object?> args = const {},
  ]) async {
    return switch (await _call(command, args)) {
      EngineReply_Json(:final field0) => jsonDecode(field0),
      EngineReply_Bytes() => throw EngineCommandException(
        '$command answers with bytes',
      ),
      EngineReply_Failed(:final field0) => throw EngineCommandException(field0),
    };
  }

  @override
  Future<Uint8List> invokeBytes(
    String command, [
    Map<String, Object?> args = const {},
  ]) async {
    return switch (await _call(command, args)) {
      EngineReply_Bytes(:final field0) => field0,
      EngineReply_Json() => throw EngineCommandException(
        '$command does not answer with bytes',
      ),
      EngineReply_Failed(:final field0) => throw EngineCommandException(field0),
    };
  }

  /// Stops listening and ends both streams. The engine is not touched.
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    // Not awaited: with a stream from Rust it completes only when the next
    // message finds the listener gone.
    unawaited(_subscription.cancel());
    for (final listener in [..._listeners]) {
      listener.close();
    }
    _listeners.clear();
    await _frames.close();
  }

  /// `commandBegin` puts the call in line. It runs before this returns its
  /// future, so calls keep the order they are made in.
  Future<EngineReply> _call(String command, Map<String, Object?> args) {
    if (_closed) {
      throw EngineCommandException('$command: the window $label is closed');
    }
    final ticket = commandBegin(
      window: label,
      command: command,
      argsJson: args.isEmpty ? '' : jsonEncode(args),
    );
    return commandFinish(ticket: ticket);
  }

  void _onListen(MultiStreamController<EngineNotice> listener) {
    if (_closed) {
      listener.close();
      return;
    }
    for (final kind in _kinds) {
      if (_retained[kind] case final notice?) listener.add(notice);
    }
    if (_missed case final notice?) listener.add(notice);
    if (_handOff case final notice?) listener.add(notice);
    _missed = null;
    _handOff = null;
    _listeners.add(listener);
    listener.onCancel = () => _listeners.remove(listener);
  }

  void _onMessage(EngineMessage message) {
    if (_closed) return;
    switch (message) {
      case EngineMessage_Frame(:final field0):
        _frames.add(field0);
      case EngineMessage_Notice(:final field0):
        final notice = EngineNotice.fromJson(field0);
        if (notice != null) _onNotice(notice);
    }
  }

  void _onNotice(EngineNotice notice) {
    if (_kinds.contains(notice.type)) {
      _retained[notice.type] = notice;
    } else if (_listeners.isEmpty) {
      switch (notice.type) {
        case _alert:
          break;
        case _review:
          _handOff = notice;
        default:
          _missed = notice;
      }
    }
    for (final listener in _listeners) {
      listener.add(notice);
    }
  }
}
