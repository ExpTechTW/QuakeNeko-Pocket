/// Dialogs: one at a time, over the whole page.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/buttons.dart';

/// How large a dialog may be. All of them shrink to the screen.
enum QnModalSize {
  /// A question.
  sm(384),

  /// Details of one thing.
  md(660),

  /// A report.
  lg(880),

  /// A picture to share.
  full(1040),

  /// Sections beside their content, with a height of its own.
  xl(960, height: 720);

  const QnModalSize(this.width, {this.height});

  /// The widest it gets.
  final double width;

  /// Its height, for one that does not follow its content.
  final double? height;
}

/// The frame of a dialog: title and close button, a body, a row of actions.
///
/// The body scrolls and the actions stay: on a phone in landscape a dialog has
/// about 370 px, and the button that answers its question must be in them.
class QnModalFrame extends StatelessWidget {
  /// A dialog called [title].
  const QnModalFrame({
    required this.title,
    required this.child,
    required this.onClose,
    this.subtitle,
    this.headerActions = const [],
    this.actions = const [],
    this.size = QnModalSize.sm,
    this.fillHeight = false,
    this.scrollable = true,
    this.padding = const EdgeInsets.all(12),
    this.closeLabel,
    super.key,
  });

  /// What it is about.
  final String title;

  /// The body.
  final Widget child;

  /// Closes it. Null while it must not be closed.
  final VoidCallback? onClose;

  /// A second, smaller line under [title].
  final String? subtitle;

  /// Controls before the close button, for what applies to the whole body.
  final List<Widget> headerActions;

  /// The answers, the main one last.
  final List<Widget> actions;

  /// How large it may be.
  final QnModalSize size;

  /// Whether it is as tall as it may be whatever [child] needs, for a body that
  /// changes while it is open.
  final bool fillHeight;

  /// Whether the frame scrolls the body; false for one that does it itself.
  final bool scrollable;

  /// The room around the body.
  final EdgeInsetsGeometry padding;

  /// The name of the close button, the platform's word by default.
  final String? closeLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final phone = MediaQuery.sizeOf(context).shortestSide < 600;
    // The keyboard covers a dialog that does not move out of its way.
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    final body = Padding(padding: padding, child: child);
    final height = size.height ?? (fillHeight ? double.infinity : null);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(bottom: keyboard),
        child: Padding(
          padding: EdgeInsets.all(phone ? 8 : 16),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: size.width,
                maxHeight: size.height ?? double.infinity,
                minHeight: 0,
              ),
              child: Semantics(
                scopesRoute: true,
                namesRoute: true,
                explicitChildNodes: true,
                label: subtitle == null ? title : '$title, $subtitle',
                child: Container(
                  height: height,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: colors.panel,
                    borderRadius: QnRadius.all,
                    boxShadow: qnFloatingShadow,
                  ),
                  foregroundDecoration: BoxDecoration(
                    borderRadius: QnRadius.all,
                    border: Border.all(color: colors.border),
                  ),
                  child: Material(
                    type: MaterialType.transparency,
                    textStyle: context.qnText.ui,
                    child: Column(
                      mainAxisSize: height == null
                          ? MainAxisSize.min
                          : MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _header(context),
                        Flexible(
                          fit: height == null ? FlexFit.loose : FlexFit.tight,
                          child: scrollable
                              ? SingleChildScrollView(child: body)
                              : body,
                        ),
                        if (actions.isNotEmpty) _footer(context),
                      ],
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

  Widget _header(BuildContext context) => Container(
    constraints: BoxConstraints(minHeight: context.qnDensity.toolbar + 4),
    padding: const EdgeInsetsDirectional.only(start: 12, end: 4),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: context.qnColors.border)),
    ),
    child: Row(
      children: [
        Expanded(
          child: ExcludeSemantics(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.qnText.uiStrong,
                ),
                if (subtitle case final subtitle?)
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.qnText.microMuted,
                  ),
              ],
            ),
          ),
        ),
        ...headerActions,
        QnButton.icon(
          icon: Icons.close,
          tooltip: closeLabel ?? AppLocalizations.of(context).actionClose,
          onPressed: onClose,
        ),
      ],
    ),
  );

  Widget _footer(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      border: Border(top: BorderSide(color: context.qnColors.border)),
    ),
    // Wraps: three answers in English do not fit a 320 px screen.
    child: Wrap(
      alignment: WrapAlignment.end,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      children: actions,
    ),
  );
}

