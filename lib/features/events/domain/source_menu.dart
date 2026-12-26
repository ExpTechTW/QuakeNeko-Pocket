/// The rows of the top bar's source menu.
library;

import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/session/config_state.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// One source in the menu.
///
/// `configured` is false for one the engine still runs after it was disabled or
/// removed in the settings: it can be disconnected, and not connected again.
/// `active` is any link that was not put down on purpose, a failed one too.
typedef SourceMenuRow = ({
  String id,
  String name,
  SourceProtocol protocol,
  LinkPhase phase,
  int stations,
  int channels,
  String detail,
  bool configured,
  bool active,
});

/// The enabled sources in their order, then the ones the engine still runs that
/// are not enabled any more.
List<SourceMenuRow> sourceMenuRows(List<SourceRow> rows) {
  final menu = <SourceMenuRow>[];
  for (final row in rows) {
    final link = row.status;
    final config = (row.config?.enabled ?? false) ? row.config : null;
    final active = link != null && link.phase != LinkPhase.disconnected;
    if (config == null && !active) continue;
    menu.add((
      id: row.id,
      name: config?.name ?? link?.name ?? row.id,
      protocol: config == null
          ? link?.protocol ?? SourceProtocol.seedlink
          : _protocolInUse(config),
      phase: link?.phase ?? LinkPhase.disconnected,
      stations: _stations(link?.streams ?? const []),
      channels: link?.channels ?? 0,
      // Once data comes, what the link said on the way is old news.
      detail: active && link.channels == 0 ? link.detail.trim() : '',
      configured: config != null,
      active: active,
    ));
  }
  return menu;
}

/// A SeedLink source whose stream is off and whose paired web service is on is
/// an FDSN source for as long as that lasts.
SourceProtocol _protocolInUse(DataSourceConfig config) =>
    config.protocol == SourceProtocol.seedlink &&
        !config.useSeedlink &&
        config.useFdsn &&
        config.fdsn.trim().isNotEmpty
    ? SourceProtocol.fdsn
    : config.protocol;

/// How many stations [streams] (`NET.STA.LOC.CHA`) belong to.
int _stations(List<String> streams) => {
  for (final stream in streams)
    if (stream.split('.') case [final net, final station, ...])
      '$net.$station'
    else
      stream,
}.length;

/// How a row's link stands: what it delivers once data comes, its phase before
/// that.
String sourceRowStatus(AppLocalizations l10n, SourceMenuRow row) {
  if (!row.active) return l10n.sourceDisconnected;
  if (row.channels > 0) {
    return row.stations > 0
        ? l10n.sourcesSubscribedSummary(
            stations: row.stations,
            channels: row.channels,
          )
        : l10n.sourcesChannelCount(n: row.channels);
  }
  return switch (row.phase) {
    // The reason is the row's detail.
    LinkPhase.error => l10n.monitorStateError,
    final phase => linkPhaseText(l10n, phase),
  };
}

/// The overall link in words, with [detail] for a failure.
String linkPhaseText(
  AppLocalizations l10n,
  LinkPhase phase, {
  String detail = '',
}) => switch (phase) {
  LinkPhase.starting => l10n.sourceStarting,
  LinkPhase.connecting => l10n.sourceConnecting,
  LinkPhase.connected => l10n.sourceConnected,
  LinkPhase.reconnecting => l10n.sourceReconnecting,
  LinkPhase.error => l10n.sourceError(detail: detail.isEmpty ? '—' : detail),
  LinkPhase.disconnected => l10n.sourceDisconnected,
};
