/// The tagged commands the engine takes in one argument (`cmd`).
///
/// Each constructor is one `type` of the engine's enum, with its arguments
/// typed; [EngineCommand.toJson] is the object to send.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/backup.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/spectro.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

const DeepCollectionEquality _deep = DeepCollectionEquality();

/// A command as its tag and its arguments.
@immutable
abstract base class EngineCommand {
  const EngineCommand._(this.type, [this.args = const {}]);

  /// The engine's tag, such as `place_pick`.
  final String type;

  /// The fields beside the tag.
  final JsonMap args;

  /// The object to send.
  JsonMap toJson() => {'type': type, ...args};

  @override
  bool operator ==(Object other) =>
      other is EngineCommand &&
      other.runtimeType == runtimeType &&
      other.type == type &&
      _deep.equals(other.args, args);

  @override
  int get hashCode => Object.hash(runtimeType, type, _deep.hash(args));

  @override
  String toString() => '$runtimeType($type)';
}

/// The format `export_event` writes beside the saved file.
enum EventExportFormat implements WireEnum {
  /// HYPO71.
  hypo71('hypo71'),

  /// QuakeML.
  quakeml('quakeml'),

  /// The engine's own JSON.
  json('json');

  const EventExportFormat(this.wire);

  @override
  final String wire;
}

/// Commands of the review desk (`event_command`).
///
/// There is always exactly one current event. Every pick command works at any
/// time, whatever the wave window shows.
final class EventCommand extends EngineCommand {
  /// Adds an empty event and makes it current.
  const EventCommand.newEvent() : super._('new_event');

  /// Adds a catalogue earthquake as the current event, or selects it when it
  /// is already there.
  EventCommand.loadCatalogEvent(String id)
    : super._('load_catalog_event', {'id': id});

  /// Places a pick for the current event: moves its pick of that phase at that
  /// station when it has one, else creates one.
  EventCommand.placePick({
    required Nslc nslc,
    required PickPhase phase,
    required double time,
  }) : super._('place_pick', {
         'nslc': nslc.toJson(),
         'phase': phase.wire,
         'time': time,
       });

  /// Moves a pick. Editing an automatic pick turns it manual.
  EventCommand.movePick(String id, double time)
    : super._('move_pick', {'id': id, 'time': time});

  /// Changes a pick's phase.
  EventCommand.setPhase(String id, PickPhase phase)
    : super._('set_phase', {'id': id, 'phase': phase.wire});

  /// Sets a pick's uncertainty, seconds.
  EventCommand.setUncertainty(String id, double uncertainty)
    : super._('set_uncertainty', {'id': id, 'uncertainty': uncertainty});

  /// Sets a pick's first motion.
  EventCommand.setPolarity(String id, Polarity polarity)
    : super._('set_polarity', {'id': id, 'polarity': polarity.command});

  /// Sets a pick's HYPO71 weight, 0–4.
  EventCommand.setWeight(String id, int weight)
    : super._('set_weight', {'id': id, 'weight': weight});

  /// Deletes a pick.
  EventCommand.deletePick(String id) : super._('delete_pick', {'id': id});

  /// Associates a pick with the current event; the event's other pick of that
  /// phase at that station becomes unassociated.
  EventCommand.associatePick(String id) : super._('associate_pick', {'id': id});

  /// Makes a pick unassociated; it stays in the workspace.
  EventCommand.unassociatePick(String id)
    : super._('unassociate_pick', {'id': id});

  /// Makes a workspace event the current one.
  EventCommand.selectEvent(String id) : super._('select_event', {'id': id});

  /// Removes an event. The page confirms first when it is dirty. With
  /// [keepPicks] its picks become unassociated, else they are deleted.
  EventCommand.removeEvent(String id, {required bool keepPicks})
    : super._('remove_event', {'id': id, 'keep_picks': keepPicks});

  /// Removes every pick and event. The page confirms first when any is dirty.
  const EventCommand.clearWorkspace() : super._('clear_workspace');

  /// Undoes the last edit.
  const EventCommand.undo() : super._('undo');

  /// Redoes it.
  const EventCommand.redo() : super._('redo');

  /// Auto-picks `[t0, t1]` on [channels] and makes that the scope. Manual
  /// picks are kept; earlier automatic ones are replaced.
  EventCommand.autoPick({
    required List<Nslc> channels,
    required double t0,
    required double t1,
  }) : super._('auto_pick', {
         'channels': [for (final nslc in channels) nslc.toJson()],
         't0': t0,
         't1': t1,
       });

  /// Locates in a velocity model.
  EventCommand.locate(LocateSettings settings)
    : super._('locate', settings.toJson());

  /// Adds global stations 2°–100° away for azimuthal coverage.
  const EventCommand.addGlobalStations() : super._('add_global_stations');

  /// Cancels the running job.
  const EventCommand.cancelJob() : super._('cancel_job');

  /// Builds the 3-D travel-time tables.
  const EventCommand.buildTables3d() : super._('build_tables3d');

  /// Fetches the catalogue again.
  const EventCommand.refreshCatalog() : super._('refresh_catalog');

  /// Writes the event into the event folder.
  const EventCommand.saveEvent() : super._('save_event');

  /// Opens a saved event by its [path] from the `saved_events` notice.
  EventCommand.openEvent(String path) : super._('open_event', {'path': path});

  /// Writes the event in another format next to the saved JSON.
  EventCommand.exportEvent(EventExportFormat format)
    : super._('export_event', {'format': format.wire});

  /// Asks for a fresh `saved_events` notice.
  const EventCommand.listSavedEvents() : super._('list_saved_events');

