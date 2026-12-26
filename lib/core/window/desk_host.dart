/// The review desks of the app.
///
/// The desktop opens a window per desk. A phone shows one page at a time, so
/// the desks stay open behind it: one is on the desk's page or was last, and
/// the others go on without a page.
library;

import 'dart:async';
import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';

/// The desk has edits that were not saved, and closing it would lose them. Ask
/// the user, then ask again with `discard`.
final class DeskUnsavedException implements Exception {
  /// Says so.
  const DeskUnsavedException();

  @override
  String toString() => 'DeskUnsavedException: the desk has unsaved changes';
}

/// Opens, hands over and closes the desks. Listeners hear when one opens or
/// closes, and when another one is on the desk's page.
final class DeskHost extends ChangeNotifier {
  /// Over [_hub]. [onOpen] sets up what has to run for as long as a desk is
  /// open; it gives its disposers to [WindowScope.attach].
  DeskHost(this._hub, {this._onOpen});

  final EngineHub _hub;
  final void Function(WindowScope desk)? _onOpen;
  final List<WindowScope> _desks = [];
  WindowScope? _desk;
  Future<void> _turn = Future<void>.value();
  bool _disposed = false;

  /// The open desks, in the order they were opened.
  late final List<WindowScope> desks = UnmodifiableListView(_desks);

  /// The desk its page shows, or showed last. Null when it has closed, until
  /// [show] names another.
  WindowScope? get desk => _desk;

  /// Whether closing [desk] would lose edits.
  static bool hasUnsaved(WindowScope desk) =>
      hasUnsavedEdits(desk.session.state.event);

  /// Puts [desk] on the desk's page. Does nothing when it has closed.
  void show(WindowScope desk) {
    if (identical(_desk, desk) || !_desks.contains(desk)) return;
    _desk = desk;
    notifyListeners();
  }

  /// A new, empty desk, or one whose first query is [range]. Throws a
  /// [DeskLimitException] when it would be one too many.
  Future<WindowScope> open({({double t0, double t1})? range}) =>
      _inTurn(() async => _scopeOf(await _hub.openDesk(), range: range));

  /// The desk that got [event]: the engine chooses the newest one without
  /// unsaved changes, else opens another. Throws as [open] does.
  Future<WindowScope> review(ReviewRef event) =>
      _inTurn(() async => _scopeOf(await _hub.openDesk(event: event.toJson())));

  /// Closes [desk] and its engine. Throws a [DeskUnsavedException] when that
  /// would lose edits, unless [discard] is set. Does nothing when it has closed.
  Future<void> close(WindowScope desk, {bool discard = false}) =>
      _inTurn(() async {
        if (!_desks.contains(desk)) return;
        if (!discard && hasUnsaved(desk)) throw const DeskUnsavedException();
        _desks.remove(desk);
        if (identical(_desk, desk)) _desk = null;
        notifyListeners();
        desk.dispose();
        // Not waited for: the engine finishes what it is at, and the page can
        // leave meanwhile. The hub opens the next desk after it.
        unawaited(
          _hub.closeDesk(desk.window.label).catchError((
            Object error,
            StackTrace stackTrace,
          ) {
            Log.handle(error, stackTrace, 'closing ${desk.window.label}');
          }),
        );
      });

  @override
  void dispose() {
    _disposed = true;
    for (final desk in _desks) {
      desk.dispose();
    }
    _desks.clear();
    _desk = null;
    super.dispose();
  }

  /// The scope over [window]: the one it has, or a new one.
  WindowScope _scopeOf(EngineWindow window, {({double t0, double t1})? range}) {
    for (final desk in _desks) {
      if (identical(desk.window, window)) return desk;
    }
    final desk = WindowScope.desk(window, range: range);
    if (_disposed) {
      desk.dispose();
      throw const EngineCommandException('the app is closing');
    }
    _desks.add(desk);
    _onOpen?.call(desk);
    notifyListeners();
    return desk;
  }

  /// One at a time: an event must not go to a desk that is closing.
  Future<T> _inTurn<T>(Future<T> Function() work) {
    final result = _turn.then((_) => work());
    _turn = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }
}
