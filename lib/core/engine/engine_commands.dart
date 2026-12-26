/// The desktop's `EngineClient` calls on an [EngineWindow].
///
/// Names, arguments and results are those of `client.ts`. The results are the
/// decoded JSON; `lib/core/engine/model/` has the types. Commands of the
/// desktop that a phone does not have are listed with the reason in
/// `rust/src/commands/mod.rs`.
library;

import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/engine_hub.dart';

/// One method per command.
extension EngineCommands on EngineWindow {
  /// Settings. Answers the `ConfigView` after the change.
  Future<Object?> config(Map<String, Object?> cmd) =>
      invoke('config_command', {'cmd': cmd});

  /// Exports, previews and imports settings. `path` must be set: there is no
  /// file dialog behind it here. Answers a `BackupReply`.
  Future<Object?> backup(Map<String, Object?> cmd) =>
      invoke('backup_command', {'cmd': cmd});

  /// Sets or replaces a viewport, a `ViewportSpec`.
  Future<void> setViewport(Map<String, Object?> spec) =>
      invoke('set_viewport', {'spec': spec});

  /// Sets or replaces a helicorder, a `HelicorderSpec`.
  Future<void> setHelicorder(Map<String, Object?> spec) =>
      invoke('set_helicorder', {'spec': spec});

  /// Drops a viewport or a helicorder.
  Future<void> removeViewport(String id) =>
      invoke('remove_viewport', {'id': id});

  /// Channel codes the servers offer that contain [query].
  Future<List<String>> searchAvailableStreams(
    String query, {
    int limit = 60,
  }) async => _strings(
    await invoke('search_available_streams', {'query': query, 'limit': limit}),
  );

  /// Every station the servers offer, `AvailableServerStation[]`.
  Future<Object?> listAvailableStations() => invoke('list_available_stations');

  /// Subscribes channels and pins them in the settings.
  Future<void> subscribeChannels(List<String> nslcs) =>
      invoke('subscribe_channels', {'nslcs': nslcs});

  /// Drops channels and keeps them off, also after a restart. To hide a row,
  /// leave it out of the viewport instead.
  Future<void> unsubscribeChannels(List<String> nslcs) =>
      invoke('unsubscribe_channels', {'nslcs': nslcs});

  /// Tries a `DataSourceConfig` without saving it. Up to 12 seconds. Answers
  /// a `SourceTestResult`.
  Future<Object?> testSource(Map<String, Object?> source) =>
      invoke('test_source', {'source': source});

  /// An `EventCommand`, to this window's workspace.
  Future<void> event(Map<String, Object?> cmd) =>
      invoke('event_command', {'cmd': cmd});

  /// The engine's version.
  Future<String> engineInfo() async => await invoke('engine_info') as String;

  /// A `MonitorCommand`, to the live engine from either window.
  Future<void> monitor(Map<String, Object?> cmd) =>
      invoke('monitor_command', {'cmd': cmd});

  /// The current event's share image, a PNG. [theme] is `light` or `dark`.
  Future<Uint8List> renderReportPng(String theme, int tzOffsetSecs) =>
      invokeBytes('render_report_png', {
        'theme': theme,
        'tz_offset_secs': tzOffsetSecs,
      });

  /// The intensity map's share image for the window [t0]–[t1], a PNG.
  Future<Uint8List> renderIntensityPng(
    String theme,
    int tzOffsetSecs,
    String scale,
    double t0,
    double t1,
  ) => invokeBytes('render_intensity_png', {
    'theme': theme,
    'tz_offset_secs': tzOffsetSecs,
    'scale': scale,
    't0': t0,
    't1': t1,
  });

  /// The folder of the engine's log files, null when it could not open one.
  Future<String?> logDir() async => await invoke('log_dir') as String?;

  /// The recent log entries, oldest first. [after] is the `seq` of the last
  /// one already shown.
  Future<Object?> logEntries({int? after}) =>
      invoke('log_entries', {'after': after});

  /// Empties the recent entries. The files stay.
  Future<void> logClear() => invoke('log_clear');

  /// Writes a line of the app's into the engine's log. [level] is `error`,
  /// `warn`, `info` or `debug`.
  Future<void> frontendLog(String level, String message) =>
      invoke('frontend_log', {'level': level, 'message': message});

  /// Ground motion of one channel, a `ChannelAnalysisReport`. [calibration] is
  /// `auto` or `gdms`.
  Future<Object?> analyzeChannel(
    String nslc, {
    double? t0,
    double? t1,
    String calibration = 'auto',
  }) => invoke('analyze_channel', {
    'nslc': nslc,
    't0': t0,
    't1': t1,
    'calibration': calibration,
  });

  /// Intensity at every station in the window [t0]–[t1], an
  /// `IntensityMapView`.
  Future<Object?> intensityMap(double t0, double t1) =>
      invoke('intensity_map', {'t0': t0, 't1': t1});

