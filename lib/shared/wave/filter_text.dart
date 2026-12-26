/// How a display filter reads.
library;

import 'package:quakeneko_pocket/core/workspace/wave_filter.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// `No filter`, `High-pass 1 Hz`, `Band-pass 1–10 Hz`; with the order and the
/// direction where they are not the usual ones.
///
/// Where two-way filtering is off ([allowZeroPhase] false, a live window) a
/// two-way filter runs one-way, and this says so.
String filterLabel(
  WaveFilter filter,
  AppLocalizations l10n, {
  bool allowZeroPhase = true,
}) {
  if (filter.isNone) return l10n.filterNone;
  return [
    _corners(filter, l10n),
    if (filter.filterOrder != defaultFilterOrder)
      l10n.filterOrderShort(n: filter.filterOrder),
    if (allowZeroPhase && filter.isZeroPhase) l10n.filterZeroPhaseShort,
  ].join(' · ');
}

/// The filter as the plot is drawn with it, for the chip on the plot: the
/// corners, the order and the direction always written.
String filterChipText(
  WaveFilter filter,
  AppLocalizations l10n, {
  bool allowZeroPhase = true,
}) {
  if (filter.isNone) return l10n.filterNone;
  return [
    _corners(filter, l10n),
    l10n.filterOrderShort(n: filter.filterOrder),
    if (allowZeroPhase && filter.isZeroPhase)
      l10n.filterZeroPhaseShort
    else
      l10n.filterCausalShort,
  ].join(' · ');
}

String _corners(WaveFilter filter, AppLocalizations l10n) => switch (filter) {
  NoFilter() => l10n.filterNone,
  HighpassFilter(:final lowHz) => l10n.filterHighpassHz(low: filterHz(lowHz)),
  LowpassFilter(:final highHz) => l10n.filterLowpassHz(high: filterHz(highHz)),
  BandpassFilter(:final lowHz, :final highHz) => l10n.filterBandpassHz(
    low: filterHz(lowHz),
    high: filterHz(highHz),
  ),
};
