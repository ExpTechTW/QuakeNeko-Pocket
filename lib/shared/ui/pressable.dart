/// The touch behaviour every control shares.
///
/// A control is at least [QnDensity.minTouch] tall to a finger, however short
/// it is drawn. A disabled one is not silent: a tap or a long press shows why
/// it is disabled, because a phone has no pointer to hover with and a control
/// that does nothing without saying why reads as a broken one.
library;

import 'dart:async';
import 'dart:ui' show SemanticsRole;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';

/// What a control is to a screen reader.
enum QnControlRole {
  /// Does something.
  button,

  /// One of several choices of which one holds.
  choice,

  /// Shows one of several panels.
  tab,

  /// An entry of a menu.
  menuItem,

  /// An entry of a menu that holds or does not.
  menuCheck,

  /// A row of a list that opens or selects something.
  row,
}

/// What a finger, a pointer or the keyboard is doing to a control.
@immutable
class QnPressState {
  /// A state.
  const QnPressState({
    required this.enabled,
    this.hovered = false,
    this.pressed = false,
  });

  /// Whether the control does anything.
  final bool enabled;

  /// Whether a pointer is over it.
  final bool hovered;

  /// Whether a finger is on it.
  final bool pressed;

  /// Whether it is drawn lit.
  bool get lit => enabled && (hovered || pressed);
}

/// A control: focus, touch, hover, semantics and the reason it is disabled.
///
/// [builder] draws it. It is enabled when [onPressed] is given.
class QnPressable extends StatefulWidget {
  /// A control drawn by [builder].
  const QnPressable({
    required this.builder,
    this.onPressed,
    this.onLongPress,
    this.onDoubleTap,
    this.reason,
    this.tooltip,
    this.semanticLabel,
    this.role = QnControlRole.button,
    this.selected,
    this.expanded,
    this.focusNode,
    this.autofocus = false,
    this.fill = false,
    this.minTouch = QnDensity.minTouch,
    this.focusRadius = QnRadius.all,
    super.key,
  });

  /// Draws the control for a state.
  final Widget Function(BuildContext context, QnPressState state) builder;

  /// What a tap does; null disables the control.
  final VoidCallback? onPressed;

  /// What a long press does; without it, a long press shows [tooltip].
  final VoidCallback? onLongPress;

  /// What a double tap does. A control that has one answers a single tap only
  /// after the double-tap time has passed, so give it to rows, not buttons.
  final VoidCallback? onDoubleTap;

  /// Why the control is disabled.
  final String? reason;

  /// What the control does, for one that is only an icon.
  final String? tooltip;

  /// Read instead of the control's own text.
  final String? semanticLabel;

  /// What the control is.
  final QnControlRole role;

  /// Whether it is the chosen one, or on; null when that has no meaning.
  final bool? selected;

  /// Whether what it opens is open; null when it opens nothing.
  final bool? expanded;

  /// A focus node of the host.
  final FocusNode? focusNode;

  /// Whether it takes the focus when it appears.
  final bool autofocus;

  /// Whether the drawn control fills the width it is given.
  final bool fill;

  /// The least height and width to a finger.
  final double minTouch;

  /// The corners of the focus ring.
  final BorderRadius focusRadius;

  @override
  State<QnPressable> createState() => _QnPressableState();
}

class _QnPressableState extends State<QnPressable> {
  final GlobalKey<TooltipState> _tooltip = GlobalKey<TooltipState>();
  Timer? _hide;
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  bool get _enabled => widget.onPressed != null;

  String get _message => (_enabled ? widget.tooltip : widget.reason) ?? '';

  @override
  void didUpdateWidget(QnPressable oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A control that goes from enabled to disabled under a finger never gets
    // the end of that touch.
    if (!_enabled) _pressed = false;
  }

  @override
  void dispose() {
    _hide?.cancel();
    super.dispose();
  }

  void _explain() {
    if (_message.isEmpty) return;
    unawaited(HapticFeedback.selectionClick());
    _tooltip.currentState?.ensureTooltipVisible();
    // Shown by hand, a tooltip stays until something else is touched.
    _hide?.cancel();
    _hide = Timer(const Duration(seconds: 4), Tooltip.dismissAllToolTips);
  }

  void _setPressed(bool pressed) {
    if (_pressed != pressed) setState(() => _pressed = pressed);
  }