  /// What is known of one channel, a `ChannelDetailsReport`.
  Future<Object?> inspectChannel(String nslc, {double? t0, double? t1}) =>
      invoke('inspect_channel', {'nslc': nslc, 't0': t0, 't1': t1});

  /// The saved instrument responses, a `ResponseInventorySummary`.
  Future<Object?> getResponsesSummary() => invoke('get_responses_summary');

  /// Imports response files. Answers the new summary, as every command that
  /// changes responses does.
  Future<Object?> importResponseFiles(List<String> paths) =>
      invoke('import_response_files', {'paths': paths});

  /// Saved response epochs that match [filter], `ResponseEpochEntry[]`.
  Future<Object?> queryResponses({String filter = '', int limit = 100}) =>
      invoke('query_responses', {'filter': filter, 'limit': limit});

  /// Deletes one saved epoch.
  Future<Object?> deleteResponseEpoch(
    String net,
    String sta,
    String loc,
    String cha,
    int startMs,
  ) => invoke('delete_response_epoch', _epoch(net, sta, loc, cha, startMs));

  /// Deletes every saved epoch.
  Future<Object?> clearResponses() => invoke('clear_responses');

  /// Sorts files into waveforms and responses, `DroppedPaths`.
  Future<Object?> classifyDroppedPaths(List<String> paths) =>
      invoke('classify_dropped_paths', {'paths': paths});

  /// Imports response files until the app ends, without saving them.
  Future<Object?> importTemporaryResponseFiles(List<String> paths) =>
      invoke('import_temporary_response_files', {'paths': paths});

  /// [queryResponses] for the temporary ones.
  Future<Object?> queryTemporaryResponses({
    String filter = '',
    int limit = 100,
  }) => invoke('query_temporary_responses', {'filter': filter, 'limit': limit});

  /// Deletes one temporary epoch.
  Future<Object?> deleteTemporaryResponseEpoch(
    String net,
    String sta,
    String loc,
    String cha,
    int startMs,
  ) => invoke(
    'delete_temporary_response_epoch',
    _epoch(net, sta, loc, cha, startMs),
  );

  /// Deletes every temporary epoch.
  Future<Object?> clearTemporaryResponses() =>
      invoke('clear_temporary_responses');

  /// Moves one temporary epoch to the saved ones.
  Future<Object?> saveTemporaryResponseEpoch(
    String net,
    String sta,
    String loc,
    String cha,
    int startMs,
  ) => invoke(
    'save_temporary_response_epoch',
    _epoch(net, sta, loc, cha, startMs),
  );

  /// Moves every temporary epoch to the saved ones.
  Future<Object?> saveTemporaryResponses() =>
      invoke('save_temporary_responses');

  /// Hands [event], an `EventRef`, to the review desk as a `review` notice
  /// and answers the desk's label. Without one it only opens the desk.
  ///
  /// Refused while the desk has unsaved changes. `EngineHub.openDesk`
  /// returns the desk's window, before or after this.
  Future<String> openManualWindow({Map<String, Object?>? event}) async =>
      await invoke('open_manual_window', {'event': event}) as String;

  /// Stations of the archives [sourceIds] in a region and time window,
  /// `HistorySourceCatalog[]`. Up to 20 seconds.
  Future<Object?> probeHistoryRegion({
    required List<String> sourceIds,
    required double minLat,
    required double maxLat,
    required double minLon,
    required double maxLon,
    required double t0,
    required double t1,
  }) => invoke('probe_history_region', {
    'source_ids': sourceIds,
    'min_lat': minLat,
    'max_lat': maxLat,
    'min_lon': minLon,
    'max_lon': maxLon,
    't0': t0,
    't1': t1,
  });

  /// Stations of the world catalogue that match [query],
  /// `GlobalStationEntry[]`.
  Future<Object?> searchGlobalStations(String query, {int limit = 60}) =>
      invoke('search_global_stations', {'query': query, 'limit': limit});

  /// Loads archive data into this window. [targets] is
  /// `{source_id, channels}[]`. Progress comes as notices.
  Future<void> fetchHistory(
    double t0,
    double t1,
    List<Map<String, Object?>> targets,
  ) => invoke('fetch_history', {'t0': t0, 't1': t1, 'targets': targets});

  /// Loads waveform files into this window. Answers how many paths it took.
  Future<int> importMseedPaths(
    List<String> paths, {
    bool append = false,
  }) async =>
      await invoke('import_mseed_paths', {'paths': paths, 'append': append})
          as int;
}

Map<String, Object?> _epoch(
  String net,
  String sta,
  String loc,
  String cha,
  int startMs,
) => {'net': net, 'sta': sta, 'loc': loc, 'cha': cha, 'start_ms': startMs};

List<String> _strings(Object? json) => [...(json as List<Object?>).cast()];