/// The dialog of a page, drawn from the page's state.
///
/// [modal] is the open one or null, so there is never a second. A tap beside
/// it, Escape and the system's back gesture call [onClose]; the host's state
/// then says null. It is part of the page's tree and reads its providers.
class QnModalHost extends StatefulWidget {
  /// Shows [modal] over [child].
  const QnModalHost({
    required this.child,
    required this.modal,
    required this.onClose,
    super.key,
  });

  /// The page.
  final Widget child;

  /// The open dialog, usually a [QnModalFrame].
  final Widget? modal;

  /// Closes it.
  final VoidCallback onClose;

  @override
  State<QnModalHost> createState() => _QnModalHostState();
}

class _QnModalHostState extends State<QnModalHost> {
  @override
  Widget build(BuildContext context) {
    final modal = widget.modal;
    return PopScope(
      canPop: modal == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) widget.onClose();
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Always at the same place in the tree: the page must not be built
          // anew, and lose its scroll positions, when a dialog opens.
          ExcludeFocus(
            excluding: modal != null,
            child: ExcludeSemantics(
              excluding: modal != null,
              child: widget.child,
            ),
          ),
          if (modal != null) _ModalLayer(onClose: widget.onClose, child: modal),
        ],
      ),
    );
  }
}

class _ModalLayer extends StatefulWidget {
  const _ModalLayer({required this.onClose, required this.child});

  final VoidCallback onClose;
  final Widget child;

  @override
  State<_ModalLayer> createState() => _ModalLayerState();
}

class _ModalLayerState extends State<_ModalLayer> {
  final FocusScopeNode _scope = FocusScopeNode(debugLabel: 'modal');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_scope.hasFocus) _scope.requestFocus();
    });
  }

  @override
  void dispose() {
    _scope.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Actions(
    actions: {
      DismissIntent: CallbackAction<DismissIntent>(
        onInvoke: (_) {
          widget.onClose();
          return null;
        },
      ),
    },
    child: FocusScope(
      node: _scope,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ModalBarrier(
            color: qnBackdrop,
            onDismiss: widget.onClose,
            semanticsLabel: MaterialLocalizations.of(context)
                .modalBarrierDismissLabel,
          ),
          widget.child,
        ],
      ),
    ),
  );
}

/// Shows a dialog from code, for a page without a [QnModalHost].
///
/// A dialog that is already open is replaced, so there is still only one.
Future<T?> showQnModal<T>(
  BuildContext context, {
  required Widget Function(
    BuildContext context,
    void Function([T? result]) close,
  )
  builder,
}) {
  final navigator = Navigator.of(context, rootNavigator: true);
  final open = _openModals[navigator];
  if (open != null && open.isActive) navigator.removeRoute(open);
  late final RawDialogRoute<T> route;
  route = RawDialogRoute<T>(
    barrierColor: qnBackdrop,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    transitionDuration: QnMotion.of(context, QnMotion.quick),
    pageBuilder: (context, _, _) => builder(context, ([result]) {
      if (route.isCurrent) {
        navigator.pop(result);
      } else if (route.isActive) {
        // Something opened over it since; that stays.
        navigator.removeRoute(route, result);
      }
    }),
    transitionBuilder: (context, animation, _, child) =>
        FadeTransition(opacity: animation, child: child),
  );
  _openModals[navigator] = route;
  unawaited(
    route.completed.whenComplete(() {
      if (_openModals[navigator] == route) _openModals[navigator] = null;
    }),
  );
  return navigator.push(route);
}

final Expando<Route<Object?>> _openModals = Expando('open modal');