  /// Adds an automatic event as the current one, or selects it when it is
  /// already there. The automatic file is left as it is.
  EventCommand.openAutoEvent(String id)
    : super._('open_auto_event', {'id': id});
}

/// Commands of the auto monitor (`monitor_command`).
final class MonitorCommand extends EngineCommand {
  /// Starts it.
  const MonitorCommand.start() : super._('monitor_start');

  /// Stops it, and any replay.
  const MonitorCommand.stop() : super._('monitor_stop');

  /// Stores and applies all its settings.
  MonitorCommand.configure(MonitorSettings settings)
    : super._('monitor_configure', settings.toJson());

  /// Feeds archived data of `[t0, t1]` through the monitor at [speed]× real
  /// time.
  MonitorCommand.replay({
    required double t0,
    required double t1,
    required double speed,
  }) : super._('monitor_replay', {'t0': t0, 't1': t1, 'speed': speed});

  /// Deletes an automatic event.
  MonitorCommand.delete(String id) : super._('monitor_delete', {'id': id});
}

/// A field of a patch the caller may leave alone, set, or clear.
///
/// Dart has no `undefined`: a nullable argument cannot tell "keep the
/// override" from "remove it".
@immutable
final class Change<T extends Object> {
  /// Sets the field to [value].
  const Change.set(T this.value);

  /// Clears the field.
  const Change.clear() : value = null;

  /// The new value, null to clear.
  final T? value;
}

/// Reads or changes the settings (`config_command`). The reply is the new
/// `ConfigView`.
final class ConfigCommand extends EngineCommand {
  /// Reads the view; [includeWorkspace] also asks for the layout document.
  ConfigCommand.get({bool includeWorkspace = false})
    : super._('get', {
        if (includeWorkspace) 'include': const ['workspace'],
      });

  /// Merges [patch] shallowly into [section]. With [baseRevision], the
  /// section's revision last read (0 before it was stored), a different stored
  /// revision refuses it with [staleRevision]. The workspace always needs one.
  ConfigCommand.set(SectionName section, JsonMap patch, {int? baseRevision})
    : assert(section.settable, 'this section has its own command'),
      assert(
        section != SectionName.workspace || baseRevision != null,
        'the workspace is a compare-and-set',
      ),
      super._('set', {
        'section': section.wire,
        'patch': patch,
        'base_revision': ?baseRevision,
      });

  /// Sets or clears one channel's overrides; a null argument keeps what is
  /// stored.
  ConfigCommand.channelPrefsSet(
    String nslc, {
    Change<SpectroDbRange>? spectroDb,
    Change<double>? spectroWindowS,
  }) : super._('channel_prefs_set', {
         'nslc': nslc,
         if (spectroDb != null) 'spectro_db': spectroDb.value?.toJson(),
         if (spectroWindowS != null) 'spectro_window_s': spectroWindowS.value,
       });

  /// Adds a source, or replaces the one with the same id in its place.
  ConfigCommand.sourceUpsert(DataSourceConfig source)
    : super._('source_upsert', {'source': source.toJson()});

  /// Removes a source. Refuses the built-ins.
  ConfigCommand.sourceRemove(String id) : super._('source_remove', {'id': id});

  /// Moves a source before [before]; null moves it last.
  ConfigCommand.sourceMove(String id, {required String? before})
    : super._('source_move', {'id': id, 'before': before});

  /// Connects every enabled source with fresh stream lists.
  const ConfigCommand.sourcesApply() : super._('sources_apply');

  /// Connects one source as last applied. Changes no setting.
  ConfigCommand.sourceConnect(String id)
    : super._('source_connect', {'id': id});

  /// Disconnects one source; it stays listed. Changes no setting.
  ConfigCommand.sourceDisconnect(String id)
    : super._('source_disconnect', {'id': id});

  /// Connects every source. Changes no setting.
  const ConfigCommand.sourcesConnectAll() : super._('sources_connect_all');

  /// Disconnects every source. Changes no setting.
  const ConfigCommand.sourcesDisconnectAll()
    : super._('sources_disconnect_all');

  /// Fetches a source's station metadata again.
  ConfigCommand.sourceRefreshFdsn(String id)
    : super._('source_refresh_fdsn', {'id': id});

  /// Empties the caches; the settings stay.
  const ConfigCommand.clearCaches() : super._('clear_caches');

  /// Posts a test message to the stored webhook at [index]. The reply comes
  /// once Discord answered, which can take up to 90 s.
  ConfigCommand.discordTestStored(int index)
    : super._('discord_test', {'index': index});

  /// Posts a test message to a URL that need not be saved.
  ConfigCommand.discordTestUrl(String url)
    : super._('discord_test', {'url': url});
}

/// Exports, previews and imports the settings (`backup_command`).
final class BackupCommand extends EngineCommand {
  /// Lists what can be exported.
  const BackupCommand.inventory() : super._('inventory');

  /// Writes [sections] to [path].
  BackupCommand.export({
    required List<SectionName> sections,
    required String path,
    bool includeDownloadedResponses = false,
  }) : super._('export', {
         'sections': [for (final section in sections) section.wire],
         'include_downloaded_responses': includeDownloadedResponses,
         'path': path,
       });

  /// Reads the archive at [path] and keeps it under a token.
  BackupCommand.preview(String path) : super._('preview', {'path': path});

  /// Writes every planned section of a previewed archive, or none.
  BackupCommand.apply(String token, Map<SectionName, ImportMode> plan)
    : super._('apply', {
        'token': token,
        'plan': {
          for (final entry in plan.entries) entry.key.wire: entry.value.wire,
        },
      });

  /// Drops a preview.
  BackupCommand.discard(String token) : super._('discard', {'token': token});
}
