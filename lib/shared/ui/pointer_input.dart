/// Telling a mouse from a finger.
///
/// The same press means different things: a finger drags the time where a mouse
/// draws a box. Every plot has one recognizer for each, and these say whose a
/// pointer is.
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';

/// Whatever touches the screen itself. A mouse is not among them; what a
/// trackpad does arrives as a mouse and as pan and zoom.
const Set<PointerDeviceKind> touchKinds = {
  PointerDeviceKind.touch,
  PointerDeviceKind.stylus,
  PointerDeviceKind.invertedStylus,
  PointerDeviceKind.unknown,
};

/// A mouse, or the clicks of a trackpad.
const Set<PointerDeviceKind> mouseKinds = {PointerDeviceKind.mouse};

/// How near a mouse has to be to a mark. It is finer than a finger.
const double pointerReachPx = 8;

/// Whether ⌘ or Ctrl is held, which a selection adds with and a wheel zooms
/// with.
bool get modHeld =>
    HardwareKeyboard.instance.isMetaPressed ||
    HardwareKeyboard.instance.isControlPressed;

/// Whether Shift is held.
bool get shiftHeld => HardwareKeyboard.instance.isShiftPressed;

/// Whether [event] asks for a menu: the second button, or on an Apple device a
/// click with Control held.
bool isMenuClick(PointerDownEvent event) =>
    event.buttons & kSecondaryMouseButton != 0 ||
    event.buttons == kPrimaryButton &&
        defaultTargetPlatform == TargetPlatform.iOS &&
        HardwareKeyboard.instance.isControlPressed;

/// How far [event] turned the wheel, positive to the right and down.
///
/// Android's own axis is positive to the right, but the engine turns the sign
/// of both axes round.
Offset wheelDelta(PointerScrollEvent event) =>
    defaultTargetPlatform == TargetPlatform.android
    ? Offset(-event.scrollDelta.dx, event.scrollDelta.dy)
    : event.scrollDelta;

/// Takes the presses it [wants] before anything else gets them, also before a
/// native view under it.
base class PressRecognizer extends OneSequenceGestureRecognizer {
  /// A recognizer that wants nothing yet.
  PressRecognizer({super.debugOwner, super.supportedDevices})
    : super(allowedButtonsFilter: (_) => true);

  /// Whether a press is meant for this one.
  bool Function(PointerDownEvent event)? wants;

  /// Called when the button goes down.
  ValueChanged<PointerDownEvent>? onDown;

  /// Called while it is dragged.
  ValueChanged<PointerMoveEvent>? onMove;

  /// Called when the button comes up.
  ValueChanged<PointerUpEvent>? onUp;

  /// Called when the press ends without that.
  VoidCallback? onCancel;

  int? _pointer;

  @override
  String get debugDescription => 'press';

  @override
  bool isPointerAllowed(PointerDownEvent event) =>
      _pointer == null &&
      super.isPointerAllowed(event) &&
      (wants?.call(event) ?? false);

  @override
  void addAllowedPointer(PointerDownEvent event) {
    super.addAllowedPointer(event);
    _pointer = event.pointer;
    onDown?.call(event);
    resolve(GestureDisposition.accepted);
  }

  @override
  void handleEvent(PointerEvent event) {
    if (event.pointer != _pointer) return;
    switch (event) {
      case PointerMoveEvent():
        onMove?.call(event);
      case PointerUpEvent():
        _pointer = null;
        onUp?.call(event);
        stopTrackingPointer(event.pointer);
      case PointerCancelEvent():
        _cancel(event.pointer);
      case _:
    }
  }

  @override
  void rejectGesture(int pointer) {
    if (pointer == _pointer) _cancel(pointer);
  }

  void _cancel(int pointer) {
    _pointer = null;
    onCancel?.call();
    stopTrackingPointer(pointer);
  }

  @override
  void didStopTrackingLastPointer(int pointer) {}
}

/// Takes two fingers that swipe on a trackpad, before a list would scroll with
/// them.
///
/// Fingers that go apart or together are left alone, with the small swipe that
/// comes with them: a native view under it zooms with those by itself.
final class TrackpadScrollRecognizer extends OneSequenceGestureRecognizer {
  /// A recognizer that tells nobody yet.
  TrackpadScrollRecognizer({super.debugOwner})
    : super(supportedDevices: const {PointerDeviceKind.trackpad});

  /// Called with each step of a swipe.
  ValueChanged<PointerPanZoomUpdateEvent>? onScroll;

  final Set<int> _pinches = {};

  @override
  String get debugDescription => 'trackpad scroll';

  @override
  void addAllowedPointerPanZoom(PointerPanZoomStartEvent event) {
    super.addAllowedPointerPanZoom(event);
    startTrackingPointer(event.pointer, event.transform);
    resolvePointer(event.pointer, GestureDisposition.accepted);
  }

  @override
  void handleEvent(PointerEvent event) {
    switch (event) {
      case PointerPanZoomUpdateEvent():
        if ((event.scale - 1).abs() > 0.02) _pinches.add(event.pointer);
        if (_pinches.isEmpty) onScroll?.call(event);
      case PointerPanZoomEndEvent() || PointerCancelEvent():
        _pinches.remove(event.pointer);
        stopTrackingPointer(event.pointer);
      case _:
    }
  }

  @override
  void didStopTrackingLastPointer(int pointer) {}
}

/// A [PressRecognizer] of a mouse. Fingers never come here.
base class MousePressRecognizer extends PressRecognizer {
  /// A recognizer that wants nothing yet.
  MousePressRecognizer({super.debugOwner})
    : super(supportedDevices: mouseKinds);
}
