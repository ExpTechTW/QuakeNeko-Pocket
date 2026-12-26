import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/magnitude.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/event_table.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/event/magnitude_warning.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The scales the engine tries, in the order of the table. One without a value
/// is listed too, with the reason.
const List<String> magnitudeScales = [
  'ML',
  'ML*',
  'Mw',
  'Mw*',
  'Mpd',
  'Md',
  'Mj',
  'mb',
  'mB_BB',
  'Ms_20',
  'Ms_BB',
  'Mww',
  'Mwp',
  'Mwpd',
];

/// How a scale is measured, where that needs a word.
String? _scaleNote(AppLocalizations l10n, String scale) => switch (scale) {
  'Md' => l10n.eventMagMdNote,
  'Mj' => l10n.eventMagMjNote,
  'mb' => l10n.eventMagMbNote,
  'mB_BB' => l10n.eventMagMbBbNote,
  'Ms_20' => l10n.eventMagMs20Note,
  'Ms_BB' => l10n.eventMagMsBbNote,
  'Mww' => l10n.eventMagMwwNote,
  'Mwp' => l10n.eventMagMwpNote,
  'Mwpd' => l10n.eventMagMwpdNote,
  _ => null,
};

/// The magnitudes of an event, and why the others have none. Nothing before
/// there is something to say.
class MagnitudeCard extends StatelessWidget {
  /// The magnitudes of [event].
  const MagnitudeCard(this.event, {super.key});

  /// The current event.
  final EventView event;

  @override
  Widget build(BuildContext context) {
    final EventView(:magnitudes, magnitudeDiagnostics: diagnostics) = event;
    if (event.origin == null &&
        magnitudes.isEmpty &&
        diagnostics.isEmpty &&
        event.cmt == null) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final stale = staleBanners(event).magnitudes;
    final offset = context.select<ConfigMirror, int>(
      (config) => config.general.value.timezone.offsetSeconds,
    );
    final byScale = <String, MagnitudeView>{};
    final extras = <MagnitudeView>[];
    for (final magnitude in magnitudes) {
      final scale = magnitude.magType;
      if (magnitudeScales.contains(scale) && !byScale.containsKey(scale)) {
        byScale[scale] = magnitude;
      } else {
        extras.add(magnitude);
      }
    }
    final skipped = {for (final entry in diagnostics) entry.magType: entry};
    final preferred = preferredMagnitude(magnitudes);
    final notes = magnitudeNotes(magnitudes);
    final widths = _Widths.of(context, [
      ...magnitudeScales,
      for (final extra in extras) extra.magType,
    ]);
    Widget row(MagnitudeView magnitude) => _ValueRow(
      magnitude: magnitude,
      preferred: identical(magnitude, preferred),
      widths: widths,
    );
    return TitledCard(
      title: l10n.inspectorStepMagnitude,
      children: [
        if (stale)
          NoticeBar(
            child: Text(l10n.eventMagnitudesStale, style: context.qnText.sm),
          ),
        StaleDim(
          stale: stale,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Heading(widths),
              for (final scale in magnitudeScales)
                if (byScale[scale] case final magnitude?
                    when magnitude.value != null)
                  row(magnitude)
                else
                  _MissingRow(
                    scale: scale,
                    reason: magnitudeDiagnosticText(
                      l10n,
                      skipped[scale],
                      offsetSeconds: offset,
                    ),
                    widths: widths,
                  ),
              for (final extra in extras) row(extra),
            ],
          ),
        ),
        if (notes.lowerBound) _Note(l10n.eventMagLowerBoundNote),
        if (notes.warning) _Note(l10n.eventMagWarningNote, marked: true),
        if (notes.outOfRegion) _Note(l10n.eventMagOutOfRegion, warns: true),
        if (notes.mjOutOfRegion) _Note(l10n.eventMagOutOfRegionMj, warns: true),
        if (notes.deepSource) _Note(l10n.eventMagDeepSource),
        // An Md needs no response, so it is there when the others are not.
        if (byScale.containsKey('Md') &&
            diagnostics.any(
              (entry) => entry.reason == MagnitudeReasons.noResponse,
            ))
          _Note(l10n.eventMagMdNote),
      ],
    );
  }
}

/// The columns beside the value, which takes the room they leave.
@immutable
final class _Widths {
  const _Widths(this.scale, this.error, this.stations);

