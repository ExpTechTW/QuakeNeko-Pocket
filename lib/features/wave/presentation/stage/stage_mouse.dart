/// A mouse and a trackpad on the wave stage.
///
/// They do what they do on the desktop, and fingers do what they do on a phone
/// (`plot_gestures.dart`): the same drag moves the time for one and draws a box
/// for the other, so neither has the other's recognizer.
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_marks.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_rows.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/row_label.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_controller.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_touch.dart';
import 'package:quakeneko_pocket/shared/ui/pointer_input.dart';

/// How far a label is dragged before the row goes with it.
const double _labelSlop = 5;

/// What stands beside the pointer.
sealed class PointerTip {
  const PointerTip();
}

/// The letter of the armed phase: a click places it here.
@immutable
final class ArmedTip extends PointerTip {
  /// [phase] is armed.
  const ArmedTip(this.phase);

  /// The armed phase.
  final PickPhase phase;
}

/// Why a click places nothing here.
@immutable
final class BlockedTip extends PointerTip {
  /// Because a job runs when [busy], else because the row has no time axis.
  const BlockedTip({required this.busy});

  /// Whether a job holds the event.
  final bool busy;
}

/// Whose the pick under the pointer is.
@immutable
final class PickTip extends PointerTip {
  /// About [mark]; [busy] says why it cannot be moved.
  const PickTip(this.mark, {required this.busy});

  /// The pick.
  final WaveMark mark;

  /// Whether a job holds the event.
  final bool busy;
}

/// Where a pick is dragged to.
@immutable
final class MovedTip extends PointerTip {
  /// [mark], now at [time].
  const MovedTip(this.mark, this.time);

  /// The pick as it was.
  final WaveMark mark;

  /// Epoch seconds.
  final double time;
}

/// What the pressed button does.
sealed class _Drag {
  const _Drag();
}

/// Nothing yet: a click, or a box once it moves.
final class _Press extends _Drag {
  _Press(this.at, this.place, this.mode, {required this.onPick});

  final Offset at;
  final StagePlace place;
  final SelectMode mode;
  final bool onPick;
}

final class _Box extends _Drag {
  _Box(this.from, this.to);

  final StagePlace from;
  double to;
}

final class _Pick extends _Drag {
  _Pick(this.at, this.nslc, this.mode, this.mark) : time = mark.time;

  final Offset at;
  final String nslc;
  final SelectMode mode;
  final WaveMark mark;
  double time;
}

final class _Pan extends _Drag {
  _Pan(this.gesture);

  final WindowGesture gesture;
}

final class _Menu extends _Drag {
  const _Menu();
}

final class _Label extends _Drag {
  _Label(this.at, this.nslc, this.mode);

  final Offset at;
  final String nslc;
  final SelectMode mode;
  bool moved = false;
}

/// The lower edge of a label sets the height of the rows.
final class _Height extends _Drag {
  _Height({
    required this.at,
    required this.index,
    required this.rowPx,
    required this.scrolled,
  });

  final Offset at;
  final int index;
  final double rowPx;
  final double scrolled;
  int? px;
}

/// Turns a mouse and a trackpad into changes of the page, over the places and
/// the edits a [StageController] has.
final class StageMouse {
  /// The mouse on [_stage].
  StageMouse(this._stage) {
    _stage.scroll.addListener(_onScroll);
  }

  final StageController _stage;

  /// The shape of the pointer.
  final ValueNotifier<MouseCursor> cursor = ValueNotifier(MouseCursor.defer);

  /// The pick that is drawn as pointed at.
  final ValueNotifier<String?> hovered = ValueNotifier(null);

  /// What stands beside the pointer, at a place of the stage.
  final ValueNotifier<({Offset at, PointerTip what})?> tip = ValueNotifier(
    null,
  );

  /// Where the pointer is; null while it is not over the rows.
  Offset? _at;
  _Drag? _drag;

