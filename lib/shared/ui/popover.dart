/// Surfaces that float over the page beside the control that opened them.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/shared/ui/pointer_input.dart';

/// Builds the control that opens a popover.
typedef QnAnchorBuilder = Widget Function(
  BuildContext context,
  MenuController controller,
);

/// A surface that floats beside [anchor] while it is open.
///
/// The content is part of the page's own widget tree: it reads the same
/// providers and rebuilds with the same state, which a pushed route would not.
/// It closes on a touch outside (which does nothing else), on Escape, on the
/// system's back gesture and when the screen turns.
class QnPopover extends StatefulWidget {
  /// A popover showing [content].
  const QnPopover({
    required this.anchor,
    required this.content,
    this.controller,
    this.width,
    this.padding = const EdgeInsets.all(12),
    this.onOpen,
    this.onClose,
    this.semanticLabel,
    super.key,
  });

  /// The control that opens it, with [MenuController.open], and closes it.
  final QnAnchorBuilder anchor;

  /// What floats, given where it was opened when that was a point.
  final Widget Function(BuildContext context, Offset? position) content;

  /// A controller of the host, to open or close it from elsewhere.
  final MenuController? controller;

  /// The width of the surface; as wide as its content without one.
  final double? width;

  /// The room around the content.
  final EdgeInsetsGeometry padding;

  /// Called when it has opened.
  final VoidCallback? onOpen;

  /// Called when it has closed.
  final VoidCallback? onClose;

  /// Read when it opens.
  final String? semanticLabel;

  @override
  State<QnPopover> createState() => _QnPopoverState();
}

class _QnPopoverState extends State<QnPopover> {
  final MenuController _own = MenuController();

  /// Whether it stands at a point of the anchor rather than beside it.
  bool _atPoint = false;

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller ?? _own;
    return RawMenuAnchor(
      controller: controller,
      useRootOverlay: true,
      consumeOutsideTaps: true,
      onOpen: widget.onOpen,
      onClose: widget.onClose,
      // The anchor counts as inside, so a menu of a point in it would stay open
      // when a mouse clicks beside it.
      builder: (context, controller, _) => RawGestureDetector(
        excludeFromSemantics: true,
        gestures: {
          MousePressRecognizer:
              GestureRecognizerFactoryWithHandlers<MousePressRecognizer>(
                () => MousePressRecognizer(debugOwner: this),
                (recognizer) => recognizer
                  // The second button opens the menu of another point.
                  ..wants = ((event) =>
                      _atPoint && controller.isOpen && !isMenuClick(event))
                  ..onDown = ((_) => controller.close()),
              ),
        },
        child: widget.anchor(context, controller),
      ),
      overlayBuilder: (context, info) {
        _atPoint = info.position != null;
        return _Floating(
          info: info,
          onDismiss: controller.close,
          width: widget.width,
          padding: widget.padding,
          semanticLabel: widget.semanticLabel,
          child: widget.content(context, info.position),
        );
      },
    );
  }
}

class _Floating extends StatefulWidget {
  const _Floating({
    required this.info,
    required this.onDismiss,
    required this.width,
    required this.padding,
    required this.semanticLabel,
    required this.child,
  });

  final RawMenuOverlayInfo info;
  final VoidCallback onDismiss;
  final double? width;
  final EdgeInsetsGeometry padding;
  final String? semanticLabel;
  final Widget child;

  @override
  State<_Floating> createState() => _FloatingState();
}

class _FloatingState extends State<_Floating> with WidgetsBindingObserver {
  final FocusScopeNode _scope = FocusScopeNode(debugLabel: 'popover');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Moves the focus in, so that the arrow keys act here and a keyboard that
    // was up for the page behind goes away.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_scope.hasFocus) _scope.requestFocus();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scope.dispose();
    super.dispose();
  }

  /// The keyboard came up or went away. The page's own [MediaQuery] does not
  /// say so: a scaffold takes the insets out for its body.
  @override
  void didChangeMetrics() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final view = MediaQueryData.fromView(View.of(context));
    final info = widget.info;
    final position = info.position;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) widget.onDismiss();
      },
      child: CustomSingleChildLayout(
        delegate: _FloatingLayout(
          anchor: position == null
              ? info.anchorRect
              : (info.anchorRect.topLeft + position) & Size.zero,
          atPoint: position != null,
          inset: EdgeInsets.only(
            left: math.max(8, view.viewPadding.left),
            top: math.max(8, view.viewPadding.top),
            right: math.max(8, view.viewPadding.right),
            bottom: math.max(
              8,
              math.max(view.viewPadding.bottom, view.viewInsets.bottom + 4),
            ),
          ),
        ),
        child: TapRegion(
          groupId: info.tapRegionGroupId,
          onTapOutside: (_) => widget.onDismiss(),
          child: FocusScope(
            node: _scope,
            child: Semantics(
              scopesRoute: true,
              namesRoute: widget.semanticLabel != null,
              explicitChildNodes: true,
              label: widget.semanticLabel,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.raised,
                  borderRadius: QnRadius.all,
                  boxShadow: qnFloatingShadow,
                ),
                child: DecoratedBox(
                  position: DecorationPosition.foreground,
                  decoration: BoxDecoration(
                    borderRadius: QnRadius.all,
                    border: Border.all(color: colors.border),
                  ),
                  child: Material(
                    type: MaterialType.transparency,
                    textStyle: context.qnText.ui,
                    child: SizedBox(
                      width: widget.width,
                      child: SingleChildScrollView(
                        padding: widget.padding,
                        child: widget.child,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Puts a surface under its anchor, or over it where there is more room, and
/// always inside the screen, clear of the notch and the keyboard.
class _FloatingLayout extends SingleChildLayoutDelegate {
  _FloatingLayout({
    required this.anchor,
    required this.atPoint,
    required this.inset,
  });

  final Rect anchor;

  /// Opened at a finger instead of at a control: it may cover the point, and
  /// stands beside the finger rather than under it.
  final bool atPoint;

  final EdgeInsets inset;

  static const double _gap = 4;

  /// Below this, a surface covers its anchor rather than be a slit.
  static const double _least = 160;

  double _below(Size size) => size.height - inset.bottom - anchor.bottom - _gap;

  double get _above => anchor.top - _gap - inset.top;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    final size = constraints.biggest;
    final all = math.max(0, size.height - inset.vertical).toDouble();
    final beside = math.max(_below(size), _above);
    return BoxConstraints(
      maxWidth: math.max(0, size.width - inset.horizontal),
      maxHeight: atPoint || beside < _least ? all : math.min(all, beside),
    );
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    double within(double value, double low, double high) =>
        math.max(low, math.min(value, high));
    final right = size.width - inset.right - childSize.width;
    final bottom = size.height - inset.bottom - childSize.height;
    if (atPoint) {
      final after = anchor.left + 12;
      final x = after <= right ? after : anchor.left - 12 - childSize.width;
      return Offset(
        within(x, inset.left, right),
        within(anchor.top, inset.top, bottom),
      );
    }
    final under = childSize.height <= _below(size) || _below(size) >= _above;
    return Offset(
      within(anchor.left, inset.left, right),
      within(
        under ? anchor.bottom + _gap : anchor.top - _gap - childSize.height,
        inset.top,
        bottom,
      ),
    );
  }

  @override
  bool shouldRelayout(_FloatingLayout oldDelegate) =>
      oldDelegate.anchor != anchor ||
      oldDelegate.atPoint != atPoint ||
      oldDelegate.inset != inset;
}