  @override
  Widget build(BuildContext context) {
    final enabled = _enabled;
    final onLongPress = enabled && widget.onLongPress != null
        ? widget.onLongPress
        : _message.isEmpty
        ? null
        : _explain;
    final onTap = enabled
        ? widget.onPressed
        : _message.isEmpty
        ? null
        : _explain;
    final state = QnPressState(
      enabled: enabled,
      hovered: _hovered,
      pressed: _pressed,
    );

    Widget child = CustomPaint(
      foregroundPainter: _focused
          ? _FocusRingPainter(context.qnColors.ring, widget.focusRadius)
          : null,
      child: widget.builder(context, state),
    );
    child = ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: widget.minTouch,
        minWidth: widget.minTouch,
      ),
      child: widget.fill
          ? Align(
              heightFactor: 1,
              child: SizedBox(width: double.infinity, child: child),
            )
          : Center(widthFactor: 1, heightFactor: 1, child: child),
    );
    child = GestureDetector(
      behavior: HitTestBehavior.opaque,
      excludeFromSemantics: true,
      onTapDown: enabled ? (_) => _setPressed(true) : null,
      onTapUp: enabled ? (_) => _setPressed(false) : null,
      onTapCancel: enabled ? () => _setPressed(false) : null,
      onTap: onTap,
      onDoubleTap: enabled ? widget.onDoubleTap : null,
      onLongPress: onLongPress == null
          ? null
          : () {
              _setPressed(false);
              onLongPress();
            },
      child: child,
    );
    child = Tooltip(
      key: _tooltip,
      message: _message,
      triggerMode: TooltipTriggerMode.manual,
      // The reason is read from the semantics below, once.
      excludeFromSemantics: true,
      child: child,
    );
    child = FocusableActionDetector(
      enabled: enabled,
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      mouseCursor: enabled ? SystemMouseCursors.click : MouseCursor.defer,
      onShowFocusHighlight: (focused) => setState(() => _focused = focused),
      onShowHoverHighlight: (hovered) => setState(() => _hovered = hovered),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            widget.onPressed?.call();
            return null;
          },
        ),
      },
      child: child,
    );
    final selected = widget.selected;
    return Semantics(
      container: true,
      role: switch (widget.role) {
        QnControlRole.tab => SemanticsRole.tab,
        QnControlRole.menuItem => SemanticsRole.menuItem,
        QnControlRole.menuCheck => SemanticsRole.menuItemCheckbox,
        _ => null,
      },
      button: widget.role != QnControlRole.tab,
      enabled: enabled,
      selected: switch (widget.role) {
        QnControlRole.button || QnControlRole.menuCheck => null,
        _ => selected,
      },
      toggled: widget.role == QnControlRole.button ? selected : null,
      checked: widget.role == QnControlRole.menuCheck ? selected : null,
      inMutuallyExclusiveGroup: widget.role == QnControlRole.choice
          ? true
          : null,
      expanded: widget.expanded,
      label: widget.semanticLabel,
      hint: enabled ? null : widget.reason,
      tooltip: enabled && widget.semanticLabel == null ? widget.tooltip : null,
      onTap: enabled ? widget.onPressed : null,
      onLongPress: enabled ? widget.onLongPress : null,
      child: ExcludeSemantics(
        excluding: widget.semanticLabel != null,
        child: child,
      ),
    );
  }
}

/// The keyboard focus ring: 2 px, 1 px outside the control.
///
/// Drawn, not laid out: a ring that took room would move the row.
class _FocusRingPainter extends CustomPainter {
  _FocusRingPainter(this.color, this.radius);

  final Color color;
  final BorderRadius radius;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      radius.toRRect(Offset.zero & size).inflate(2),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_FocusRingPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}

/// A group of controls that the Tab key enters and leaves as one stop, with
/// the arrow keys moving between them.
///
/// Give [builder]'s nodes to the controls in order. The chosen one takes the
/// Tab stop, or the first when none is.
class QnRovingFocus extends StatefulWidget {
  /// A group of [count] controls.
  const QnRovingFocus({
    required this.count,
    required this.builder,
    this.current,
    this.axis = Axis.horizontal,
    this.onMoved,
    super.key,
  });

  /// How many controls there are.
  final int count;

  /// Builds the group with one focus node per control.
  final Widget Function(BuildContext context, List<FocusNode> nodes) builder;

  /// The chosen control.
  final int? current;

  /// Which arrow keys move.
  final Axis axis;

  /// The arrow keys moved to a control: tabs select it, choices do not.
  final ValueChanged<int>? onMoved;

  @override
  State<QnRovingFocus> createState() => _QnRovingFocusState();
}

class _QnRovingFocusState extends State<QnRovingFocus> {
  final List<FocusNode> _nodes = [];

  void _sync() {
    while (_nodes.length < widget.count) {
      _nodes.add(FocusNode());
    }
    while (_nodes.length > widget.count) {
      _nodes.removeLast().dispose();
    }
    final stop = widget.current ?? 0;
    for (final (index, node) in _nodes.indexed) {
      node.skipTraversal = index != stop;
    }
  }

  @override
  void dispose() {
    for (final node in _nodes) {
      node.dispose();
    }
    super.dispose();
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    final horizontal = widget.axis == Axis.horizontal;
    final step = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowLeft when horizontal => -1,
      LogicalKeyboardKey.arrowRight when horizontal => 1,
      LogicalKeyboardKey.arrowUp when !horizontal => -1,
      LogicalKeyboardKey.arrowDown when !horizontal => 1,
      _ => 0,
    };
    final from = _nodes.indexWhere((node) => node.hasFocus);
    if (step == 0 || from < 0) return KeyEventResult.ignored;
    // Disabled controls cannot take the focus; step over them.
    for (var i = 1; i < _nodes.length; i++) {
      final to = (from + step * i) % _nodes.length;
      if (!_nodes[to].canRequestFocus) continue;
      _nodes[to].requestFocus();
      widget.onMoved?.call(to);
      break;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    _sync();
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      // A node of its own would stand between a tab bar and its tabs.
      includeSemantics: false,
      onKeyEvent: _onKey,
      child: widget.builder(context, _nodes),
    );
  }
}
