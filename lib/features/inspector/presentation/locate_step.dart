import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart'
    show EventSection;
import 'package:quakeneko_pocket/features/inspector/domain/auto_tables.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/arrivals_table.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/auto_locate_controller.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/global_stations_button.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/origin_details_card.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Step 4: the velocity model, the location, and what it was made from.
class LocateStep extends StatelessWidget {
  /// The step for [event].
  const LocateStep({
    required this.event,
    required this.autoLocate,
    required this.maxTableHeight,
    super.key,
  });

  /// The current event.
  final EventView event;

  /// Locates, now or once the edits have settled.
  final AutoLocateController autoLocate;

  /// How tall the arrivals may get.
  final double maxTableHeight;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final blocked = event.prerequisites.locate;
    final free = event.pending == null && blocked == null;
    final stale = staleBanners(event).origin;
    final status = _LocateStatus(event: event, autoLocate: autoLocate);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        _SolverCard(event),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: QnButton(
            label: l10n.eventRelocate,
            icon: Icons.refresh,
            reason:
                disabledReason(
                  l10n,
                  EventSection.locate,
                  pending: event.pending,
                  prerequisite: blocked,
                ) ??
                l10n.eventBusy,
            onPressed: free ? autoLocate.locateNow : null,
          ),
        ),
        if (stale)
          NoticeBar(
            trailing: status,
            child: Text(l10n.eventOriginStale, style: context.qnText.sm),
          )
        else if (event.origin == null)
          status,
        if (globalStationsAction(l10n, event).suggested)
          QnCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  l10n.eventGlobalStationsSuggest,
                  style: context.qnText.smMuted,
                ),
                GlobalStationsButton(event: event),
              ],
            ),
          ),
        if (event.origin != null) ...[
          OriginDetailsCard(event),
          TitledCard(
            title: l10n.eventpanelTabArrivals,
            children: [ArrivalsTable(event: event, maxHeight: maxTableHeight)],
          ),
        ],
      ],
    );
  }
}

/// What the automatic location does: the seconds until it starts, or that it
/// runs. Under a stale origin it stands in the notice, before the first
/// location in one of its own.
class _LocateStatus extends StatelessWidget {
  const _LocateStatus({required this.event, required this.autoLocate});

  final EventView event;
  final AutoLocateController autoLocate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = context.qnColors.accent;
    final first = event.origin == null;
    Widget framed(Widget child) => first ? NoticeBar(child: child) : child;
    if (runningSection(event.pending) == EventSection.locate) {
      return framed(RunningLine(l10n.eventAutoLocating, color: accent));
    }
    return ValueListenableBuilder(
      valueListenable: autoLocate.seconds,
      builder: (context, seconds, _) => seconds == null
          ? const SizedBox.shrink()
          : framed(
              Text(
                first
                    ? l10n.eventAutoLocateIn(seconds: seconds)
                    : l10n.eventAutoRelocateIn(seconds: seconds),
                style: context.qnText.sm.copyWith(color: accent),
              ),
            ),
    );
  }
}

/// The velocity model, its station terms, and the tables a 3-D one needs. The
/// engine keeps the choice, for every window.
class _SolverCard extends StatelessWidget {
  const _SolverCard(this.event);

  final EventView event;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final config = context.read<ConfigMirror>();
    final settings = context.select<ConfigMirror, LocateSettings>(
      (config) => config.locate.value,
    );
    final models = context.select<ConfigMirror, List<VelocityModelView>>(
      (config) => config.velocityModels.value,
    );
    final LocateSettings(:model, :stationTerms) = settings;
    final chosen = velocityModel(models, model);
    final idle = event.pending == null;
    void set(LocateSettings Function(LocateSettings settings) change) =>
        unawaited(config.updateLocate(change));
    return TitledCard(
      title: l10n.eventpanelSettings,
      children: [
        Wrap(
          spacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(l10n.inspectorModel, style: context.qnText.smMuted),
            QnMenuButton(
              label: chosen == null ? model : modelName(l10n, chosen),
              semanticLabel:
                  '${l10n.inspectorModel}: '
                  '${chosen == null ? model : modelName(l10n, chosen)}',
              enabled: idle,
              reason: l10n.eventBusy,
              entries: (context) => [
                for (final group in modelGroups(l10n, models)) ...[
                  QnMenuHeading(group.region),
                  for (final (:id, :name) in group.models)
                    QnMenuItem(
                      label: name,
                      checked: id == model,
                      onPressed: () => set((s) => s.copyWith(model: id)),
                    ),
                ],
              ],
            ),
            if (hasStationTerms(models, model))
              _Check(
                label: l10n.inspectorStationTerms,
                checked: stationTerms,
                reason: idle ? null : l10n.eventBusy,
                onPressed: idle
                    ? () => set((s) => s.copyWith(stationTerms: !stationTerms))
                    : null,
              ),
          ],
        ),
        if (buildsTables(models, model)) ...[
          _TablesLine(event),
          const _AutoTables(),
        ],
      ],
    );
  }
}

class _Check extends StatelessWidget {
  const _Check({
    required this.label,
    required this.checked,
    required this.reason,
    required this.onPressed,
  });

  final String label;
  final bool checked;
  final String? reason;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => QnButton(
    label: label,
    icon: checked ? Icons.check_box : Icons.check_box_outline_blank,
    variant: QnButtonVariant.ghost,
    selected: checked,
    reason: reason,
    onPressed: onPressed,
  );
}

/// The switch that builds the tables by itself, and what that costs. What it
/// switches is `AutoTablesController`, which outlives the column.
class _AutoTables extends StatelessWidget {
  const _AutoTables();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = context.watch<SettingsStore>();
    final on = settings.getBool(SettingKeys.autoTables3d) ?? false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Check(
          label: l10n.tables3dAuto,
          checked: on,
          reason: null,
          onPressed: () =>
              unawaited(settings.setBool(SettingKeys.autoTables3d, !on)),
        ),
        Text(
          l10n.tables3dAutoHint(n: autoTablesLimit),
          style: context.qnText.microMuted,
        ),
      ],
    );
  }
}

/// How many stations have their 3-D travel-time tables.
class _TablesLine extends StatelessWidget {
  const _TablesLine(this.event);

  final EventView event;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final TablesView(:requested, :ready, :pending, :building, :failed) =
        event.tables;
    final running = pending + building > 0;
    final done = !running && requested > 0 && ready == requested && failed == 0;
    final idle = event.pending == null;
    return Row(
      spacing: 6,
      children: [
        if (running)
          QnSpinner(color: colors.mutedForeground)
        else if (done)
          const StatusIcon(StatusLevel.ok),
        Expanded(
          child: Text.rich(
            TextSpan(
              text: requested > 0
                  ? l10n.inspectorTablesProgress(
                      ready: ready,
                      requested: requested,
                    )
                  : l10n.inspectorTablesNeeded,
              children: [
                if (failed > 0)
                  TextSpan(
                    text: ' · ${l10n.inspectorTablesFailed(failed: failed)}',
                    style: TextStyle(color: colors.danger),
                  ),
              ],
            ),
            style: requested > 0 && !done ? text.sm : text.smMuted,
          ),
        ),
        if (!running && !done)
          QnButton(
            label: l10n.eventTablesBuild,
            tooltip: l10n.inspectorBuildTables,
            reason: l10n.eventBusy,
            onPressed: idle
                ? () => context.read<EventActions>().command(
                    const EventCommand.buildTables3d(),
                  )
                : null,
          ),
      ],
    );
  }
}
