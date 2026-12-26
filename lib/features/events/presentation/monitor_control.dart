/// The top bar's control of the auto monitor.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/events/presentation/auto_events_list.dart';
import 'package:quakeneko_pocket/features/events/presentation/bar_control.dart';
import 'package:quakeneko_pocket/features/events/presentation/event_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/shell/fitting_row.dart';
import 'package:quakeneko_pocket/shared/shell/top_bar.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The monitor's group of the top bar.
FittingGroup<TopBarGroup> monitorGroup() => FittingGroup(
  id: TopBarGroup.monitor,
  child: const MonitorControl(),
  entries: (context) {
    final l10n = AppLocalizations.of(context);
    final state = context.read<EngineSession>().monitor.value?.state;
    return [
      QnMenuItem.submenu(
        label: l10n.monitorLabel,
        icon: Icons.sensors,
        detail: monitorStateText(l10n, state) ?? '—',
        children: const [
          QnMenuCustom(
            Padding(padding: EdgeInsets.all(8), child: MonitorDetails()),
          ),
        ],
      ),
    ];
  },
);

/// `自動監測 · 運作中` behind a light. It opens the details, with the button
/// that starts and stops the monitor.
///
/// It shows a dash until the engine has reported the monitor.
class MonitorControl extends StatelessWidget {
  /// The control.
  const MonitorControl({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    // Not the whole report: a replay's clock in it moves several times a
    // second.
    final (state, replaying) = context
        .select<EngineSession, (MonitorState?, bool)>((session) {
          final monitor = session.monitor.value;
          return (monitor?.state, monitor?.replay != null);
        });
    final word = monitorStateText(l10n, state) ?? '—';
    return QnPopover(
      width: 272,
      semanticLabel: l10n.monitorLabel,
      anchor: (context, controller) => BarControl(
        controller: controller,
        light: StatusLight(monitorColor(colors, state)),
        tooltip: l10n.monitorControlTip,
        semanticLabel: [
          '${l10n.monitorLabel} · $word',
          if (replaying) l10n.monitorReplay,
        ].join(', '),
        children: [
          BarText(l10n.monitorLabel, color: colors.foreground),
          BarText(
            '· $word',
            color: state == MonitorState.error ? colors.danger : null,
          ),
          if (replaying) BarText(l10n.monitorReplay, color: colors.accent),
        ],
      ),
      content: (context, _) => const MonitorDetails(),
    );
  }
}

/// The monitor's state, its button, and the engine's own measurements.
class MonitorDetails extends StatelessWidget {
  /// The details.
  const MonitorDetails({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([
      context.read<EngineSession>().monitor,
      context.read<ConfigMirror>().general,
    ]),
    builder: (context, _) => _build(
      context,
      context.read<EngineSession>().monitor.value,
      zoneOffsetOf(context),
    ),
  );

  Widget _build(BuildContext context, MonitorView? monitor, int offset) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final state = monitor?.state;
    final active = monitorActive(state);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Row(
          spacing: 8,
          children: [
            StatusLight(monitorColor(colors, state)),
            Expanded(
              child: Text(
                '${l10n.monitorLabel} · ${monitorStateText(l10n, state) ?? '—'}',
                style: text.ui.copyWith(
                  color: state == MonitorState.error ? colors.danger : null,
                ),
              ),
            ),
            QnButton(
              label: active ? l10n.monitorStop : l10n.monitorStart,
              variant: active
                  ? QnButtonVariant.outline
                  : QnButtonVariant.primary,
              onPressed: () => sendMonitorCommand(
                context.read<WindowScope>().window,
                active
                    ? const MonitorCommand.stop()
                    : const MonitorCommand.start(),
              ),
            ),
          ],
        ),
        if (monitor == null) Text(l10n.monitorNotReported, style: text.smMuted),
        if (monitor?.error case final error?)
          Semantics(
            liveRegion: true,
            child: Text(error, style: text.sm.copyWith(color: colors.danger)),
          ),
        if (monitor?.replay case final replay?)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: QnRadius.all,
              border: Border.all(color: colors.accent.withValues(alpha: 0.4)),
            ),
            child: Column(
              children: [
                _Figure(
                  l10n.monitorReplay,
                  clockText(replay.now, offset),
                  color: colors.accent,
                ),
                _Figure(
                  l10n.monitorReplayWindow,
                  windowText(replay.t0, replay.t1, offset),
                ),
              ],
            ),
          ),
        Container(height: 1, color: colors.border),
        Column(
          children: [
            _Figure(
              l10n.monitorStations,
              monitor == null
                  ? '—'
                  : stationsText(monitor.stationsLive, monitor.stationsTotal),
            ),
            _Figure(
              l10n.monitorLastCycle,
              clockText(monitor?.lastCycleAt, offset),
            ),
            _Figure(l10n.monitorCycleMs, msText(monitor?.cycleMs)),
            _Figure(l10n.monitorLag, secondsText(monitor?.lagS)),
            _Figure(l10n.monitorPicks10m, countText(monitor?.picks10m)),
            _Figure(l10n.monitorEventsToday, countText(monitor?.eventsToday)),
          ],
        ),
      ],
    );
  }
}

/// A name and what was measured.
class _Figure extends StatelessWidget {
  const _Figure(this.label, this.value, {this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: Text(
              label,
              style: context.qnText.smMuted.copyWith(color: color),
            ),
          ),
          Text(value, style: context.qnText.monoSm),
        ],
      ),
    ),
  );
}