  factory _Widths.of(BuildContext context, List<String> scales) {
    final QnText(:monoSm, :microMuted) = context.qnText;
    final l10n = AppLocalizations.of(context);
    final strong = monoSm.copyWith(fontWeight: FontWeight.w600);
    return _Widths(
      [
        textWidth(context, l10n.eventColType, microMuted),
        for (final scale in scales) textWidth(context, scale, strong),
      ].reduce(math.max),
      textWidth(context, '0.00', monoSm),
      // A long heading takes a second line: the value needs the room more.
      math.max(
        math.min(64, textWidth(context, l10n.eventColStations, microMuted)),
        textWidth(context, '000', monoSm),
      ),
    );
  }

  final double scale;
  final double error;
  final double stations;
}

/// The gap between two columns.
const double _gap = 10;

class _Line extends StatelessWidget {
  const _Line({required this.child, this.minHeight = 0});

  final Widget child;
  final double minHeight;

  @override
  Widget build(BuildContext context) => Container(
    constraints: BoxConstraints(minHeight: minHeight),
    padding: const EdgeInsets.symmetric(vertical: 3),
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(
          color: context.qnColors.border.withValues(
            alpha: minHeight == 0 ? 1 : 0.3,
          ),
        ),
      ),
    ),
    child: child,
  );
}

/// A row is read, not tapped: lower than one of a list.
const double _rowHeight = 26;

class _Heading extends StatelessWidget {
  const _Heading(this.widths);

  final _Widths widths;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final style = context.qnText.microMuted;
    return _Line(
      child: Row(
        spacing: _gap,
        children: [
          SizedBox(
            width: widths.scale,
            child: Text(l10n.eventColType, style: style),
          ),
          Expanded(
            child: Text(
              l10n.eventColValue,
              textAlign: TextAlign.end,
              style: style,
            ),
          ),
          SizedBox(
            width: widths.error,
            child: Text('±', textAlign: TextAlign.end, style: style),
          ),
          SizedBox(
            width: widths.stations,
            child: Text(
              l10n.eventColStations,
              textAlign: TextAlign.end,
              style: style,
            ),
          ),
        ],
      ),
    );
  }
}

class _ValueRow extends StatelessWidget {
  const _ValueRow({
    required this.magnitude,
    required this.preferred,
    required this.widths,
  });

  final MagnitudeView magnitude;
  final bool preferred;
  final _Widths widths;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final weight = preferred ? FontWeight.w600 : null;
    return Tooltip(
      message: _scaleNote(l10n, magnitude.magType) ?? '',
      child: _Line(
        minHeight: _rowHeight,
        child: Row(
          spacing: _gap,
          children: [
            SizedBox(
              width: widths.scale,
              child: Text(
                magnitude.magType,
                style: text.monoSm.copyWith(fontWeight: weight),
              ),
            ),
            Expanded(
              // Smaller rather than cut, for large text in a narrow panel.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerEnd,
                child: Row(
                  spacing: 4,
                  children: [
                    // Before the value, so that the figures stay in line.
                    MagnitudeWarning(magnitudeWarnings(magnitude)),
                    Tooltip(
                      message: magnitudeValueTip(l10n, magnitude) ?? '',
                      child: Text(
                        magnitudeValueText(magnitude),
                        style: text.monoSm.copyWith(
                          fontWeight: weight,
                          color: magnitudeOutOfRegion(magnitude)
                              ? context.qnColors.warn
                              : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: widths.error,
              child: Text(
                fixed(magnitude.uncertainty, 2),
                textAlign: TextAlign.end,
                style: text.monoSmMuted,
              ),
            ),
            SizedBox(
              width: widths.stations,
              child: Text(
                '${magnitude.nUsed}',
                textAlign: TextAlign.end,
                style: text.monoSmMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A scale without a value. The reason takes the lines it needs: it is what the
/// row is there for.
class _MissingRow extends StatelessWidget {
  const _MissingRow({
    required this.scale,
    required this.reason,
    required this.widths,
  });

  final String scale;
  final String reason;
  final _Widths widths;

  @override
  Widget build(BuildContext context) => _Line(
    minHeight: _rowHeight,
    child: Row(
      spacing: _gap,
      children: [
        SizedBox(
          width: widths.scale,
          child: Text(scale, style: context.qnText.monoSmMuted),
        ),
        Expanded(
          child: Text(
            reason,
            textAlign: TextAlign.end,
            style: context.qnText.microMuted,
          ),
        ),
      ],
    ),
  );
}

class _Note extends StatelessWidget {
  const _Note(this.text, {this.warns = false, this.marked = false});

  final String text;
  final bool warns;
  final bool marked;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 4,
    children: [
      if (marked) const StatusIcon(StatusLevel.warn),
      Expanded(
        child: Text(
          text,
          style: context.qnText.microMuted.copyWith(
            color: warns ? context.qnColors.warn : null,
          ),
        ),
      ),
    ],
  );
}
