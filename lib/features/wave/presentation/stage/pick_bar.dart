/// The actions of the selected pick, in the reach of a thumb.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_marks.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/pick_commands.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// How far one press moves a pick: `[ ]` and `{ }` of the desktop.
const List<double> nudgeStepsS = [0.05, 0.2];

/// What the desktop's keys do to the pick under the pointer: its first motion,
/// weight, time and event, and deleting it.
///
/// Where picks cannot be edited it still says which one is selected, and how
/// it was made.
class PickBar extends StatelessWidget {
  /// The bar of [mark].
  const PickBar({
    required this.mark,
    required this.commands,
    required this.offsetSeconds,
    required this.onDeselect,
    super.key,
  });

  /// The selected pick.
  final WaveMark mark;

  /// Its edits.
  final PickCommands commands;

  /// The display zone, seconds east of UTC.
  final int offsetSeconds;

  /// Selects no pick.
  final VoidCallback onDeselect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final time = clockMs(mark.time, offsetSeconds);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      liveRegion: true,
      label: l10n.pickbarSelected(
        phase: mark.phase,
        station: rowLabel(mark.nslc),
        time: time,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.raised,
          border: Border.all(color: colors.input),
          borderRadius: QnRadius.all,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Row(
                  children: [
                    ExcludeSemantics(child: _name(context, l10n, time)),
                    if (commands.editable) ..._edits(context, l10n),
                  ],
                ),
              ),
            ),
            QnButton.icon(
              icon: Icons.close,
              tooltip: l10n.pickbarDeselect,
              onPressed: onDeselect,
            ),
          ],
        ),
      ),
    );
  }

  Widget _name(BuildContext context, AppLocalizations l10n, String time) {
    final colors = context.qnColors;
    final text = context.qnText;
    final owner = switch (mark.owner) {
      MarkOwner.current => null,
      MarkOwner.unassociated => l10n.pickUnassociated,
      MarkOwner.other => l10n.pickEvent(number: '${mark.number ?? '?'}'),
    };
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: mark.label,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: mark.owner == MarkOwner.unassociated
                        ? colors.mutedForeground
                        : mark.phase == 'S'
                        ? colors.phaseS
                        : colors.phaseP,
                  ),
                ),
                TextSpan(text: ' ${rowLabel(mark.nslc)}'),
              ],
            ),
            style: text.monoSm.copyWith(height: 1.2),
          ),
          Text(
            owner == null && commands.editable
                ? time
                : l10n.pickTip(
                    owner: owner ?? time,
                    method: formatPickMethod(l10n, mark.method),
                    probability: probabilityText(mark.probability),
                  ),
            style: text.monoMicroMuted.copyWith(height: 1.2),
          ),
        ],
      ),
    );
  }

  List<Widget> _edits(BuildContext context, AppLocalizations l10n) {
    final id = mark.id;
    final reason = commands.locked ? l10n.eventsBusy : null;
    VoidCallback? act(VoidCallback run) => reason == null ? run : null;
    String step(double seconds) => '$seconds';
    return [
      const QnSeparator(),
      QnButton(
        label: mark.phase == 'P' ? 'S' : 'P',
        tooltip: '${l10n.wavePhase}: ${mark.phase == 'P' ? 'S' : 'P'}',
        semanticLabel: '${l10n.wavePhase}: ${mark.phase == 'P' ? 'S' : 'P'}',
        variant: QnButtonVariant.ghost,
        reason: reason,
        onPressed: act(
          () =>
              commands.phase(id, mark.phase == 'P' ? PickPhase.s : PickPhase.p),
        ),
      ),
      const QnSeparator(),
      QnSegmented<Polarity>(
        semanticLabel: l10n.wavePolarity,
        value: mark.polarity,
        reason: reason,
        segments: [
          for (final (value, glyph, label) in [
            (Polarity.up, '▲', l10n.wavePolarityUp),
            (Polarity.down, '▼', l10n.wavePolarityDown),
            (Polarity.unknown, '?', l10n.wavePolarityUnknown),
          ])
            QnSegment(
              value: value,
              label: glyph,
              semanticLabel: label,
              tooltip: label,
            ),
        ],
        onSelected: _choose((value) => commands.polarity(id, value), reason),
      ),
      const SizedBox(width: 4),
      QnSegmented<int>(
        semanticLabel: l10n.waveWeight,
        value: mark.weight,
        reason: reason,
        segments: [
          for (var weight = 0; weight <= 4; weight++)
            QnSegment(
              value: weight,
              label: '$weight',
              semanticLabel: l10n.pickbarWeightValue(n: '$weight'),
              tooltip: l10n.pickbarWeightValue(n: '$weight'),
            ),
        ],
        onSelected: _choose((value) => commands.weight(id, value), reason),
      ),
      const QnSeparator(),
      for (final delta in [
        for (final seconds in nudgeStepsS.reversed) -seconds,
        ...nudgeStepsS,
      ])
        QnButton(
          label: signed(delta, 2),
          tooltip: delta < 0
              ? l10n.pickbarEarlier(step: step(-delta))
              : l10n.pickbarLater(step: step(delta)),
          semanticLabel: delta < 0
              ? l10n.pickbarEarlier(step: step(-delta))
              : l10n.pickbarLater(step: step(delta)),
          variant: QnButtonVariant.ghost,
          reason: reason,
          onPressed: act(() => commands.move(id, mark.time + delta)),
        ),
      const QnSeparator(),
      if (mark.owner != MarkOwner.current)
        QnButton.icon(
          icon: Icons.link,
          tooltip: l10n.pickAssociate,
          reason: reason,
          onPressed: act(() => commands.associate(id)),
        ),
      if (mark.owner != MarkOwner.unassociated)
        QnButton.icon(
          icon: Icons.link_off,
          tooltip: l10n.pickUnassociate,
          reason: reason,
          onPressed: act(() => commands.unassociate(id)),
        ),
      QnButton.icon(
        icon: Icons.delete_outline,
        tooltip: l10n.waveDeletePick,
        reason: reason,
        onPressed: act(() => commands.remove(id)),
      ),
    ];
  }

  /// [run], or null while something keeps it from running.
  static ValueChanged<T>? _choose<T>(ValueChanged<T> run, String? reason) =>
      reason == null ? run : null;
}
