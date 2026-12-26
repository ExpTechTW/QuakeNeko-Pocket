/// The review desk's top bar: what it is, what it loaded, and its undo, redo
/// and save.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/review/domain/desk_chips.dart';
import 'package:quakeneko_pocket/features/review/presentation/open_desks.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/event/magnitude_warning.dart';
import 'package:quakeneko_pocket/shared/shell/fitting_row.dart';
import 'package:quakeneko_pocket/shared/shell/top_bar.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The monitor wall's role chip, `即時`.
class LiveRoleChip extends StatelessWidget {
  /// The chip.
  const LiveRoleChip({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return QnChip(
      label: l10n.wavesLive,
      color: context.qnColors.live,
      tooltip: l10n.liveShellRoleTip,
    );
  }
}

/// The review desk's role chip, `審閱 #1 ML 3.4 ● 未儲存`.
///
/// The magnitude is the current event's, else the one the catalogue gives the
/// earthquake that was handed over. A tap says what the parts mean or, with
/// [desks], opens the other desks; a long press then says what they mean.
class ReviewRoleChip extends StatelessWidget {
  /// The chip of the desk above it.
  const ReviewRoleChip({this.desks, super.key});

  /// The open desks, when there are others to go to.
  final List<QnMenuEntry> Function(BuildContext context)? desks;

  @override
  Widget build(BuildContext context) {
    final desk = context.read<WindowScope>();
    return ListenableBuilder(
      listenable: roleChipSource(desk),
      builder: (context, _) =>
          _RoleChip(roleChipOf(AppLocalizations.of(context), desk), desks),
    );
  }
}

class _RoleChip extends StatelessWidget {
  const _RoleChip(this.view, this.desks);

