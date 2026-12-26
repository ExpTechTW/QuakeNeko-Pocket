import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/moment_tensor.dart';
import 'package:quakeneko_pocket/features/inspector/domain/beachball.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/beachball_view.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Why there is no moment tensor.
String cmtMissingReason(AppLocalizations l10n, EventView event) {
  if (event.origin == null) return l10n.eventCmtReasonNoOrigin;
  for (final entry in event.magnitudeDiagnostics) {
    if (entry.magType == 'Mw*') {
      return magnitudeDiagnosticText(l10n, entry, offsetSeconds: 0);
    }
  }
  return l10n.eventCmtReasonNotRun;
}

/// The focal mechanism: the regional moment tensor, and the W-phase solution
/// under it or in its place. Without either it says why.
class FocalMechanismCard extends StatelessWidget {
  /// The mechanism of [event].
  const FocalMechanismCard(this.event, {super.key});

  /// The current event.
  final EventView event;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final EventView(:cmt, :wphase) = event;
    final stale = staleBanners(event).magnitudes;
    return TitledCard(
      title: l10n.eventFocalMechanismTitle,
      trailing: cmt == null
          ? null
          : _Badge('${l10n.eventCmtQuality} ${cmt.quality}'),
      children: [
        if (cmt != null) StaleDim(stale: stale, child: _Solution.cmt(cmt)),
        if (wphase != null)
          StaleDim(stale: stale, child: _Solution.wphase(wphase)),
        if (cmt == null && wphase == null)
          MissingResult(
            title: l10n.eventFocalMechanismUnavailable,
            reason: cmtMissingReason(l10n, event),
            icon: CustomPaint(
              painter: _NoBall(context.qnColors.dim),
              size: const Size.square(38),
            ),
          ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 4),
    decoration: BoxDecoration(
      border: Border.all(color: context.qnColors.border),
      borderRadius: QnRadius.all,
    ),
    child: Text(text, style: context.qnText.microMuted),
  );
}

/// In place of a result there is none of: what is missing, and why.
class MissingResult extends StatelessWidget {
  /// Says [title] and [reason].
  const MissingResult({
    required this.title,
    required this.reason,
    this.icon,
    super.key,
  });

  /// What there is none of.
  final String title;

  /// Why.
  final String reason;

  /// Before them.
  final Widget? icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    decoration: BoxDecoration(
      color: context.qnColors.raised.withValues(alpha: 0.25),
      borderRadius: QnRadius.all,
      border: Border.all(color: context.qnColors.border.withValues(alpha: 0.7)),
    ),
    child: Row(
      spacing: 10,
      children: [
        ?icon,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text(
                title,
                style: context.qnText.smMuted.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(reason, style: context.qnText.microMuted),
            ],
          ),
        ),
      ],
    ),
  );
}

/// The outline of a ball that is not there.
class _NoBall extends CustomPainter {
  const _NoBall(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25
      ..color = color;
    final centre = size.center(Offset.zero);
    final ball = Rect.fromCircle(center: centre, radius: 16);
    const dashes = 18;
    const turn = 2 * math.pi / dashes;
    for (var i = 0; i < dashes; i++) {
      canvas.drawArc(ball, i * turn, turn * 0.55, false, paint);
    }
    paint.strokeWidth = 1;
    canvas.drawPath(
      Path()
        ..moveTo(7, 10)
        ..quadraticBezierTo(19, 19, 31, 28)
        ..moveTo(7, 28)
        ..quadraticBezierTo(19, 19, 31, 10),
      paint,
    );
  }

  @override
  bool shouldRepaint(_NoBall old) => color != old.color;
}

/// A solution: its ball, and what it says in figures.
class _Solution extends StatelessWidget {
  const _Solution.cmt(this.solution) : wphase = false;
  const _Solution.wphase(this.solution) : wphase = true;

  final CmtView solution;
  final bool wphase;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final depth = fixed(solution.depthKm, 0);
    final shift = '${signed(solution.shiftS, 1)} s';
    final doubleCouple = 'DC ${(solution.dc * 100).round()}%';
    final stations = '${solution.nSta} ${l10n.eventColStations}';
    final small = text.monoMicroMuted;
    final plain = text.monoMicro;
    final axes = wphase ? null : principalAxes(solution.mt);
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: context.qnColors.raised.withValues(alpha: 0.5),
        borderRadius: QnRadius.all,
        border: Border.all(color: context.qnColors.border),
      ),
      child: Row(
        spacing: 10,
        children: [
          Beachball(solution),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 8,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      '${wphase ? 'Mww' : 'Mw*'} ${fixed(solution.mw, 2)}',
                      style: text.monoSm.copyWith(fontWeight: FontWeight.w600),
                    ),
                    if (wphase)
                      _Badge(l10n.eventWphaseLabel)
                    else
                      Text('$depth km · $shift', style: small),
                  ],
                ),
                if (wphase)
                  Text(
                    '${l10n.eventWphaseCentroidDepth(depth: depth)} · $shift',
                    style: small,
                  ),
                Text(
                  wphase
                      ? '${l10n.eventWphaseMisfit} '
                            '${fixed(solution.misfit, 2)} · $doubleCouple'
                      : 'VR ${_percent(solution.vr)} · $doubleCouple',
                  style: small,
                ),
                const SizedBox(height: 4),
                for (final (name, plane) in [
                  ('NP1', solution.plane1),
                  ('NP2', solution.plane2),
                ])
                  Text(
                    '$name ${plane.strike.round()}° / ${plane.dip.round()}° / '
                    '${plane.rake.round()}°',
                    style: plain,
                  ),
                if (axes != null)
                  Tooltip(
                    message: l10n.eventCmtAxesTip,
                    child: Text(
                      'P ${_axis(axes.p)} · T ${_axis(axes.t)}',
                      style: plain,
                    ),
                  ),
                const SizedBox(height: 2),
                Text(
                  wphase
                      ? '$stations · ${_mHz(solution.bandLo)}'
                            '–${_mHz(solution.bandHi)} mHz'
                      : '$stations · ${solution.nComp} '
                            '${l10n.eventCmtComponents} · '
                            '${bandText(solution.bandLo)}'
                            '–${bandText(solution.bandHi)} Hz',
                  style: small,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _axis(PrincipalAxis axis) =>
    '${axis.trend.round()}° / ${axis.plunge.round()}°';

String _percent(double? share) =>
    share == null ? dash : '${(share * 100).round()}%';

String _mHz(double hz) => bandText((hz * 10000).round() / 10);

/// A corner frequency as it was chosen: `0.02`, `1`.
String bandText(double value) => value == value.truncateToDouble()
    ? '${value.truncate()}'
    : value.toString();
