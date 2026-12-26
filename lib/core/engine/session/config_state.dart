/// What the settings mirror holds, and how one view replaces another.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';
import 'package:quakeneko_pocket/core/engine/session/session_state.dart';
import 'package:quakeneko_pocket/core/engine/session/sharing.dart';

part 'config_state.freezed.dart';

/// The response library's summary.
@wireModel
abstract class ResponsesState with _$ResponsesState {
  /// [revision] is the store's when it was read, null for one fetched before
  /// any notice came.
  const factory ResponsesState({
    required ResponseInventorySummary summary,
    required int? revision,
  }) = _ResponsesState;
}

/// The mirror's state. No value equality, for the same reason as
/// `SessionState`.
@Freezed(makeCollectionsUnmodifiable: false, equal: false)
abstract class ConfigState with _$ConfigState {
  /// [ready] is false until the engine's first view, and [view] holds the
  /// defaults until then. [statuses] has one entry per source the engine runs.
  /// [status] and [responses] are null before their first notice.
  const factory ConfigState({
    @Default(false) bool ready,
    @Default(ConfigView()) ConfigView view,
    @Default(<SourceStatusView>[]) List<SourceStatusView> statuses,
    LinkStatus? status,
    ResponsesState? responses,
  }) = _ConfigState;
}

/// [next] with every part whose section did not change taken from [prev], so a
/// listener of that part is left alone; [prev] itself when nothing changed.
///
/// A section says whether it changed with its revision. The sources' section
/// also covers what the engine derives from it, and it bumps that revision when
/// they change. The other parts are kept while they are equal. The workspace is
/// dropped: only the monitor wall asks for it.
ConfigView mergeView(ConfigView prev, ConfigView next) {
  T keep<T>(SectionName section, T Function(ConfigView view) part) =>
      prev.sectionRevisions[section] == next.sectionRevisions[section]
      ? part(prev)
      : part(next);
  final merged = next.copyWith(
    sectionRevisions: shareMap(prev.sectionRevisions, next.sectionRevisions),
    readOnlySections: shareList(prev.readOnlySections, next.readOnlySections),
    general: keep(SectionName.general, (view) => view.general),
    ntpServer: keep(SectionName.time, (view) => view.ntpServer),
    sources: keep(SectionName.sources, (view) => view.sources),
    builtinIds: keep(SectionName.sources, (view) => view.builtinIds),
    needsApply: keep(SectionName.sources, (view) => view.needsApply),
    historySources: keep(SectionName.sources, (view) => view.historySources),
    subscriptions: keep(
      SectionName.subscriptions,
      (view) => view.subscriptions,
    ),
    stations: keep(SectionName.stations, (view) => view.stations),
    monitor: keep(SectionName.monitor, (view) => view.monitor),
    locate: keep(SectionName.locate, (view) => view.locate),
    velocityModels: shareList(prev.velocityModels, next.velocityModels),
    display: keep(SectionName.display, (view) => view.display),
    channelPrefs: keep(SectionName.channelPrefs, (view) => view.channelPrefs),
    map: keep(SectionName.map, (view) => view.map),
    keybindings: keep(SectionName.keybindings, (view) => view.keybindings),
    discord: keep(SectionName.discord, (view) => view.discord),
    workspace: null,
    limits: shareValue(prev.limits, next.limits),
  );
  return shareValue(prev, merged);
}

/// A configured source joined with the engine's status of the same id.
@wireModel
abstract class SourceRow with _$SourceRow {
  /// [config] is null for a status whose source is not configured, [status]
  /// while the engine reports none for it.
  const factory SourceRow({
    required String id,
    required DataSourceConfig? config,
    required SourceStatusView? status,
  }) = _SourceRow;
}

/// The configured sources in priority order, then the statuses that belong to
/// none of them.
List<SourceRow> sourceRowsOf(
  List<DataSourceConfig> sources,
  List<SourceStatusView> statuses,
) {
  final byId = {for (final status in statuses) status.id: status};
  final configured = {for (final source in sources) source.id};
  return List.unmodifiable([
    for (final source in sources)
      SourceRow(id: source.id, config: source, status: byId[source.id]),
    for (final status in statuses)
      if (!configured.contains(status.id))
        SourceRow(id: status.id, config: null, status: status),
  ]);
}
