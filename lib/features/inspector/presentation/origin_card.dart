import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/origin_text.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/event/magnitude_warning.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The location at a glance: magnitude, quality, time, place, and three
/// figures. Nothing without an origin.
class OriginCard extends StatelessWidget {
  /// The card of [event].
  const OriginCard({required this.event, super.key});

  /// The current event.
  final EventView event;

  @override
  Widget build(BuildContext context) {
    final origin = event.origin;
    if (origin == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final offset = context.select<ConfigMirror, int>(
      (config) => config.general.value.timezone.offsetSeconds,
    );
    final stale = event.originStale;
    return QnCard(
      padding: const EdgeInsets.fromLTRB(10, 6, 10, 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          _Headline(event: event, origin: origin, offsetSeconds: offset),
          StaleDim(
            stale: stale,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 2,
              children: [
                SelectableText(
                  originTime(origin.time, offset),
                  style: text.monoSm,
                ),
                SelectableText(originPlace(origin), style: text.monoSmMuted),
              ],
            ),
          ),
          StaleDim(stale: stale, child: _Figures(origin)),
          if (originWarning(l10n, origin) case final warning?)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: colors.danger.withValues(alpha: 0.1),
                borderRadius: QnRadius.all,
                border: Border.all(color: colors.danger.withValues(alpha: 0.4)),
              ),
              child: Text(
                warning,
                style: text.sm.copyWith(color: colors.danger),
              ),
            ),
          if (event.reference case final reference?)
            Text(
              referenceText(l10n, reference, offsetSeconds: offset),
              style: text.microMuted,
            ),
        ],
      ),
    );
  }
}

class _Headline extends StatelessWidget {
  const _Headline({
    required this.event,
    required this.origin,
    required this.offsetSeconds,
  });

  final EventView event;
  final OriginView origin;
  final int offsetSeconds;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final workspace = context.read<WorkspaceController>();
    final magnitude = preferredMagnitude(event.magnitudes);
    // Beside the buttons while there is room, else over them.
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (magnitude == null)
              Flexible(
                child: Text(
                  l10n.eventpanelNoMagnitudeYet,
                  style: text.uiStrong.copyWith(
                    color: context.qnColors.mutedForeground,
                  ),
                ),
              )
            else
              Flexible(
                child: Tooltip(
                  message: magnitude.lowerBound ? l10n.eventMagLowerBound : '',
                  child: Text.rich(
                    TextSpan(
                      text: '${magnitude.magType} ',
                      style: text.monoSmMuted,
                      children: [
                        TextSpan(
                          text:
                              '${magnitude.lowerBound ? lowerBoundMark : ''}'
                              '${fixed(magnitude.value, 1)}',
                          style: text.monoFigure,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            MagnitudeWarning(magnitudeWarnings(magnitude)),
            const SizedBox(width: 6),
            _Quality(origin),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if ((origin.lat, origin.lon) case (final lat?, final lon?))
              QnButton.icon(
                icon: Icons.place_outlined,
                tooltip: l10n.inspectorShowOnMap,
                onPressed: () => workspace.showOnMap((lat: lat, lon: lon)),
              ),
            _CopyButton(
              () => copiedSummary(
                l10n,
                event,
                origin,
                offsetSeconds: offsetSeconds,
              ),
            ),
            Flexible(
              child: QnButton(
                label: l10n.shareButtonShort,
                icon: Icons.image_outlined,
                variant: QnButtonVariant.secondary,
                tooltip: l10n.shareButton,
                onPressed: () =>
                    workspace.openModal(const WorkspaceModal.shareReport()),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _Quality extends StatelessWidget {
  const _Quality(this.origin);

  final OriginView origin;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final tint = switch (origin.quality) {
      'A' || 'B' => colors.live,
      'C' => colors.accent,
      _ => null,
    };
    final quality = originQuality(origin);
    if (quality.isEmpty) return const SizedBox.shrink();
    return Tooltip(
      message: AppLocalizations.of(context).inspectorQuality,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
        decoration: BoxDecoration(
          color: tint?.withValues(alpha: 0.1) ?? colors.panel,
          borderRadius: QnRadius.all,
          border: Border.all(
            color: tint?.withValues(alpha: 0.4) ?? colors.border,
          ),
        ),
        child: Text(
          quality,
          style: context.qnText.monoMicro.copyWith(
            color: tint ?? colors.mutedForeground,
          ),
        ),
      ),
    );
  }
}

/// Copies [text], and says so for a moment.
class _CopyButton extends StatefulWidget {
  const _CopyButton(this.text);

  final String Function() text;

  @override
  State<_CopyButton> createState() => _CopyButtonState();
}

class _CopyButtonState extends State<_CopyButton> {
  Timer? _shown;

  @override
  void dispose() {
    _shown?.cancel();
    super.dispose();
  }

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.text()));
    if (!mounted) return;
    setState(() {
      _shown?.cancel();
      _shown = Timer(
        const Duration(milliseconds: 1500),
        () => setState(() => _shown = null),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final copied = _shown != null;
    return QnButton.icon(
      icon: copied ? Icons.check : Icons.copy,
      tooltip: copied ? l10n.inspectorCopied : l10n.inspectorCopySummary,
      onPressed: () => unawaited(_copy()),
    );
  }
}

class _Figures extends StatelessWidget {
  const _Figures(this.origin);

  final OriginView origin;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final gap = quantity(origin.gapDeg, 0, '°');
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        _Figure(
          label: l10n.inspectorDepth,
          hint: depthHint(
            l10n,
            depthFixed: origin.depthFixed,
            source: origin.depthSource,
            summary: origin.depthPhases,
          ),
          value: depthKm(
            origin.depthKm,
            depthFixed: origin.depthFixed,
            digits: 1,
          ),
          note: depthNote(l10n, origin),
        ),
        _Figure(
          label: 'RMS',
          hint: l10n.inspectorRms,
          value: quantity(origin.rms, 3, ' s'),
          note: gap == dash ? null : 'GAP $gap',
        ),
        _Figure(
          label: l10n.inspectorPhases,
          value: '${origin.nP}P / ${origin.nS}S',
          note: '${origin.nStations} ${l10n.eventColStation}',
        ),
      ],
    );
  }
}

class _Figure extends StatelessWidget {
  const _Figure({
    required this.label,
    required this.value,
    required this.note,
    this.hint,
  });

  final String label;
  final String value;
  final String? note;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    // A figure in a third of a phone's panel: smaller rather than cut.
    Widget line(String value, TextStyle style) => FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(value, maxLines: 1, style: style),
    );
    return Expanded(
      child: Tooltip(
        message: hint ?? '',
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: context.qnColors.raised,
            borderRadius: QnRadius.all,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              line(label, text.microMuted),
              line(value, text.mono.copyWith(fontWeight: FontWeight.w500)),
              if (note case final note?) line(note, text.monoMicroMuted),
            ],
          ),
        ),
      ),
    );
  }
}
