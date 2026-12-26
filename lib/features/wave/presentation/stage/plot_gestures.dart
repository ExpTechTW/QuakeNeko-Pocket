/// Fingers on the wave stage.
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:quakeneko_pocket/shared/ui/pointer_input.dart';

/// What the first finger landed on.
enum PressKind {
  /// Nothing that this handles.
  none,

  /// The label column: only two fingers there mean something here, the rest is
  /// each label's own.
  labels,

  /// The plot.
  plot,

  /// The marker of the selected pick, which a sideways drag moves.
  marker,

  /// The plot while P or S is armed: the finger reads the time, and letting go
  /// places the pick.
  arm,
}

/// What the fingers do, told as it happens. Positions are the stage's own.
abstract interface class PlotTouch {
  /// What is at [at].
  PressKind pressAt(Offset at);

  /// The finger rests at [at], or has begun something there.
  void onHold(Offset at);

  /// A finger came and went at [at].
  void onTap(Offset at);

  /// One finger moves the plot sideways.
  void onPanStart(Offset at);

  /// It is at [at] now.
  void onPanUpdate(Offset at);

  /// It let go.
  void onPanEnd();

  /// Two fingers around [focal], on the plot or on the [labels].
  void onPinchStart(Offset focal, {required bool labels});

  /// They are [scale] times as far apart as at the start.
  void onPinchUpdate(Offset focal, double scale);

  /// One of them let go.
  void onPinchEnd();

  /// The finger rested long enough for the menu, or for a box.
  void onLongPress(Offset at);

  /// It draws a box since then, now at [at].
  void onBoxUpdate(Offset at);

  /// The box is done.
  void onBoxEnd(Offset at);

  /// It let go without a box.
  void onMenu(Offset at);

  /// The selected marker is taken at [at].
  void onMarkerStart(Offset at);

  /// It is at [at] now.
  void onMarkerUpdate(Offset at);

  /// It is let go.
  void onMarkerEnd(Offset at);

  /// The finger reads the time for the armed phase at [at].
  void onArmUpdate(Offset at);

  /// It let go: the pick goes there.
  void onArmEnd(Offset at);

  /// The system took the fingers away.
  void onCancel();
}

enum _Phase { idle, pressed, long, box, pan, pinch, marker, arm }

/// Tells one finger from two, a pan from a scroll, and a press from a drag.
///
/// One recognizer for all of them, because they turn into each other under the
/// same fingers: a second finger makes a pan a pinch, and lifting one makes it
/// a pan again. Rows scroll with the list's own recognizer, which wins when the
/// finger moves up or down first. A mouse has rules of its own
/// (`StageMouseRecognizer`).
final class PlotGestureRecognizer extends OneSequenceGestureRecognizer {
  /// A recognizer that tells [touch].
  PlotGestureRecognizer({this.touch, super.debugOwner})
    : super(supportedDevices: touchKinds);

  /// Who is told.
  PlotTouch? touch;

  /// How far a finger moves sideways before it is a pan. Less than the list
  /// needs to scroll, so a slanted drag is decided by its direction.
  static const double _slop = 10;

  /// A marker is held already, so it follows sooner.
  static const double _markerSlop = 4;

  /// The crosshair comes up after this, or at once when something begins.
  static const Duration _holdAfter = Duration(milliseconds: 120);

  /// The menu, or a box.
  static const Duration _longAfter = Duration(milliseconds: 450);

  final Map<int, Offset> _at = {};
  _Phase _phase = _Phase.idle;
  PressKind _kind = PressKind.none;
  Offset _start = Offset.zero;
  double _distance = 0;
  Timer? _hold;
  Timer? _long;

  @override
  String get debugDescription => 'wave stage';

  @override
  bool isPointerAllowed(PointerDownEvent event) {
    if (event.buttons != kPrimaryButton) return false;
    if (_at.isEmpty) return super.isPointerAllowed(event);
    // A second finger joins where the first one is; a third does nothing.
    return _at.length == 1 &&
        const {_Phase.pressed, _Phase.pan, _Phase.arm}.contains(_phase) &&
        (_kind == PressKind.labels) ==
            (touch?.pressAt(event.localPosition) == PressKind.labels);
  }

  @override
  void addAllowedPointer(PointerDownEvent event) {
    final at = event.localPosition;
    if (_at.isEmpty) {
      final kind = touch?.pressAt(at) ?? PressKind.none;
      if (kind == PressKind.none) return;
      super.addAllowedPointer(event);
      _at[event.pointer] = at;
      _kind = kind;
      _press(at);
      return;
    }
    super.addAllowedPointer(event);
    _at[event.pointer] = at;
    _pinch();
  }

  void _press(Offset at) {
    _start = at;
    if (_kind == PressKind.arm) {
      _phase = _Phase.arm;
      resolve(GestureDisposition.accepted);
      touch?.onArmUpdate(at);
      return;
    }
    _phase = _Phase.pressed;
    if (_kind == PressKind.labels) return;
    _hold = Timer(_holdAfter, () => touch?.onHold(_at.values.first));
    _long = Timer(_longAfter, () {
      _phase = _Phase.long;
      resolve(GestureDisposition.accepted);
      touch?.onLongPress(_at.values.first);
    });
  }

