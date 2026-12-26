/// The line of tools over the waves.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/loaded_range.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_rows.dart';
import 'package:quakeneko_pocket/features/wave/presentation/save_display.dart';
import 'package:quakeneko_pocket/features/wave/presentation/toolbar/channel_preset_menu.dart';
import 'package:quakeneko_pocket/features/wave/presentation/toolbar/row_height_control.dart';
import 'package:quakeneko_pocket/features/wave/presentation/toolbar/time_controls.dart';
import 'package:quakeneko_pocket/features/wave/presentation/toolbar/toolbar_legend.dart';
import 'package:quakeneko_pocket/features/wave/presentation/toolbar/view_control.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/event/auto_pick_button.dart';
import 'package:quakeneko_pocket/shared/shell/fitting_row.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';
import 'package:quakeneko_pocket/shared/wave/filter_control.dart';
import 'package:quakeneko_pocket/shared/wave/spectro_db_control.dart';

/// Window, view, filter, picks, order, height and channels of the wave rows.
/// What does not fit is in `⋯`, the least needed first.
class WaveToolbar extends StatefulWidget {
  /// The toolbar of the window around it. [rowPx] is the height a row is drawn
  /// with now, null while none is.
  const WaveToolbar({required this.rowPx, super.key});

  /// Where an automatic row height starts from when it is made taller.
  final double? Function() rowPx;

  @override
  State<WaveToolbar> createState() => _WaveToolbarState();
}

class _WaveToolbarState extends State<WaveToolbar> {
  late final WindowScope _scope = context.read<WindowScope>();
  // The span and not the window: a pan moves the window with every frame of
  // the finger, and nothing here says where it is.
  late final Listenable _changes = Listenable.merge([
    _scope.workspace.slice((state) => state.window.span),
    _scope.workspace.slice((state) => state.window is LiveWindow),
    _scope.workspace.slice((state) => state.history.isNotEmpty),
    _scope.workspace.slice((state) => state.rows),
    _scope.workspace.slice((state) => state.selection),
    _scope.workspace.slice((state) => state.filter),
    _scope.workspace.slice((state) => state.armed),
    _scope.config.display,
    _scope.config.channelOverrides,
    _scope.session.event,
    _scope.session.stations,
    _scope.session.mseed,
    _scope.session.history,
  ]);