  /// The pick whose menu is open. It stays pointed at until that closes.
  String? _menuPick;
  ({String what, Duration at})? _lastClick;
  bool _waiting = false;
  final Stopwatch _watch = Stopwatch()..start();

  WorkspaceController get _workspace => _stage.scope.workspace;

  bool get _locked => _stage.picks.locked;

  PickPhase? get _armed =>
      _stage.picks.editable ? _workspace.state.armed : null;

  /// Frees what the stage listens to.
  void dispose() {
    _stage.scroll.removeListener(_onScroll);
    cursor.dispose();
    hovered.dispose();
    tip.dispose();
  }

  // ------------------------------------------------------------------ hovering

  /// The pointer is at [at].
  void hover(Offset at) {
    _at = at;
    final place = _stage.placeAt(at);
    if (place == null || _onLabels(at) && !_drags) {
      _clear();
    } else {
      _stage.pointAt(place);
    }
    refresh();
  }

  /// The pointer left the rows.
  void leave() {
    _at = null;
    if (_drag != null) return;
    _clear();
    refresh();
  }

  /// Puts right what the pointer shows after the page changed under it.
  void refresh() {
    final at = _at;
    final place = at == null ? null : _stage.placeAt(at);
    final drag = _drag;
    final mark =
        place == null || _onLabels(at!) || _armed != null || drag is _Pick
        ? null
        : _stage.markAt(place, reach: pointerReachPx);
    hovered.value = drag is _Pick ? null : _menuPick ?? mark?.id;
    cursor.value = _cursorOf(drag, at, place, mark);
    final what = _tipOf(drag, at, place, mark);
    tip.value = at == null || what == null ? null : (at: at, what: what);
  }

  bool get _drags => switch (_drag) {
    _Box() || _Pick() || _Pan() => true,
    _ => false,
  };

  bool _onLabels(Offset at) => at.dx < _stage.layout.labelWidth;

  void _clear() {
    _workspace.setCursor(null);
    _stage.readout.value = null;
  }

  MouseCursor _cursorOf(
    _Drag? drag,
    Offset? at,
    StagePlace? place,
    WaveMark? mark,
  ) {
    switch (drag) {
      case _Pan() || _Label(moved: true):
        return SystemMouseCursors.grabbing;
      case _Height():
        return SystemMouseCursors.resizeUpDown;
      case _Pick():
        return SystemMouseCursors.resizeLeftRight;
      case _:
    }
    if (at == null || place == null) return MouseCursor.defer;
    if (_onLabels(at)) {
      return _onEdge(place)
          ? SystemMouseCursors.resizeUpDown
          : _movable
          ? SystemMouseCursors.grab
          : SystemMouseCursors.basic;
    }
    if (_armed != null) {
      return _stage.hasTime(place) && !_locked
          ? SystemMouseCursors.precise
          : SystemMouseCursors.forbidden;
    }
    if (_locked) return SystemMouseCursors.progress;
    return mark != null && _stage.picks.editable
        ? SystemMouseCursors.resizeLeftRight
        : SystemMouseCursors.basic;
  }

  PointerTip? _tipOf(
    _Drag? drag,
    Offset? at,
    StagePlace? place,
    WaveMark? mark,
  ) {
    if (drag case _Pick(:final mark, :final time)) {
      return time == mark.time ? null : MovedTip(mark, time);
    }
    if (at == null || place == null || _onLabels(at)) return null;
    if (_armed case final phase?) {
      if (!_stage.hasTime(place)) return const BlockedTip(busy: false);
      return _locked ? const BlockedTip(busy: true) : ArmedTip(phase);
    }
    return mark != null && (mark.owner != MarkOwner.current || _locked)
        ? PickTip(mark, busy: _locked)
        : null;
  }

