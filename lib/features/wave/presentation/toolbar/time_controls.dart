/// The start of the wave toolbar: where the window is and how long.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Earlier, later, wider, the span, narrower and the window before.
///
/// It is always on the line. Where that is short, the span's name gives way.
class TimeControls extends StatelessWidget {
  /// The controls of [workspace], whose window is [span] seconds long.
  const TimeControls({
    required this.workspace,
    required this.span,
    required this.live,
    required this.canBack,
    super.key,
  });

  static const double _narrow = 360;

  /// What they change.
  final WorkspaceController workspace;

  /// The length of the window, in seconds.
  final double span;

  /// Whether the window follows now.
  final bool live;

  /// Whether there is a window to go back to.
  final bool canBack;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final preset = spanPresetIndex(span);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        QnButton.icon(
          icon: Icons.chevron_left,
          tooltip: l10n.wavePanBack,
          onPressed: () => workspace.pan(-panStep),
        ),
        QnButton.icon(
          icon: Icons.chevron_right,
          tooltip: l10n.wavePanForward,
          onPressed: live ? null : () => workspace.pan(panStep),
          reason: live ? l10n.wavePanForwardLive : null,
        ),
        QnButton.icon(
          icon: Icons.remove,
          tooltip: l10n.waveZoomOut,
          onPressed: () => workspace.zoom(zoomStep),
        ),
        Flexible(
          child: QnMenu(
            semanticLabel: l10n.waveSpan,
            anchor: (context, controller) => QnButton(
              label: formatSpan(span, l10n),
              // The figure says more than the arrow where there is room for
              // one of them.
              trailingIcon: MediaQuery.sizeOf(context).width < _narrow
                  ? null
                  : Icons.arrow_drop_down,
              tooltip: l10n.waveSpan,
              variant: QnButtonVariant.ghost,
              expanded: controller.isOpen,
              onPressed: controller.isOpen ? controller.close : controller.open,
            ),
            entries: (context, _) => [
              for (final (index, seconds) in spanPresets.indexed)
                QnMenuItem(
                  label: formatSpan(seconds, l10n),
                  checked: index == preset,
                  onPressed: () => workspace.setSpan(seconds),
                ),
            ],
          ),
        ),
        QnButton.icon(
          icon: Icons.add,
          tooltip: l10n.waveZoomIn,
          onPressed: () => workspace.zoom(1 / zoomStep),
        ),
        QnButton.icon(
          icon: Icons.undo,
          tooltip: l10n.waveBack,
          onPressed: canBack ? workspace.back : null,
          reason: canBack ? null : l10n.waveBackEmpty,
        ),
      ],
    );
  }
}
