/// The menus of a row and of a pick.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/channel_status.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/row_axis.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_marks.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_controller.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Where the menus of the wave pane lead that the pane does not own.
@immutable
final class WaveLinks {
  /// Every way out.
  const WaveLinks({
    required this.onOpenHelicorder,
    required this.onOpenChannel,
    required this.onOpenAnalysis,
    required this.onAnalyzeWindow,
  });

  /// Shows a channel in the helicorder.
  final void Function(String nslc) onOpenHelicorder;

  /// Opens the settings of a channel: view, spectrogram window and range.
  final void Function(String nslc) onOpenChannel;

  /// Opens the ground motion of a station over the time on screen.
  final void Function(String nslc, double? t0, double? t1) onOpenAnalysis;

  /// Opens the review desk to query this time. The monitor wall's only.
  final void Function(double t0, double t1) onAnalyzeWindow;
}

/// The views in the order every control lists them.
const List<RowKind> viewKinds = [
  RowKind.wave,
  RowKind.spectra,
  RowKind.spectrogram,
  RowKind.particleMotion,
];

/// The letter of a view, the same in every language.
String viewLetter(RowKind kind) => switch (kind) {
  RowKind.wave => 'W',
  RowKind.spectra => 'S',
  RowKind.spectrogram => 'G',
  RowKind.particleMotion => 'O',
};

/// The name of a view.
String viewName(AppLocalizations l10n, RowKind kind) => switch (kind) {
  RowKind.wave => l10n.waveKindWave,
  RowKind.spectra => l10n.waveKindSpectra,
  RowKind.spectrogram => l10n.waveKindSpectrogram,
  RowKind.particleMotion => l10n.waveKindParticle,
};

/// Everything there is to say about a channel's state, one per line: a finger
/// cannot rest on the label's bar as a pointer can.
List<String> statusLines(AppLocalizations l10n, ChannelStatus status) {
  String name(ChannelHealth health) =>
      desktopText(l10n, 'wave.status_${health.wire}') ?? health.wire;
  String note(ChannelHealth health, String text) =>
      l10n.waveStatusNote(status: name(health), note: text);
  if (status.issues.isEmpty) {
    return [
      l10n.waveStatusLine(
        status: l10n.waveStatusReady,
        detail: l10n.waveStatusDescReady,
      ),
    ];
  }
  return [
    for (final issue in status.issues)
      switch (issue) {
        ChannelHealth.anomaly ||
        ChannelHealth.teleseismic when status.qcReason != null => note(
          issue,
          desktopText(l10n, 'qc.reason_${status.qcReason}') ?? status.qcReason!,
        ),
        ChannelHealth.incompleteData when status.hasGaps => note(
          issue,
          l10n.waveStatusSubGaps,
        ),
        ChannelHealth.lowSampleRate when status.lowSampleRateHz != null => note(
          issue,
          '${rateText(status.lowSampleRateHz!)} Hz',
        ),
        _ => name(issue),
      },
  ];
}

/// The menu of the row of [target].
List<QnMenuEntry> rowMenu(
  AppLocalizations l10n,
  StageController stage,
  RowMenuTarget target,
  WaveLinks links, {
  required ChannelStatus? status,
}) {
  final RowMenuTarget(:nslc, :time) = target;
  final scope = stage.scope;
  final workspace = scope.workspace;
  final rows = workspace.state.rows;
  final index = rows.indexWhere((row) => row.nslc == nslc);
  final kind = index < 0 ? RowKind.wave : rows[index].kind;
  final own = scope.config.channelOverrides.value;
  final frame = scope.frames.wave.value.frame;
  final locked = stage.picks.locked;
  return [
    QnMenuHeading(rowLabel(nslc)),
    if (status != null)
      QnMenuCustom(
        _StatusNote(status: status, lines: statusLines(l10n, status)),
      ),
    QnMenuItem(
      label: l10n.waveChannelDetailsMenu,
      icon: Icons.info_outline,
      onPressed: () => workspace.openModal(
        WorkspaceModal.channelDetails(nslc: nslc, t0: frame?.t0, t1: frame?.t1),
      ),
    ),
    QnMenuItem(
      label: l10n.waveChannelSettingsMenu,
      icon: Icons.tune,
      detail:
          own.spectroDb.containsKey(nslc) ||
              own.spectroWindowS.containsKey(nslc)
          ? l10n.waveChannelSettingsCustomized
          : null,
      onPressed: () => links.onOpenChannel(nslc),
    ),
    QnMenuItem.submenu(
      label: l10n.waveView,
      detail: viewLetter(kind),
      children: [
        for (final option in viewKinds)
          QnMenuItem(
            label: viewName(l10n, option),
            detail: viewLetter(option),
            checked: option == kind,
            onPressed: () => workspace.setKind([nslc], option),
          ),
      ],
    ),
    if (rows.length > 1)
      QnMenuItem(
        label: l10n.waveViewApplyAll,
        onPressed: () => workspace.setAllKind(kind),
      ),
    const QnMenuDivider(),
    if (stage.picks.editable)
      for (final phase in PickPhase.values)
        QnMenuItem(
          label: phase == PickPhase.p ? l10n.wavePlaceP : l10n.wavePlaceS,
          reason: locked
              ? l10n.eventsBusy
              : time == null
              ? l10n.waveNoTime
              : null,
          onPressed: locked || time == null
              ? null
              : () => stage.picks.place(nslc, phase, time),
        )
    else
      QnMenuItem(
        label: l10n.modeAnalyzeWindowManual,
        onPressed: () {
          final edges = stage.clock.value;
          if (!edges.isValid) return;
          links.onAnalyzeWindow(
            edges.left,
            edges.left + edges.span.clamp(300, 7200),
          );
        },
      ),
    const QnMenuDivider(),
    QnMenuItem(
      label: l10n.waveMoveUp,
      onPressed: index <= 0 ? null : () => workspace.moveRow(nslc, -1),
    ),
    QnMenuItem(
      label: l10n.waveMoveDown,
      onPressed: index < 0 || index >= rows.length - 1
          ? null
          : () => workspace.moveRow(nslc, 1),
    ),
    const QnMenuDivider(),
    QnMenuItem(
      label: l10n.waveOpenAnalysis,
      onPressed: () => links.onOpenAnalysis(nslc, frame?.t0, frame?.t1),
    ),
    QnMenuItem(
      label: l10n.waveShowHelicorder,
      onPressed: () => links.onOpenHelicorder(nslc),
    ),
    QnMenuItem(
      label: l10n.waveShowMap,
      onPressed: () => workspace.showOnMap(stage.coordsOf(nslc)),
    ),
    const QnMenuDivider(),
    QnMenuItem(
      label: l10n.waveRemoveRow,
      onPressed: () => workspace.removeRows([nslc]),
    ),
  ];
}