  /// The rows moved under a pointer that rests.
  void _onScroll() {
    if (_at == null || _waiting) return;
    _waiting = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _waiting = false;
      if (_at case final at?) hover(at);
    });
  }

  /// The menu that [press] opened is closed.
  void menuClosed() {
    if (_menuPick == null) return;
    _menuPick = null;
    refresh();
  }

  /// The pick under the pointer, or whose menu is open: the keys mean that one
  /// before the selected one.
  String? get pointedPick => _menuPick ?? hovered.value;

  // ------------------------------------------------------------------- buttons

  bool get _movable => _workspace.state.rows.length > 1;

  bool _onEdge(StagePlace place) => place.y >= _stage.layout.rowPx - rowEdgePx;

  static SelectMode get _mode => shiftHeld
      ? SelectMode.range
      : modHeld
      ? SelectMode.toggle
      : SelectMode.only;

  /// A button went down with [event].
  void press(PointerDownEvent event) {
    final at = event.localPosition;
    _at = at;
    final place = _stage.placeAt(at);
    if (place == null) return;
    if (isMenuClick(event)) {
      _drag = const _Menu();
      return;
    }
    _drag = _onLabels(at)
        ? _pressLabel(event, place)
        : _pressPlot(event, place);
    refresh();
  }

  _Drag? _pressLabel(PointerDownEvent event, StagePlace place) {
    if (event.buttons != kPrimaryButton) return null;
    return _onEdge(place)
        ? _Height(
            at: event.localPosition,
            index: place.index,
            rowPx: _stage.layout.rowPx,
            scrolled: _stage.scrolled,
          )
        : _Label(event.localPosition, place.row.label, _mode);
  }

  _Drag? _pressPlot(PointerDownEvent event, StagePlace place) {
    final at = event.localPosition;
    final alt = HardwareKeyboard.instance.isAltPressed;
    if (event.buttons == kMiddleMouseButton ||
        event.buttons == kPrimaryButton && alt) {
      return _stage.hasTime(place)
          ? _Pan(_workspace.beginGesture(focal: _stage.fractionAt(at)))
          : null;
    }
    if (event.buttons != kPrimaryButton) return null;
    if (_armed case final phase?) {
      if (_stage.hasTime(place) && !_locked) {
        _stage.picks.place(place.row.label, phase, place.time);
      }
      return null;
    }
    final mark = _stage.markAt(place, reach: pointerReachPx);
    if (mark != null && _stage.picks.editable && !_locked) {
      _stage.touch.value = MoveTouch(
        at: at,
        mark: mark,
        time: mark.time,
        byMouse: true,
      );
      return _Pick(at, place.row.label, _mode, mark);
    }
    // A pick that cannot be moved can still be selected.
    if (mark != null) _workspace.setSelectedPick(mark.id);
    return _Press(at, place, _mode, onPick: mark != null);
  }

  /// It moved while the button is down.
  void drag(PointerMoveEvent event) {
    final at = event.localPosition;
    final x = _stage.clampX(at.dx - _stage.layout.labelWidth);
    switch (_drag) {
      case null || _Menu():
        break;
      case _Press(at: final from, :final place, :final onPick):
        // A drag that starts on a pick would move it: it never draws a box.
        if (onPick ||
            !_stage.hasTime(place) ||
            (at.dx - from.dx).abs() < boxMinPx) {
          break;
        }
        _drag = _Box(place, x);
        _showBox(at, place.x, x);
      case final _Box box:
        box.to = x;
        _showBox(at, box.from.x, x);
      case final _Pick pick:
        if (pick.time == pick.mark.time && (at.dx - pick.at.dx).abs() < 1) {
          break;
        }
        pick.time = _stage.timeAt(x);
        _stage.touch.value = MoveTouch(
          at: at,
          mark: pick.mark,
          time: pick.time,
          byMouse: true,
        );
      case _Pan(:final gesture):
        gesture.dragTo(_stage.fractionAt(at));
      case final _Label label:
        if (!_movable) break;
        label.moved |= (at.dy - label.at.dy).abs() >= _labelSlop;
        if (label.moved) _stage.dragLabel(label.nslc, event.position);
      case final _Height height:
        _resize(height, at);
    }
    hover(at);
  }

  void _showBox(Offset at, double from, double to) =>
      _stage.touch.value = BoxTouch(at: at, from: from, to: to, byMouse: true);

  void _resize(_Height height, Offset at) {
    final next = clampRowHeightPx(height.rowPx + at.dy - height.at.dy);
    if (next == height.px) return;
    height.px = next;
    _stage.rowHeight.value = next;
    // The edge stays under the pointer, once the rows are laid out again.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_stage.scroll.hasClients || height.index == 0) return;
      final to = height.scrolled + height.index * (next - height.rowPx);
      _stage.scroll.jumpTo(to.clamp(0, _stage.scroll.position.maxScrollExtent));
    });
  }

  /// The button came up with [event].
  void release(PointerUpEvent event) {
    final at = event.localPosition;
    final drag = _drag;
    _drag = null;
    _stage.touch.value = null;
    switch (drag) {
      case null:
        break;
      case _Menu():
        _openMenu(at);
      case _Press(:final place, :final mode, :final onPick):
        _workspace.select(place.row.label, mode);
        if (!onPick) _workspace.setSelectedPick(null);
      case _Box(:final from, :final to):
        final range = boxZoomRange(
          startTime: from.time,
          endTime: _stage.timeAt(to),
          startX: from.x,
          endX: to,
        );
        if (range != null) _workspace.boxZoom(range.t0, range.t1);
      case _Pick(:final mark, :final time, :final nslc, :final mode):
        _workspace.setSelectedPick(mark.id);
        time == mark.time
            ? _stage.clickRow(nslc, mode)
            : _stage.picks.move(mark.id, time);
      case _Pan(:final gesture):
        gesture.end();
      case final _Label label:
        if (label.moved) {
          _stage.dropLabel(commit: true);
        } else if (_onLabels(at) &&
            _stage.placeAt(at)?.row.label == label.nslc) {
          _clickLabel(label.nslc, label.mode);
        }
      case _Height(:final px):
        if (px != null) {
          unawaited(_stage.saveHeight(px));
        } else if (_isSecond('height')) {
          unawaited(_stage.saveHeight(null));
        }
    }
    // It may have left the rows while the button was down.
    _at == null ? leave() : refresh();
  }

  void _clickLabel(String nslc, SelectMode mode) {
    _stage.clickRow(nslc, mode);
    if (_isSecond(nslc)) _stage.onOpenHelicorder(nslc);
  }

  /// Whether this click on [what] is the second of a double one.
  bool _isSecond(String what) {
    final now = _watch.elapsed;
    final last = _lastClick;
    final second =
        last != null &&
        last.what == what &&
        now - last.at < StageController.doubleTap;
    _lastClick = second ? null : (what: what, at: now);
    return second;
  }

  void _openMenu(Offset at) {
    final place = _stage.placeAt(at);
    if (place == null) return;
    final onPlot = !_onLabels(at) && _stage.hasTime(place);
    if (onPlot && _stage.picks.editable && _armed == null) {
      if (_stage.markAt(place, reach: pointerReachPx) case final mark?) {
        _stage.openMenu(PickMenuTarget(mark), at);
        _menuPick = mark.id;
        return;
      }
    }
    _stage.openMenu(
      RowMenuTarget(place.row.label, time: onPlot ? place.time : null),
      at,
    );
  }

  /// Ends the drag in progress and undoes it; false when there is none.
  bool cancel() {
    final drag = _drag;
    if (drag == null ||
        drag is _Press ||
        drag is _Menu ||
        drag is _Label && !drag.moved) {
      return false;
    }
    abort();
    return true;
  }

  /// The pointer is gone, or was something else's.
  void abort() {
    final drag = _drag;
    _drag = null;
    _stage.touch.value = null;
    switch (drag) {
      case _Pan(:final gesture):
        gesture.cancel();
      case _Label(moved: true):
        _stage.dropLabel(commit: false);
      case _Height():
        _stage.rowHeight.value = null;
      case _:
    }
    refresh();
  }

  // --------------------------------------------------------- wheel and trackpad

  /// Whether a wheel turned by [delta] moves the time rather than the rows.
  bool takes(Offset delta) => modHeld && delta.dy != 0 || _sideways(delta) != 0;

  static double _sideways(Offset delta) => delta.dx.abs() > delta.dy.abs()
      ? delta.dx
      : shiftHeld
      ? delta.dy
      : 0;

  /// A wheel turned by [delta] at [at]: with ⌘ or Ctrl it zooms around the
  /// pointer, sideways or with Shift it moves the time.
  void wheel(Offset delta, Offset at) {
    if (modHeld && delta.dy != 0) {
      final factor = math.exp((delta.dy * 0.004).clamp(-1.2, 1.2));
      return zoom(factor, at);
    }
    final width = _stage.layout.plotWidth;
    if (!(width > 0)) return;
    _workspace.wheelPan(
      _sideways(delta) / width,
      drawnT0: _stage.clock.value.left,
    );
  }

  /// Makes the span [factor] times as long around the pointer at [at].
  void zoom(double factor, Offset at) =>
      _workspace.wheelZoom(factor, focal: _stage.fractionAt(at));

  /// A wheel over the rows. What moves the time is taken before the list that
  /// would scroll with it.
  void onSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent || !takes(wheelDelta(event))) return;
    GestureBinding.instance.pointerSignalResolver.register(
      event,
      (_) => wheel(wheelDelta(event), event.localPosition),
    );
  }
}