  void _stopTimers() {
    _hold?.cancel();
    _long?.cancel();
    _hold = null;
  }

  Offset get _focal =>
      _at.values.fold(Offset.zero, (sum, at) => sum + at) /
      _at.length.toDouble();

  double get _apart => _at.length < 2
      ? 0
      : math.max(1, (_at.values.first - _at.values.last).distance);

  void _pinch() {
    _stopTimers();
    switch (_phase) {
      case _Phase.pan:
        touch?.onPanEnd();
      case _Phase.arm:
        touch?.onCancel();
      case _:
    }
    _phase = _Phase.pinch;
    _distance = _apart;
    resolve(GestureDisposition.accepted);
    touch?.onPinchStart(_focal, labels: _kind == PressKind.labels);
  }

  @override
  void handleEvent(PointerEvent event) {
    if (!_at.containsKey(event.pointer)) return;
    switch (event) {
      case PointerMoveEvent():
        _at[event.pointer] = event.localPosition;
        _moved(event.localPosition);
      case PointerUpEvent():
        _lifted(event.pointer, event.localPosition);
        stopTrackingPointer(event.pointer);
      case PointerCancelEvent():
        _cancelled();
        stopTrackingPointer(event.pointer);
      case _:
    }
  }

  void _moved(Offset at) {
    switch (_phase) {
      case _Phase.idle:
        return;
      case _Phase.pressed:
        final moved = at - _start;
        final marker = _kind == PressKind.marker;
        final sideways =
            moved.dx.abs() >= (marker ? _markerSlop : _slop) &&
            moved.dx.abs() > moved.dy.abs();
        if (sideways && _kind != PressKind.labels) {
          _stopTimers();
          _phase = marker ? _Phase.marker : _Phase.pan;
          resolve(GestureDisposition.accepted);
          if (marker) {
            touch
              ?..onMarkerStart(_start)
              ..onMarkerUpdate(at);
          } else {
            // From here, or the plot would jump by the way that decided it.
            touch?.onPanStart(at);
          }
        } else if (moved.distance > kTouchSlop) {
          // Up or down where the rows do not scroll, or a slip on a label.
          _giveUp();
        } else if (_hold case Timer(isActive: false)) {
          touch?.onHold(at);
        }
      case _Phase.long || _Phase.box:
        if (_phase == _Phase.long && (at.dx - _start.dx).abs() < _slop) return;
        _phase = _Phase.box;
        touch?.onBoxUpdate(at);
      case _Phase.pan:
        touch?.onPanUpdate(at);
      case _Phase.pinch:
        touch?.onPinchUpdate(_focal, _apart / _distance);
      case _Phase.marker:
        touch?.onMarkerUpdate(at);
      case _Phase.arm:
        touch?.onArmUpdate(at);
    }
  }

  void _lifted(int pointer, Offset at) {
    _stopTimers();
    _at.remove(pointer);
    switch (_phase) {
      case _Phase.idle:
        return;
      case _Phase.pressed:
        if (_kind == PressKind.labels) {
          resolve(GestureDisposition.rejected);
        } else {
          resolve(GestureDisposition.accepted);
          touch?.onTap(at);
        }
      case _Phase.long:
        touch?.onMenu(at);
      case _Phase.box:
        touch?.onBoxEnd(at);
      case _Phase.pan:
        touch?.onPanEnd();
      case _Phase.marker:
        touch?.onMarkerEnd(at);
      case _Phase.arm:
        touch?.onArmEnd(at);
      case _Phase.pinch:
        touch?.onPinchEnd();
        if (_at.isNotEmpty && _kind != PressKind.labels) {
          // The other finger goes on alone.
          _start = _at.values.first;
          _phase = _Phase.pan;
          touch?.onPanStart(_start);
          return;
        }
    }
    _phase = _Phase.idle;
  }

  void _cancelled() {
    _stopTimers();
    _at.clear();
    if (_phase == _Phase.idle) return;
    _phase = _Phase.idle;
    resolve(GestureDisposition.rejected);
    touch?.onCancel();
  }

  /// The press was something else's.
  void _giveUp() {
    _stopTimers();
    _phase = _Phase.idle;
    _at.clear();
    resolve(GestureDisposition.rejected);
    touch?.onCancel();
  }

  @override
  void rejectGesture(int pointer) {
    if (_at.containsKey(pointer) && _phase == _Phase.pressed) {
      _stopTimers();
      _phase = _Phase.idle;
      _at.clear();
      touch?.onCancel();
    }
    stopTrackingPointer(pointer);
  }

  @override
  void didStopTrackingLastPointer(int pointer) {
    _stopTimers();
    if (_phase == _Phase.pressed) resolve(GestureDisposition.rejected);
    _phase = _Phase.idle;
    _at.clear();
  }

  @override
  void dispose() {
    _stopTimers();
    super.dispose();
  }
}