class _StatusNote extends StatelessWidget {
  const _StatusNote({required this.status, required this.lines});

  final ChannelStatus status;
  final List<String> lines;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 260),
    child: Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (index, line) in lines.indexed)
            Text.rich(
              TextSpan(
                children: [
                  if (index == 0)
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: StatusIcon(status.primary.level),
                      ),
                    ),
                  TextSpan(text: line),
                ],
              ),
              style: context.qnText.smMuted,
            ),
        ],
      ),
    ),
  );
}

/// The menu of the pick of [target], as it is now.
List<QnMenuEntry> pickMenu(
  AppLocalizations l10n,
  StageController stage,
  WaveMark mark,
) {
  final picks = stage.picks;
  final id = mark.id;
  final busy = picks.locked ? l10n.eventsBusy : null;
  VoidCallback? act(VoidCallback run) => busy == null ? run : null;
  final number = '${mark.number ?? '?'}';
  return [
    QnMenuHeading(
      [
        mark.label,
        rowLabel(mark.nslc),
        if (mark.owner == MarkOwner.unassociated) l10n.pickUnassociated,
        if (mark.owner == MarkOwner.other) l10n.pickEvent(number: number),
      ].join(' · '),
    ),
    if (busy != null) QnMenuHeading(busy),
    QnMenuItem.submenu(
      label: l10n.wavePhase,
      detail: mark.phase,
      reason: busy,
      children: [
        for (final phase in PickPhase.values)
          QnMenuItem(
            label: phase.wire,
            checked: phase.wire == mark.phase,
            onPressed: act(() {
              if (phase.wire != mark.phase) picks.phase(id, phase);
            }),
          ),
      ],
    ),
    QnMenuItem.submenu(
      label: l10n.wavePolarity,
      detail: mark.polarity == Polarity.unknown ? null : mark.polarity.glyph,
      reason: busy,
      children: [
        for (final (polarity, label) in [
          (Polarity.up, l10n.wavePolarityUp),
          (Polarity.down, l10n.wavePolarityDown),
          (Polarity.unknown, l10n.wavePolarityUnknown),
        ])
          QnMenuItem(
            label: label,
            detail: polarity == Polarity.unknown ? null : polarity.glyph,
            checked: polarity == mark.polarity,
            onPressed: act(() => picks.polarity(id, polarity)),
          ),
      ],
    ),
    QnMenuItem.submenu(
      label: l10n.waveWeight,
      detail: '${mark.weight}',
      reason: busy,
      children: [
        for (var weight = 0; weight <= 4; weight++)
          QnMenuItem(
            label: '$weight',
            checked: weight == mark.weight,
            onPressed: act(() => picks.weight(id, weight)),
          ),
      ],
    ),
    const QnMenuDivider(),
    QnMenuItem(
      label: l10n.pickAssociate,
      reason: busy,
      onPressed: mark.owner == MarkOwner.current
          ? null
          : act(() => picks.associate(id)),
    ),
    QnMenuItem(
      label: l10n.pickUnassociate,
      reason: busy,
      onPressed: mark.owner == MarkOwner.unassociated
          ? null
          : act(() => picks.unassociate(id)),
    ),
    if (mark.owner == MarkOwner.other && mark.eventId != null)
      QnMenuItem(
        label: l10n.pickSwitchEvent(number: number),
        reason: busy,
        onPressed: act(
          () => stage.scope.events.command(
            EventCommand.selectEvent(mark.eventId!),
          ),
        ),
      ),
    const QnMenuDivider(),
    QnMenuItem(
      label: l10n.waveDeletePick,
      destructive: true,
      reason: busy,
      onPressed: act(() => picks.remove(id)),
    ),
  ];
}