/// Follows the buttons of a mouse on the stage.
///
/// It says nothing of a press before the arena is settled: a click that closes
/// a menu, or a panel that lies over the waves, does nothing else.
final class StageMouseRecognizer extends OneSequenceGestureRecognizer {
  /// A recognizer that tells [mouse].
  StageMouseRecognizer({super.debugOwner})
    : super(supportedDevices: mouseKinds, allowedButtonsFilter: (_) => true);

  /// Who is told.
  StageMouse? mouse;

  PointerDownEvent? _down;

  /// The end of a click the arena has not decided on yet.
  PointerUpEvent? _up;
  bool _begun = false;

  @override
  String get debugDescription => 'wave stage mouse';

  @override
  void addAllowedPointer(PointerDownEvent event) {
    if (_down != null) return;
    super.addAllowedPointer(event);
    _down = event;
    // The menu of another place opens at once, whatever is open now.
    if (isMenuClick(event)) resolve(GestureDisposition.accepted);
  }

  @override
  void acceptGesture(int pointer) {
    final down = _down;
    if (down == null || down.pointer != pointer || _begun) return;
    _begun = true;
    mouse?.press(down);
    if (_up case final up?) _release(up);
  }

  @override
  void rejectGesture(int pointer) {
    if (_down?.pointer == pointer) _end();
    stopTrackingPointer(pointer);
  }

