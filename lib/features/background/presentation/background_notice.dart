/// The words of the notification that stands for the running monitor.
library;

import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/features/background/domain/background_service.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// What holds now, or null when the monitor does not run: then there is
/// nothing to show.
///
/// The link comes before the stations. After it is lost the engine counts a
/// station as live for three more minutes, and says that it watches.
BackgroundNotice? backgroundNotice(
  AppLocalizations l10n,
  MonitorView? monitor,
  LinkPhase link,
) {
  if (monitor == null || !monitorActive(monitor.state)) return null;
  final stations = l10n.backgroundStations(
    live: '${monitor.stationsLive}',
    total: '${monitor.stationsTotal}',
  );
  final (title, body) = switch (monitor.state) {
    MonitorState.error => (
      l10n.backgroundNoticeError,
      monitor.error ?? l10n.backgroundNoticeErrorBody,
    ),
    _ when link != LinkPhase.connected => (
      l10n.backgroundNoticeOffline,
      l10n.backgroundNoticeOfflineBody,
    ),
    MonitorState.noData => (l10n.backgroundNoticeNoData, stations),
    _ => (l10n.backgroundNoticeRunning, stations),
  };
  return (
    title: title,
    body: body,
    stop: l10n.backgroundStop,
    channel: l10n.backgroundChannel,
  );
}
