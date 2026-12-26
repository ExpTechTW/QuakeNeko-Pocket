/// The menu of a station, an instrument or one channel: the station tree and
/// the map open the same one.
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/menu.dart';

/// What a station menu is about.
@immutable
class StationMenuTarget {
  /// All of [station], or its [instrument], or its [channel].
  const StationMenuTarget(this.station, {this.instrument, this.channel});

  /// The station.
  final Station station;

  /// The instrument the menu was opened on.
  final Instrument? instrument;

  /// The channel the menu was opened on, `NET.STA.LOC.CHA`.
  final String? channel;
}

/// The entries for [target], for the state the window has now.
///
/// [onOpenAnalysis] and [onOpenHelicorder] leave the page with a channel key.
/// [note] is a second line of the heading: what a pointer would read in a
/// tooltip.
List<QnMenuEntry> stationMenuEntries(
  BuildContext context,
  StationMenuTarget target, {
  required ValueChanged<String> onOpenAnalysis,
  required ValueChanged<String> onOpenHelicorder,
  String? note,
}) {
  final l10n = AppLocalizations.of(context);
  final scope = context.read<WindowScope>();
  final workspace = scope.workspace;
  final StationMenuTarget(:station, :instrument, :channel) = target;
  // The desk's engine holds a loaded dataset: removing a station edits that
  // dataset, never the live subscriptions.
  final live =
      scope.mode == WindowMode.live && scope.session.state.sources.isNotEmpty;

  final all = channelsOf(station);
  final instruments = instrumentsOf(station);
  final scoped = instrument?.nslcs ?? all;
  final vertical = instrument?.vertical;
  final verticals = instrument == null ? verticalsOf(station) : [?vertical];
  final three = instrument?.nslcs ?? threeComponentsOf(station);
  final rows = [for (final row in workspace.state.rows) row.nslc];
  final shown = rows.where(scoped.toSet().contains).toList();
  final at = latLonOf(station);

  final nslc =
      channel ??
      (instrument == null ? null : _preferred(instrument)) ??
      verticals.firstOrNull ??
      all.firstOrNull;

  Future<void> drop(List<String> nslcs) async {
    final drawn = rows.where(nslcs.toSet().contains).toList();
    try {
      await scope.window.unsubscribeChannels(nslcs);
      workspace.removeRows(drawn);
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'channels were not removed');
    }
  }

  return [
    QnMenuHeading(
      channel ??
          (instrument != null
              ? '${station.code} · ${instrument.label}'
              : station.name.isEmpty
              ? station.code
              : '${station.code} ${station.name}'),
    ),
    if (note != null) QnMenuHeading(note),
    QnMenuItem(
      label: l10n.stationAddVertical,
      onPressed: verticals.isEmpty ? null : () => workspace.addRows(verticals),
    ),
    QnMenuItem(
      label: l10n.stationAddThree,
      onPressed: three.isEmpty ? null : () => workspace.addRows(three),
    ),
    QnMenuItem(
      label: l10n.stationRemoveAll,
      onPressed: shown.isEmpty ? null : () => workspace.removeRows(shown),
    ),
    const QnMenuDivider(),
    if (instrument == null && instruments.length > 1)
      for (final item in instruments)
        QnMenuItem(
          label: l10n.stationOpenAnalysisBand(band: item.label),
          onPressed: () => onOpenAnalysis(_preferred(item)),
        )
    else
      QnMenuItem(
        label: instrument == null
            ? l10n.waveOpenAnalysis
            : l10n.stationOpenAnalysisBand(band: instrument.label),
        onPressed: nslc == null ? null : () => onOpenAnalysis(nslc),
      ),
    QnMenuItem(
      label: l10n.stationShowHelicorder,
      onPressed: nslc == null ? null : () => onOpenHelicorder(nslc),
    ),
    QnMenuItem(
      label: l10n.stationShowMap,
      onPressed: () => workspace.showOnMap(at),
    ),
    if (all.isNotEmpty) ...[
      const QnMenuDivider(),
      if (instrument != null && instruments.length > 1)
        QnMenuItem(
          label: live
              ? l10n.stationUnsubscribeBand(band: instrument.label)
              : l10n.stationRemoveImportedBand(band: instrument.label),
          onPressed: () => unawaited(drop(instrument.nslcs)),
        ),
      QnMenuItem(
        label: live ? l10n.stationUnsubscribe : l10n.stationRemoveImported,
        onPressed: () => unawaited(drop(all)),
      ),
    ],
  ];
}

/// The vertical of [instrument], else its first component.
String _preferred(Instrument instrument) =>
    instrument.vertical ?? instrument.components.first.nslc;