  @override
  void handleEvent(PointerEvent event) {
    final down = _down;
    if (down == null || event.pointer != down.pointer) return;
    switch (event) {
      case PointerMoveEvent():
        if (!_begun &&
            (event.position - down.position).distance >
                computeHitSlop(event.kind, gestureSettings)) {
          resolve(GestureDisposition.accepted);
        }
        if (_begun) mouse?.drag(event);
      case PointerUpEvent():
        _begun ? _release(event) : _up = event;
        stopTrackingPointer(event.pointer);
      case PointerCancelEvent():
        _end();
        resolve(GestureDisposition.rejected);
        stopTrackingPointer(event.pointer);
      case _:
    }
  }

  void _release(PointerUpEvent up) {
    _forget();
    mouse?.release(up);
  }

  void _end() {
    final begun = _begun;
    _forget();
    if (begun) mouse?.abort();
  }

  void _forget() {
    _down = _up = null;
    _begun = false;
  }

  @override
  void didStopTrackingLastPointer(int pointer) {}
}

/// How one set of fingers on a trackpad is taken.
enum _Swipe { undecided, sideways, wheel, pinch }

/// Two fingers on a trackpad: apart they zoom, sideways they move the time, and
/// up or down is left to the list.
///
/// An iPad reports the way of the fingers and their distance as two devices, so
/// each pointer is decided by itself.
final class StageTrackpadRecognizer extends OneSequenceGestureRecognizer {
  /// A recognizer that tells [mouse].
  StageTrackpadRecognizer({super.debugOwner})
    : super(supportedDevices: const {PointerDeviceKind.trackpad});

