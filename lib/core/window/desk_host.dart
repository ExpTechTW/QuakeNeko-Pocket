/// The one review desk of the app.
///
/// The desktop opens a window per desk. A phone has room for one, so it stays
/// open while the user is on the monitor wall, and a second one can only
/// replace it.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';

/// The desk has edits that were not saved, and what was asked for would lose
/// them. Ask the user, then ask again with `discard`.
final class DeskUnsavedException implements Exception {
  /// Says so.
  const DeskUnsavedException();

  @override
  String toString() => 'DeskUnsavedException: the desk has unsaved changes';
}

/// Opens, hands over and closes the desk. Listeners hear when it is another
/// one, or none.
final class DeskHost extends ChangeNotifier {
  /// Over [_hub]. [onOpen] sets up what has to run for as long as a desk is
  /// open; it gives its disposers to [WindowScope.attach].
  DeskHost(this._hub, {this._onOpen});

  final EngineHub _hub;
  final void Function(WindowScope desk)? _onOpen;
  WindowScope? _desk;
  Future<void> _turn = Future<void>.value();
  bool _disposed = false;

  /// The open desk, null when there is none.
  WindowScope? get desk => _desk;

  /// Whether closing the desk would lose edits.
  bool get hasUnsaved => hasUnsavedEdits(_desk?.session.state.event);

  /// The open desk as it is, or a new, empty one.
  Future<WindowScope> open() => _inTurn(() async => _desk ?? await _start());

  /// A new desk whose first query is [t0]–[t1]. An open one is closed for it;
  /// throws [DeskUnsavedException] when that would lose edits and [discard]
  /// is false.
  Future<WindowScope> openRange(double t0, double t1, {bool discard = false}) =>
      _inTurn(() async {
        _guard(discard);
        await _stop();
        return _start(range: (t0: t0, t1: t1));
      });

  /// Hands [event] to the desk, opening one when there is none. Throws
  /// [DeskUnsavedException] when the open one has edits, unless [discard] is
  /// set.
  Future<WindowScope> review(ReviewRef event, {bool discard = false}) =>
      _inTurn(() async {
        _guard(discard);
        // The engine refuses a hand-off over edits, so a desk the user gave
        // up is closed first.
        if (hasUnsaved) await _stop();
        await _hub.live.openManualWindow(event: event.toJson());
        return _desk ?? await _start();
      });

  /// Closes the desk and its engine. Throws [DeskUnsavedException] when that
  /// would lose edits, unless [discard] is set.
  Future<void> close({bool discard = false}) => _inTurn(() async {
    _guard(discard);
    await _stop();
  });

  @override
  void dispose() {
    _disposed = true;
    _desk?.dispose();
    _desk = null;
    super.dispose();
  }

  void _guard(bool discard) {
    if (!discard && hasUnsaved) throw const DeskUnsavedException();
  }

  Future<WindowScope> _start({({double t0, double t1})? range}) async {
    final window = await _hub.openDesk();
    final desk = WindowScope.desk(window, range: range);
    if (_disposed) {
      desk.dispose();
      throw const EngineCommandException('the app is closing');
    }
    _desk = desk;
    _onOpen?.call(desk);
    notifyListeners();
    return desk;
  }

  Future<void> _stop() async {
    final desk = _desk;
    if (desk == null) return;
    _desk = null;
    notifyListeners();
    desk.dispose();
    await _hub.closeDesk();
  }

  /// One at a time: a second tap on 審閱 must not open a second desk while the
  /// first one starts.
  Future<T> _inTurn<T>(Future<T> Function() work) {
    final result = _turn.then((_) => work());
    _turn = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }
}
