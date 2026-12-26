/// The top bar of both windows.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/version_label.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/features/events/domain/status_readout.dart';
import 'package:quakeneko_pocket/features/events/presentation/goto_time_control.dart';
import 'package:quakeneko_pocket/features/events/presentation/monitor_control.dart';
import 'package:quakeneko_pocket/features/events/presentation/source_control.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/shell/fitting_row.dart';
import 'package:quakeneko_pocket/shared/shell/top_bar.dart';
import 'package:quakeneko_pocket/shared/ui/neko_logo.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The monitor wall's top bar: `即時`, the source, the monitor, 跳到時間, then
/// the way to the review desk.
class LiveTopBar extends StatelessWidget {
  /// The bar. [role] is the live chip.
  const LiveTopBar({
    required this.role,
    required this.onOpenReview,
    required this.onManageSources,
    required this.onOpenLog,
    required this.onOpenSettings,
    this.desks,
    this.gotoTime,
    super.key,
  });

  /// See [TopBarFrame.role].
  final Widget role;

  /// Opens a review desk, while [desks] is null.
  final VoidCallback onOpenReview;

  /// The open review desks and the way to another; null while there is none.
  final List<QnMenuEntry> Function(BuildContext context)? desks;

  /// Opens the settings of the sources.
  final VoidCallback onManageSources;

  /// See [WindowTopBar.onOpenLog].
  final VoidCallback onOpenLog;

  /// See [WindowTopBar.onOpenSettings].
  final VoidCallback onOpenSettings;

  /// See [WindowTopBar.gotoTime].
  final MenuController? gotoTime;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // What the entries in the overflow menu show.
    context
      ..select((EngineSession session) => session.monitor.value?.state)
      ..select((ConfigMirror config) => config.status.value)
      ..select((ConfigMirror config) => config.sourceRows.value);
    final desks = this.desks;
    return WindowTopBar(
      role: role,
      data: sourceGroup(onManage: onManageSources),
      monitor: monitorGroup(),
      actions: FittingGroup(
        id: TopBarGroup.actions,
        child: desks == null
            ? QnButton(
                label: l10n.liveShellOpenReview,
                icon: Icons.open_in_new,
                variant: QnButtonVariant.primary,
                tooltip: l10n.liveShellOpenReviewTip,
                onPressed: onOpenReview,
              )
            : QnMenuButton(
                label: l10n.liveShellOpenReview,
                icon: Icons.open_in_new,
                variant: QnButtonVariant.primary,
                tooltip: l10n.liveShellOpenReviewTip,
                entries: desks,
              ),
        entries: (context) => [
          if (desks == null)
            QnMenuItem(
              label: l10n.liveShellOpenReview,
              icon: Icons.open_in_new,
              onPressed: onOpenReview,
            )
          else
            QnMenuItem.submenu(
              label: l10n.liveShellOpenReview,
              icon: Icons.open_in_new,
              children: desks(context),
            ),
        ],
      ),
      onOpenLog: onOpenLog,
      onOpenSettings: onOpenSettings,
      gotoTime: gotoTime,
    );
  }
}

/// A window's top bar: the parts both windows have, around their own.
///
/// Both have the brand, 跳到時間, the problems nobody has read, the log and the
/// settings. Opening the log counts as reading them.
class WindowTopBar extends StatelessWidget {
  /// The bar around a window's own [role], [data], [monitor] and [actions].
  const WindowTopBar({
    required this.role,
    required this.data,
    required this.actions,
    required this.onOpenLog,
    required this.onOpenSettings,
    this.monitor,
    this.gotoTime,
    super.key,
  });

  /// See [TopBarFrame.role].
  final Widget role;

  /// See [TopBarGroup.data].
  final FittingGroup<TopBarGroup> data;

  /// See [TopBarGroup.monitor].
  final FittingGroup<TopBarGroup>? monitor;

  /// See [TopBarGroup.actions].
  final FittingGroup<TopBarGroup> actions;

  /// Shows the log. The bar has marked its problems as read by then.
  final VoidCallback onOpenLog;

  /// Shows the settings.
  final VoidCallback onOpenSettings;

  /// Opens 跳到時間 from elsewhere, such as a keyboard shortcut.
  final MenuController? gotoTime;

  @override
  Widget build(BuildContext context) => TopBarFrame(
    brand: const Brand(),
    role: role,
    data: data,
    monitor: monitor,
    time: gotoTimeGroup(controller: gotoTime),
    problems: problemsGroup(context, onOpenLog: onOpenLog),
    actions: actions,
    tools: toolsGroup(
      context,
      onOpenLog: onOpenLog,
      onOpenSettings: onOpenSettings,
    ),
  );
}