  /// Who is told.
  StageMouse? mouse;

  /// Less than the list needs to scroll, as for a finger.
  static const double _slop = 10;

  /// How much further apart the fingers are when they zoom. Fingers that swipe
  /// change their distance a little.
  static const double _pinchSlop = 0.05;

  final Map<int, ({_Swipe swipe, Offset pan, double scale})> _fingers = {};

  @override
  String get debugDescription => 'wave stage trackpad';

  @override
  void addAllowedPointerPanZoom(PointerPanZoomStartEvent event) {
    super.addAllowedPointerPanZoom(event);
    startTrackingPointer(event.pointer, event.transform);
    _fingers[event.pointer] = (
      swipe: _Swipe.undecided,
      pan: Offset.zero,
      scale: 1,
    );
  }

  @override
  void handleEvent(PointerEvent event) {
    switch (event) {
      case PointerPanZoomUpdateEvent():
        _moved(event);
      case PointerPanZoomEndEvent() || PointerCancelEvent():
        if (_fingers.remove(event.pointer)?.swipe == _Swipe.undecided) {
          resolvePointer(event.pointer, GestureDisposition.rejected);
        }
        stopTrackingPointer(event.pointer);
      case _:
    }
  }

  void _moved(PointerPanZoomUpdateEvent event) {
    final last = _fingers[event.pointer];
    if (last == null) return;
    var swipe = last.swipe;
    // Fingers push the page where a wheel turns it: the other way.
    final delta = last.pan - event.localPan;
    if (swipe == _Swipe.undecided) {
      swipe = _decide(event, delta);
      if (swipe == _Swipe.undecided) return;
      _fingers[event.pointer] = (
        swipe: swipe,
        pan: event.localPan,
        scale: event.scale,
      );
      resolvePointer(event.pointer, GestureDisposition.accepted);
      return;
    }
    _fingers[event.pointer] = (
      swipe: swipe,
      pan: event.localPan,
      scale: event.scale,
    );
    final at = event.localPosition;
    switch (swipe) {
      case _Swipe.pinch when event.scale > 0:
        mouse?.zoom(last.scale / event.scale, at);
      case _Swipe.sideways when !_pinching:
        mouse?.wheel(Offset(delta.dx, 0), at);
      case _Swipe.wheel when !_pinching:
        mouse?.wheel(delta, at);
      case _:
    }
  }

  bool get _pinching =>
      _fingers.values.any((fingers) => fingers.swipe == _Swipe.pinch);

  _Swipe _decide(PointerPanZoomUpdateEvent event, Offset delta) {
    if ((event.scale - 1).abs() >= _pinchSlop) return _Swipe.pinch;
    if (delta.distance < _slop) return _Swipe.undecided;
    if (delta.dx.abs() > delta.dy.abs()) return _Swipe.sideways;
    // Up or down with a key held is the wheel's.
    return (mouse?.takes(delta) ?? false) ? _Swipe.wheel : _Swipe.undecided;
  }

  @override
  void acceptGesture(int pointer) {}

  @override
  void rejectGesture(int pointer) {
    _fingers.remove(pointer);
    stopTrackingPointer(pointer);
  }

  @override
  void didStopTrackingLastPointer(int pointer) {}
}
