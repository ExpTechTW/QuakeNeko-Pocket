/// The line that says what a helicorder's drawing means.
library;

import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// The parts that are known: the amplitude of a line with its unit and where
/// traces are cut (the engine draws `±half` across a line and cuts at three
/// lines), or a spectrogram's colour range [db] with its reference; the length
/// of a line; the zone; the filter.
List<String> heliHeader(
  AppLocalizations l10n, {
  required RowKind kind,
  required double lineS,
  required int offsetSeconds,
  required String filter,
  double? half,
  ({double min, double max})? db,
}) => [
  if (kind == RowKind.wave && half != null && half > 0)
    l10n.heliHeaderAmplitude(
      half: formatScale(half),
      unit: l10n.statusCounts,
      clip: formatScale(3 * half),
    ),
  if (kind == RowKind.spectrogram)
    db != null && db.min.isFinite && db.max.isFinite
        ? '${l10n.waveSpectroDbRef} '
              '${l10n.waveSpectroDbRange(min: db.min.round(), max: db.max.round())}'
        : l10n.waveSpectroDbRef,
  if (lineS > 0) l10n.heliHeaderLine(n: _minutes(lineS)),
  zoneLabel(offsetSeconds),
  if (filter.isNotEmpty) filter,
];

String _minutes(double seconds) {
  final minutes = seconds / 60;
  return minutes == minutes.roundToDouble() ? '${minutes.round()}' : '$minutes';
}