int _unreadProblems(BuildContext context) => unreadProblems(
  context.select((EngineSession session) => session.problems.value.count),
  context.select((WorkspaceController page) => page.state.logSeen),
);

/// Opening the log counts as reading its problems.
void _openLog(BuildContext context, VoidCallback onOpenLog) {
  context.read<WorkspaceController>().setLogSeen(
    context.read<EngineSession>().problems.value.count,
  );
  onOpenLog();
}

/// The problems nobody has read, for the top bar of the window of [context];
/// null when there are none. The caller's build is run again when they change.
FittingGroup<TopBarGroup>? problemsGroup(
  BuildContext context, {
  required VoidCallback onOpenLog,
}) {
  final unread = _unreadProblems(context);
  if (unread == 0) return null;
  final label = AppLocalizations.of(context).topProblems(n: unread);
  void open() => _openLog(context, onOpenLog);
  return FittingGroup(
    id: TopBarGroup.problems,
    child: ProblemCount(unread, semanticLabel: label, onPressed: open),
    entries: (_) => [
      QnMenuItem(
        label: label,
        icon: Icons.warning_amber_rounded,
        onPressed: open,
      ),
    ],
  );
}

/// The log and the settings, for the top bar of the window of [context].
FittingGroup<TopBarGroup> toolsGroup(
  BuildContext context, {
  required VoidCallback onOpenLog,
  required VoidCallback onOpenSettings,
}) {
  final l10n = AppLocalizations.of(context);
  final unread = _unreadProblems(context);
  void openLog() => _openLog(context, onOpenLog);
  return FittingGroup(
    id: TopBarGroup.tools,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            QnButton.icon(
              icon: Icons.article_outlined,
              tooltip: l10n.panelLog,
              onPressed: openLog,
            ),
            if (unread > 0)
              PositionedDirectional(
                top: 6,
                end: 6,
                child: IgnorePointer(
                  child: QnDot(
                    semanticLabel: l10n.a11yUnread(n: unread),
                    color: context.qnColors.danger,
                  ),
                ),
              ),
          ],
        ),
        QnButton.icon(
          icon: Icons.settings_outlined,
          tooltip: l10n.actionSettings,
          onPressed: onOpenSettings,
        ),
      ],
    ),
    entries: (_) => [
      QnMenuItem(
        label: l10n.panelLog,
        icon: Icons.article_outlined,
        onPressed: openLog,
      ),
      QnMenuItem(
        label: l10n.actionSettings,
        icon: Icons.settings_outlined,
        onPressed: onOpenSettings,
      ),
    ],
  );
}

/// The mark, and on a wide window the name and the version of the engine.
class Brand extends StatelessWidget {
  /// The brand.
  const Brand({super.key});

  /// Below this width the mark stands alone: the source and the way to the
  /// review desk need the room more.
  static const double _named = 1000;

  @override
  Widget build(BuildContext context) {
    final version = versionLabel(
      context.select((EngineSession session) => session.version.value),
    );
    final text = context.qnText;
    return Semantics(
      container: true,
      label: ['QuakeNeko', if (version.isNotEmpty) version].join(' '),
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            NekoLogo(size: context.qnDensity.icon + 4),
            if (MediaQuery.sizeOf(context).width >= _named)
              Text.rich(
                TextSpan(
                  text: 'QuakeNeko',
                  children: [
                    if (version.isNotEmpty)
                      TextSpan(text: ' • $version', style: text.monoSmMuted),
                  ],
                ),
                maxLines: 1,
                softWrap: false,
                style: text.uiStrong,
              ),
          ],
        ),
      ),
    );
  }
}

/// `⚠ n`: problems. It opens the log.
class ProblemCount extends StatelessWidget {
  /// [count] problems.
  const ProblemCount(
    this.count, {
    required this.semanticLabel,
    required this.onPressed,
    this.minTouch = QnDensity.minTouch,
    super.key,
  });

  /// How many.
  final int count;

  /// What the number is, and what a tap does.
  final String semanticLabel;

  /// Opens the log.
  final VoidCallback onPressed;

  /// How tall its touch area is.
  final double minTouch;

  @override
  Widget build(BuildContext context) => QnPressable(
    onPressed: onPressed,
    tooltip: semanticLabel,
    semanticLabel: semanticLabel,
    minTouch: minTouch,
    builder: (context, state) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: state.lit ? context.qnColors.raised : null,
        borderRadius: QnRadius.all,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            size: context.qnDensity.fontSm + 3,
            color: context.qnColors.danger,
          ),
          Text(
            '$count',
            style: context.qnText.monoSm.copyWith(
              color: context.qnColors.danger,
            ),
          ),
        ],
      ),
    ),
  );
}