  bool get _desk => _scope.mode == WindowMode.desk;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _changes,
    builder: (context, _) => _build(context, AppLocalizations.of(context)),
  );

  Widget _build(BuildContext context, AppLocalizations l10n) {
    final state = _scope.workspace.state;
    final event = _scope.session.event.value;
    final locating =
        _desk &&
        switch (runningSection(event?.pending)) {
          EventSection.locate || EventSection.magnitude => true,
          _ => false,
        };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.qnColors.panel,
        border: Border(bottom: BorderSide(color: context.qnColors.border)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: FittingRow<WaveToolbarGroup>(
          semanticLabel: l10n.waveToolbar,
          priority: WaveToolbarGroup.values,
          leading: TimeControls(
            workspace: _scope.workspace,
            span: state.window.span,
            live: state.window is LiveWindow,
            canBack: state.history.isNotEmpty,
          ),
          primary: offersAutoPick(context)
              ? const FittingPrimary(
                  after: WaveToolbarGroup.picks,
                  whole: AutoPickButton(),
                  icon: AutoPickButton(iconOnly: true),
                )
              : null,
          statusAfter: WaveToolbarGroup.picks,
          status: locating ? const _AutoLocating() : null,
          groups: [
            ?_live(l10n, state.window is LiveWindow),
            _view(l10n, state),
            _filter(state),
            if (state.rows.any((row) => row.kind == RowKind.spectrogram))
              FittingGroup(
                id: WaveToolbarGroup.spectro,
                separator: false,
                child: const SpectroDbControl(),
                entries: (context) => [spectroDbSubmenu(context)],
              ),
            if (_desk) _picks(context, l10n, state.armed),
            _pickDisplay(l10n),
            _sort(l10n),
            _rowHeight(l10n),
            FittingGroup(
              id: WaveToolbarGroup.channels,
              child: const ChannelPresetMenu(variant: QnButtonVariant.ghost),
              entries: (context) => [channelPresetSubmenu(l10n, _scope)],
            ),
            FittingGroup(
              id: WaveToolbarGroup.legend,
              separator: false,
              alignEnd: true,
              child: const ToolbarLegend(),
              entries: (context) => const [
                QnMenuCustom(
                  Padding(padding: EdgeInsets.all(8), child: ToolbarLegend()),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Following now, or the way back to it; in the desk, the way back to all of
  /// what is loaded. Null in a desk without data.
  FittingGroup<WaveToolbarGroup>? _live(AppLocalizations l10n, bool live) {
    if (!_desk) {
      return live
          ? FittingGroup(
              id: WaveToolbarGroup.live,
              child: _LiveMark(label: l10n.wavesLive, tip: l10n.waveLiveTip),
              entries: (context) => [
                QnMenuItem(
                  label: l10n.wavesLive,
                  icon: Icons.fiber_manual_record,
                  reason: l10n.waveLiveTip,
                ),
              ],
            )
          : _liveAction(
              label: l10n.wavesBackToLive,
              tip: l10n.waveBackToLiveTip,
              onPressed: _scope.events.returnToLive,
            );
    }
    final history = _scope.session.history.value;
    final range = loadedRange(history, _scope.session.mseed.value);
    if (range == null) return null;
    return _liveAction(
      label: l10n.fileFitRange,
      tip: history?.state == HistoryState.ready
          ? l10n.historyFitRangeTip
          : l10n.fileFitRangeTip,
      onPressed: () => _scope.workspace.setWindow(
        FixedWindow(range.t0, range.t1),
        push: true,
      ),
    );
  }

  FittingGroup<WaveToolbarGroup> _liveAction({
    required String label,
    required String tip,
    required VoidCallback onPressed,
  }) => FittingGroup(
    id: WaveToolbarGroup.live,
    child: QnButton(label: label, tooltip: tip, onPressed: onPressed),
    entries: (context) => [QnMenuItem(label: label, onPressed: onPressed)],
  );

  FittingGroup<WaveToolbarGroup> _view(
    AppLocalizations l10n,
    WorkspaceState state,
  ) {
    final choice = ViewChoice.of(state);
    return FittingGroup(
      id: WaveToolbarGroup.view,
      child: ViewControl(workspace: _scope.workspace, choice: choice),
      entries: (context) => viewEntries(l10n, _scope.workspace, choice),
    );
  }

  FittingGroup<WaveToolbarGroup> _filter(WorkspaceState state) {
    // The backward pass needs the samples after the window's end.
    final allowZeroPhase = _desk || state.window is FixedWindow;
    return FittingGroup(
      id: WaveToolbarGroup.filter,
      child: FilterControl(
        filter: state.filter,
        allowZeroPhase: allowZeroPhase,
        onFilter: _scope.workspace.setFilter,
      ),
      entries: (context) => [
        filterSubmenu(
          context,
          filter: state.filter,
          allowZeroPhase: allowZeroPhase,
          onFilter: _scope.workspace.setFilter,
        ),
      ],
    );
  }

  FittingGroup<WaveToolbarGroup> _picks(
    BuildContext context,
    AppLocalizations l10n,
    PickPhase? armed,
  ) {
    final colors = context.qnColors;
    final reason = _scope.session.event.value?.pending == null
        ? null
        : l10n.eventsBusy;
    void arm(PickPhase phase) =>
        _scope.workspace.setArmed(armed == phase ? null : phase);
    return FittingGroup(
      id: WaveToolbarGroup.picks,
      child: QnSegmented<PickPhase>(
        semanticLabel: l10n.waveToolbarPickTools,
        value: armed,
        reason: reason,
        onSelected: reason == null ? arm : null,
        segments: [
          for (final phase in PickPhase.values)
            QnSegment(
              value: phase,
              label: phase.name.toUpperCase(),
              tooltip: l10n.wavesArmTip,
              badge: QnDot(
                semanticLabel: '',
                color: switch (phase) {
                  PickPhase.p => colors.phaseP,
                  PickPhase.s => colors.phaseS,
                },
              ),
            ),
        ],
      ),
      entries: (context) => [
        QnMenuHeading(l10n.waveToolbarPickTools),
        for (final phase in PickPhase.values)
          QnMenuItem(
            label: phase.name.toUpperCase(),
            checked: armed == phase,
            reason: reason,
            onPressed: reason == null ? () => arm(phase) : null,
          ),
      ],
    );
  }

  FittingGroup<WaveToolbarGroup> _pickDisplay(AppLocalizations l10n) {
    final shown = _scope.config.display.value.pickDisplay;
    String name(PickDisplay value) => switch (value) {
      PickDisplay.current => l10n.wavePicksCurrent,
      PickDisplay.all => l10n.wavePicksAll,
    };
    List<QnMenuEntry> items() => [
      QnMenuHeading(l10n.wavePicksShow),
      for (final value in PickDisplay.values)
        QnMenuItem(
          label: name(value),
          checked: value == shown,
          onPressed: () => unawaited(
            saveDisplay(
              _scope.config,
              (display) => display.copyWith(pickDisplay: value),
              what: 'which picks show',
            ),
          ),
        ),
    ];
    return FittingGroup(
      id: WaveToolbarGroup.pickDisplay,
      child: QnMenuButton(
        label: l10n.wavePicks,
        tooltip: l10n.wavePicksTip,
        variant: QnButtonVariant.ghost,
        entries: (context) => items(),
      ),
      entries: (context) => [
        QnMenuItem.submenu(
          label: l10n.wavePicks,
          detail: name(shown),
          children: items(),
        ),
      ],
    );
  }

  FittingGroup<WaveToolbarGroup> _sort(AppLocalizations l10n) {
    final event = _scope.session.event.value;
    final epicentre = event == null ? null : epicentreOf(event);
    final items = [
      for (final (order, label) in [
        (SortOrder.station, l10n.waveSortStation),
        (SortOrder.distance, l10n.waveSortDistance),
        (SortOrder.pTime, l10n.waveSortP),
      ])
        if (order == SortOrder.distance && epicentre == null)
          QnMenuItem(label: label, reason: l10n.waveSortNeedOrigin)
        else
          QnMenuItem(label: label, onPressed: () => _sortBy(order)),
    ];
    return FittingGroup(
      id: WaveToolbarGroup.sort,
      child: QnMenuButton(
        label: l10n.waveSort,
        variant: QnButtonVariant.ghost,
        entries: (context) => items,
      ),
      entries: (context) => [
        QnMenuItem.submenu(label: l10n.waveSort, children: items),
      ],
    );
  }

  void _sortBy(SortOrder order) {
    final event = _scope.session.event.value;
    _scope.workspace.update((state) {
      final rows = sortRows(
        state.rows,
        order,
        stations: _scope.session.stations.value,
        epicentre: event == null ? null : epicentreOf(event),
        picks: [
          for (final pick in event?.picks ?? const <PickItem>[])
            (nslc: pick.nslc, phase: pick.phase, time: pick.time),
        ],
      );
      if (listEquals(rows, state.rows)) return state;
      final chosen = state.selection.toSet();
      return state.copyWith(
        rows: rows,
        // The selection goes in the order of the rows.
        selection: [
          for (final row in rows)
            if (chosen.contains(row.nslc)) row.nslc,
        ],
      );
    });
  }

  FittingGroup<WaveToolbarGroup> _rowHeight(AppLocalizations l10n) {
    final heights = RowHeights(_scope.config, drawn: widget.rowPx);
    return FittingGroup(
      id: WaveToolbarGroup.rowHeight,
      child: RowHeightControl(heights: heights),
      entries: (context) => [rowHeightSubmenu(l10n, heights)],
    );
  }
}

/// `● Live`: the window follows now.
class _LiveMark extends StatelessWidget {
  const _LiveMark({required this.label, required this.tip});

  final String label;
  final String tip;

  @override
  Widget build(BuildContext context) => Semantics(
    tooltip: tip,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          QnDot(semanticLabel: '', color: context.qnColors.live),
          Text(label, style: context.qnText.ui),
        ],
      ),
    ),
  );
}

/// The desk is locating the event by itself.
class _AutoLocating extends StatelessWidget {
  const _AutoLocating();

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: 4,
    children: [
      QnSpinner(size: context.qnDensity.fontSm),
      Text(
        AppLocalizations.of(context).eventAutoLocating,
        style: context.qnText.smMuted,
      ),
    ],
  );
}