  final RoleChipView view;
  final List<QnMenuEntry> Function(BuildContext context)? desks;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final strong = text.micro.copyWith(
      color: colors.accent,
      fontWeight: FontWeight.w500,
    );
    final desks = this.desks;
    final tip = [
      l10n.reviewShellRoleTip,
      if (view.fromReference) l10n.reviewShellRoleReference,
      if (view.lowerBound) l10n.eventMagLowerBound,
    ].join('\n');
    final name = Text.rich(
      TextSpan(
        text: view.role,
        style: strong,
        children: [
          if (view.magnitude case final magnitude?)
            TextSpan(
              text: ' $magnitude',
              style: text.monoMicro.copyWith(color: colors.accent),
            ),
        ],
      ),
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
    );
    // The parts are as tall as a finger needs, and the chip is drawn as low as
    // any other behind them.
    return CustomPaint(
      painter: _ChipFace(
        height: context.qnDensity.fontMicro + 10,
        color: colors.accent,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 4,
          children: [
            Flexible(
              child: desks == null
                  ? QnPressable(
                      minTouch: context.qnDensity.toolbar,
                      // Not a control: what it says when it is touched.
                      reason: tip,
                      semanticLabel: view.text,
                      builder: (_, _) => name,
                    )
                  : QnMenu(
                      semanticLabel: l10n.desksSwitch,
                      entries: (context, _) => desks(context),
                      anchor: (context, menu) => QnPressable(
                        minTouch: context.qnDensity.toolbar,
                        tooltip: '${l10n.desksSwitch}\n$tip',
                        semanticLabel: '${view.text}, ${l10n.desksSwitch}',
                        expanded: menu.isOpen,
                        onPressed: menu.isOpen ? menu.close : menu.open,
                        builder: (_, _) => Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(child: name),
                            Icon(
                              Icons.arrow_drop_down,
                              size: context.qnDensity.icon,
                              color: colors.accent,
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
            if (view.warnings.isNotEmpty) MagnitudeWarning(view.warnings),
            if (view.mark case final mark?)
              ExcludeSemantics(
                child: Text(
                  mark,
                  maxLines: 1,
                  softWrap: false,
                  style: strong.copyWith(color: colors.warn),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// The face of a chip that is lower than what it holds.
class _ChipFace extends CustomPainter {
  const _ChipFace({required this.height, required this.color});

  final double height;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final box = QnRadius.allSmall.toRRect(
      Rect.fromCenter(
        center: size.center(Offset.zero),
        width: size.width,
        height: math.min(height, size.height),
      ),
    );
    canvas
      ..drawRRect(box, Paint()..color = color.withValues(alpha: 0.1))
      ..drawRRect(
        box.deflate(0.5),
        Paint()
          ..color = color.withValues(alpha: 0.4)
          ..style = PaintingStyle.stroke,
      );
  }

  @override
  bool shouldRepaint(_ChipFace old) =>
      old.height != height || old.color != color;
}

/// The review desk's data chip: what it loaded and, while the engine reports
/// the fetch, its real progress. A tap shows the data tab, where it is changed.
class ScopeChip extends StatelessWidget {
  /// The chip of the desk above it, never wider than [maxWidth].
  const ScopeChip({this.maxWidth = 544, super.key});

  /// How much of the bar it may take.
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final desk = context.read<ReviewDesk>();
    final session = context.read<EngineSession>();
    final offset = context.select<ConfigMirror, int>(
      (config) => config.general.value.timezone.offsetSeconds,
    );
    return ListenableBuilder(
      listenable: Listenable.merge([desk, session.history, session.mseed]),
      builder: (context, _) => _face(
        context,
        ScopeChipView.of(
          AppLocalizations.of(context),
          scope: desk.scope,
          history: session.history.value,
          mseed: session.mseed.value,
          offsetSeconds: offset,
        ),
      ),
    );
  }

  Widget _face(BuildContext context, ScopeChipView view) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final icon = context.qnDensity.fontSm + 1;
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: QnPressable(
        onPressed: () => showDataTab(context),
        tooltip: '${view.text}\n${l10n.reviewShellScopeTip}',
        semanticLabel: '${l10n.reviewShellDataTab} ${view.text}',
        builder: (context, state) => Container(
          height: context.qnDensity.control,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: state.lit ? colors.raised : null,
            borderRadius: QnRadius.all,
          ),
          foregroundDecoration: BoxDecoration(
            borderRadius: QnRadius.all,
            border: Border.all(color: colors.input),
          ),
          child: Stack(
            alignment: AlignmentDirectional.centerStart,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 6,
                  children: [
                    Icon(
                      Icons.storage,
                      size: icon,
                      color: colors.mutedForeground,
                    ),
                    Flexible(
                      child: Text(
                        view.label,
                        maxLines: 1,
                        softWrap: false,
                        overflow: TextOverflow.ellipsis,
                        style: text.monoSm,
                      ),
                    ),
                    if (view.status case final status?)
                      // What happens now is worth more room than its name.
                      Flexible(
                        flex: 2,
                        child: Text(
                          '· $status',
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.ellipsis,
                          style: text.monoSm.copyWith(
                            color: view.state == ScopeState.error
                                ? colors.danger
                                : colors.mutedForeground,
                          ),
                        ),
                      ),
                    Icon(
                      Icons.expand_more,
                      size: icon,
                      color: colors.mutedForeground,
                    ),
                  ],
                ),
              ),
              if (view.state == ScopeState.loading)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: QnProgressBar(
                    fraction: view.fraction,
                    label: view.status ?? view.label,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Opens the desk's left panel on 資料.
void showDataTab(BuildContext context) => context
    .read<WorkspaceController>()
    .setLeft(tab: LeftTab.data, collapsed: false);

/// The desk's undo, redo and save.
class ReviewActions extends StatelessWidget {
  /// The buttons of the desk above them.
  const ReviewActions({super.key});

  /// The same in a menu.
  static List<QnMenuEntry> entries(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locked = _locked(context.read<EngineSession>().event.value);
    final events = context.read<EventActions>();
    QnMenuItem item(String label, IconData icon, EventCommand command) =>
        QnMenuItem(
          label: label,
          icon: icon,
          reason: locked ? l10n.eventBusy : null,
          onPressed: () => events.command(command),
        );
    return [
      item(l10n.keysUndo, Icons.undo, const EventCommand.undo()),
      item(l10n.keysRedo, Icons.redo, const EventCommand.redo()),
      item(l10n.keysSave, Icons.save_outlined, const EventCommand.saveEvent()),
    ];
  }

  /// The engine refuses edits and saves while a job runs.
  static bool _locked(EventView? event) => event?.pending != null;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final events = context.read<EventActions>();
    return ValueListenableBuilder(
      valueListenable: context.read<EngineSession>().event,
      builder: (context, event, _) {
        final locked = _locked(event);
        VoidCallback? send(EventCommand command) =>
            locked ? null : () => events.command(command);
        return Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 2,
          children: [
            QnButton.icon(
              icon: Icons.undo,
              tooltip: l10n.keysUndo,
              reason: l10n.eventBusy,
              onPressed: send(const EventCommand.undo()),
            ),
            QnButton.icon(
              icon: Icons.redo,
              tooltip: l10n.keysRedo,
              reason: l10n.eventBusy,
              onPressed: send(const EventCommand.redo()),
            ),
            QnButton(
              label: l10n.eventpanelSave,
              icon: Icons.save_outlined,
              tooltip: l10n.keysSave,
              reason: l10n.eventBusy,
              onPressed: send(const EventCommand.saveEvent()),
            ),
          ],
        );
      },
    );
  }
}

/// The desk's top bar. The app gives the fields that are the same in both
/// windows, and what closes the desk.
class ReviewTopBar extends StatelessWidget {
  /// The bar of the desk above it.
  const ReviewTopBar({
    required this.onClose,
    this.desks,
    this.brand,
    this.time,
    this.problems,
    this.tools,
    super.key,
  });

  /// Closes the desk, after asking about unsaved changes.
  final VoidCallback onClose;

  /// See [ReviewRoleChip.desks].
  final List<QnMenuEntry> Function(BuildContext context)? desks;

  /// The app's mark, or the way back to the monitor wall.
  final Widget? brand;

  /// Jump to a time.
  final FittingGroup<TopBarGroup>? time;

  /// Problems not read yet.
  final FittingGroup<TopBarGroup>? problems;

  /// The log and the settings.
  final FittingGroup<TopBarGroup>? tools;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tools = this.tools;
    return TopBarFrame(
      brand: brand,
      role: ReviewRoleChip(desks: desks),
      data: FittingGroup(
        id: TopBarGroup.data,
        child: ScopeChip(
          // Its label is as long as it likes. A bar that gave it all it asks
          // for would have no room for save.
          maxWidth: math.min(544, MediaQuery.sizeOf(context).width * 0.36),
        ),
        entries: (context) => [
          QnMenuItem(
            label: l10n.reviewShellDataTab,
            icon: Icons.storage,
            onPressed: () => showDataTab(context),
          ),
        ],
      ),
      time: time,
      problems: problems,
      actions: const FittingGroup(
        id: TopBarGroup.actions,
        child: ReviewActions(),
        entries: ReviewActions.entries,
      ),
      tools: FittingGroup(
        id: TopBarGroup.tools,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ?tools?.child,
            QnButton.icon(
              icon: Icons.close,
              tooltip: l10n.reviewDeskClose,
              onPressed: onClose,
            ),
          ],
        ),
        entries: (context) => [
          ...?tools?.entries(context),
          QnMenuItem(
            label: l10n.reviewDeskClose,
            icon: Icons.close,
            onPressed: onClose,
          ),
        ],
      ),
    );
  }
}
