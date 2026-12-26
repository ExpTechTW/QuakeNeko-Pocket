/// The app's copy of the engine's settings.
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/discord.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/spectro.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';
import 'package:quakeneko_pocket/core/engine/session/boot_cache.dart';
import 'package:quakeneko_pocket/core/engine/session/config_state.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/engine/session/prefs.dart';
import 'package:quakeneko_pocket/core/engine/session/session_state.dart';
import 'package:quakeneko_pocket/core/engine/session/sharing.dart';
import 'package:quakeneko_pocket/core/engine/session/slice.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';

/// Mirrors the engine's settings and sends the changes.
///
/// The engine owns the settings; this only shows them. A change is a command,
/// and what the page draws is the view the engine sends back. Every window's
/// changes arrive here, whoever made them.
///
/// Listen to one section, such as [display] or [map]: it is told only when that
/// section changed. The `update…` writers send only what changes, never throw,
/// and log a refusal; [set], [run] and the source commands throw the engine's
/// refusal for the page to show.
final class ConfigMirror extends ChangeNotifier {
  /// Listens to [notices] at once, so it must be a stream this mirror may
  /// listen to beside others. [storage] keeps the look of the first frame; null
  /// starts on the defaults.
  ConfigMirror({
    required Stream<EngineNotice> notices,
    required this._invoke,
    this._storage,
  }) : boot = BootCache.read(_storage) {
    _cached = boot;
    _bootGeneral = boot?.general ?? const GeneralSettings();
    _subscription = notices.listen(
      _receive,
      onError: (Object error, StackTrace stackTrace) =>
          Log.handle(error, stackTrace, 'engine notices failed'),
    );
  }

  final EngineInvoke _invoke;
  final BootStorage? _storage;
  late final StreamSubscription<EngineNotice> _subscription;
  late final GeneralSettings _bootGeneral;
  final List<Slice<ConfigState, Object?>> _slices = [];
  ConfigState _state = const ConfigState();
  BootCache? _cached;
  List<SourceRow> _rows = const [];
  (List<DataSourceConfig>, List<SourceStatusView>)? _rowsOf;
  Future<void>? _loadingResponses;
  bool _disposed = false;

  /// The cache as this run found it.
  final BootCache? boot;

  /// Everything, as last heard.
  ConfigState get state => _state;

  /// The settings: the engine's latest view, the defaults until [ready].
  ConfigView get view => _state.view;

  /// Whether the engine's first view came.
  bool get ready => _state.ready;

  /// The live span the app opens with, null until [ready]: a span taken from
  /// the defaults would be drawn and then replaced.
  double? get startupSpanS => ready ? view.display.startupSpanS : null;

  // Until the first view, `general` and the density are the cached ones: the
  // first frame is not drawn in a theme the user did not choose.

  /// Theme, language, time zone.
  late final ValueListenable<GeneralSettings> general = _slice(
    (s) => s.ready ? s.view.general : _bootGeneral,
  );

  /// The interface density.
  late final ValueListenable<Density> density = _slice(
    (s) => s.ready
        ? s.view.display.density
        : boot?.density ?? s.view.display.density,
  );

  /// Waveform and spectrogram display.
  late final ValueListenable<DisplaySettings> display = _slice(
    (s) => s.view.display,
  );

  /// Overrides of single channels, by the rows' channel keys.
  late final ValueListenable<ChannelOverrides> channelOverrides = _slice(
    (s) => channelOverridesOf(s.view.channelPrefs),
  );

  /// The map's base, layers and mode.
  late final ValueListenable<MapSettings> map = _slice((s) => s.view.map);

  /// How a location is asked for.
  late final ValueListenable<LocateSettings> locate = _slice(
    (s) => s.view.locate,
  );

  /// The travel-time models the engine has.
  late final ValueListenable<List<VelocityModelView>> velocityModels = _slice(
    (s) => s.view.velocityModels,
  );

  /// The auto monitor's settings.
  late final ValueListenable<MonitorSettings> monitor = _slice(
    (s) => s.view.monitor,
  );

  /// History selection, picker mode, favourites.
  late final ValueListenable<StationsSettings> stations = _slice(
    (s) => s.view.stations,
  );

  /// Channels pinned on or off.
  late final ValueListenable<SubscriptionsSettings> subscriptions = _slice(
    (s) => s.view.subscriptions,
  );

  /// The time server, null for the built-in one.
  late final ValueListenable<String?> ntpServer = _slice(
    (s) => s.view.ntpServer,
  );

  /// The Discord webhooks.
  late final ValueListenable<DiscordSettings> discord = _slice(
    (s) => s.view.discord,
  );

  /// The changed hardware-keyboard shortcuts.
  late final ValueListenable<Map<String, KeyCombo>> keybindings = _slice(
    (s) => s.view.keybindings,
  );

  /// The configured sources joined with their links.
  late final ValueListenable<List<SourceRow>> sourceRows = _slice(_joined);

  /// Whether the enabled sources differ from the ones last applied.
  late final ValueListenable<bool> needsApply = _slice(
    (s) => s.view.needsApply,
  );

  /// The archives history can fetch from.
  late final ValueListenable<List<HistorySourceOption>> historySources = _slice(
    (s) => s.view.historySources,
  );

  /// The overall link, null before the first notice.
  late final ValueListenable<LinkStatus?> status = _slice((s) => s.status);

  /// The response library, null before the first summary: call [loadResponses]
  /// when a page needs it.
  late final ValueListenable<ResponsesState?> responses = _slice(
    (s) => s.responses,
  );

  /// Takes [next] unless the mirror holds a newer one.
  void receiveView(ConfigView next) {
    if (_disposed) return;
    final held = _state.view;
    if (ready && next.revision < held.revision) return;
    final merged = ready
        ? mergeView(held, next)
        : next.copyWith(workspace: null);
    if (!ready || !identical(merged, held)) {
      _replace(_state.copyWith(ready: true, view: merged));
    }
    _cache(BootCache.of(merged, old: _cached));
  }

  /// Takes a responses summary read at store [revision], unless the mirror
  /// holds a newer one. One without a revision only fills an empty mirror: it
  /// never replaces a notice.
  void receiveResponses(ResponseInventorySummary summary, int? revision) {
    if (_disposed) return;
    final held = _state.responses;
    if (held != null) {
      final last = held.revision;
      if (revision == null || (last != null && revision < last)) return;
    }
    final next = shareValue(
      held,
      ResponsesState(summary: summary, revision: revision),
    );
    if (identical(next, held)) return;
    _replace(_state.copyWith(responses: next));
  }

  /// Asks for the responses summary when no notice brought one yet.
  Future<void> loadResponses() async {
    if (_state.responses != null) return;
    await (_loadingResponses ??= _loadResponses());
    _loadingResponses = null;
  }

  Future<void> _loadResponses() async {
    try {
      final json = await _invoke('get_responses_summary', const {});
      receiveResponses(ResponseInventorySummary.fromJson(json), null);
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'get_responses_summary failed');
    }
  }

  /// Sends [command]. The reply goes into the mirror and is given back whole.
  /// Throws the engine's refusal.
  Future<ConfigView> run(ConfigCommand command) async {
    final reply = await _invoke('config_command', {'cmd': command.toJson()});
    final view = ConfigView.fromJson(reply);
    // Anything else would read as a new store's defaults.
    if (reply is Map) receiveView(view);
    return view;
  }

  /// Reads the view; [includeWorkspace] also asks for the layout document,
  /// which only the reply carries.
  Future<ConfigView> fetch({bool includeWorkspace = false}) =>
      run(ConfigCommand.get(includeWorkspace: includeWorkspace));

  /// Merges [patch] into [section].
  Future<ConfigView> set(SectionName section, JsonMap patch) =>
      run(ConfigCommand.set(section, patch));

  /// Saves the monitor wall's layout over the revision it last loaded or saved.
  /// The engine refuses when another one is stored ([isStaleRevision]); load it
  /// again then.
  Future<ConfigView> setWorkspace(JsonMap patch, {required int baseRevision}) =>
      run(
        ConfigCommand.set(
          SectionName.workspace,
          patch,
          baseRevision: baseRevision,
        ),
      );

  /// Keeps [layout] for the next start's first frame.
  void cacheWorkspace(JsonMap layout) =>
      _cache((_cached ?? BootCache.of(view)).copyWith(workspace: layout));

  /// Empties the engine's caches.
  Future<ConfigView> clearCaches() => run(const ConfigCommand.clearCaches());

  /// Saves a source; it connects at the next [applySources].
  Future<ConfigView> upsertSource(DataSourceConfig source) =>
      run(ConfigCommand.sourceUpsert(source));

  /// Removes a source.
  Future<ConfigView> removeSource(String id) =>
      run(ConfigCommand.sourceRemove(id));

  /// Moves a source before [before]; null moves it last.
  Future<ConfigView> moveSource(String id, {required String? before}) =>
      run(ConfigCommand.sourceMove(id, before: before));

  /// Connects every enabled source.
  Future<ConfigView> applySources() => run(const ConfigCommand.sourcesApply());

  /// Connects one source; the settings stay.
  Future<ConfigView> connectSource(String id) =>
      run(ConfigCommand.sourceConnect(id));

  /// Disconnects one source; the settings stay.
  Future<ConfigView> disconnectSource(String id) =>
      run(ConfigCommand.sourceDisconnect(id));

  /// Connects every source; the settings stay.
  Future<ConfigView> connectAllSources() =>
      run(const ConfigCommand.sourcesConnectAll());

  /// Disconnects every source; the settings stay.
  Future<ConfigView> disconnectAllSources() =>
      run(const ConfigCommand.sourcesDisconnectAll());

  /// Fetches a source's station metadata again.
  Future<ConfigView> refreshSourceFdsn(String id) =>
      run(ConfigCommand.sourceRefreshFdsn(id));

  /// Posts a test message to the stored webhook at [index]. Answers once
  /// Discord did, up to 90 s later.
  Future<ConfigView> testDiscord(int index) =>
      run(ConfigCommand.discordTestStored(index));

  /// Posts a test message to a URL that need not be saved.
  Future<ConfigView> testDiscordUrl(String url) =>
      run(ConfigCommand.discordTestUrl(url));

  /// Changes `general`, for every window.
  Future<void> updateGeneral(
    GeneralSettings Function(GeneralSettings current) change,
  ) => _send(
    SectionName.general,
    changedFields(view.general.toJson(), change(view.general).toJson()),
  );

  /// Changes `map`.
  Future<void> updateMap(MapSettings Function(MapSettings current) change) =>
      _send(
        SectionName.map,
        changedFields(view.map.toJson(), change(view.map).toJson()),
      );

  /// Changes `locate`.
  Future<void> updateLocate(
    LocateSettings Function(LocateSettings current) change,
  ) => _send(
    SectionName.locate,
    changedFields(view.locate.toJson(), change(view.locate).toJson()),
  );

  /// Changes `display`, brought into range.
  Future<void> updateDisplay(
    DisplaySettings Function(DisplaySettings current) change,
  ) => _send(
    SectionName.display,
    displayPatch(view.display, change(view.display)),
  );

  /// Changes `stations`: the history selection, the picker's mode, favourites.
  Future<void> updateStations(
    StationsSettings Function(StationsSettings current) change,
  ) => _send(
    SectionName.stations,
    changedFields(view.stations.toJson(), change(view.stations).toJson()),
  );

  /// Changes the shortcuts, by binding id. The store keeps the whole map each
  /// time, so one that is left out is back to its own keys.
  Future<void> updateKeybindings(
    Map<String, KeyCombo> Function(Map<String, KeyCombo> current) change,
  ) {
    final next = change(view.keybindings);
    return _send(
      SectionName.keybindings,
      mapEquals(next, view.keybindings)
          ? null
          : {
              'overrides': {
                for (final MapEntry(key: id, value: combo) in next.entries)
                  id: combo.toJson(),
              },
            },
    );
  }

  /// Changes one channel's overrides; an argument left out keeps what is set.
  Future<void> updateChannel(
    String nslc, {
    Change<SpectroDbRange>? spectroDb,
    Change<double>? spectroWindowS,
  }) async {
    final command = channelPrefsCommand(
      view,
      nslc,
      spectroDb: spectroDb,
      spectroWindowS: spectroWindowS,
    );
    if (command != null) await _settle('channel_prefs', command);
  }

  /// Clears every channel's overrides.
  Future<void> clearChannelOverrides() => Future.wait([
    for (final nslc in view.channelPrefs.keys)
      _settle(
        'channel_prefs',
        ConfigCommand.channelPrefsSet(
          nslc,
          spectroDb: const Change.clear(),
          spectroWindowS: const Change.clear(),
        ),
      ),
  ]);

  @override
  void dispose() {
    _disposed = true;
    unawaited(_subscription.cancel());
    for (final slice in _slices) {
      slice.dispose();
    }
    super.dispose();
  }

  Future<void> _send(SectionName section, JsonMap? patch) async {
    if (patch != null) {
      await _settle(section.wire, ConfigCommand.set(section, patch));
    }
  }

  Future<void> _settle(String what, ConfigCommand command) async {
    try {
      await run(command);
    } catch (error, stackTrace) {
      // The page keeps drawing what the engine holds, which is the truth.
      Log.handle(error, stackTrace, '$what settings were refused');
    }
  }

  void _receive(EngineNotice raw) {
    switch (raw.type) {
      case 'config' || 'responses' || 'sources' || 'status':
        break;
      default:
        return;
    }
    switch (Notice.parse(raw)) {
      case ConfigNotice(:final config):
        receiveView(config);
      case ResponsesNotice(:final summary, :final revision):
        receiveResponses(summary, revision);
      case SourcesNotice(:final sources):
        final statuses = shareList(_state.statuses, sources);
        if (!identical(statuses, _state.statuses)) {
          _replace(_state.copyWith(statuses: statuses));
        }
      case StatusNotice(:final source, :final phase, :final detail):
        final status = LinkStatus(source: source, phase: phase, detail: detail);
        if (status != _state.status) _replace(_state.copyWith(status: status));
      case _:
    }
  }

  Slice<ConfigState, T> _slice<T>(T Function(ConfigState state) select) {
    final slice = Slice<ConfigState, T>(() => _state, select);
    _slices.add(slice);
    return slice;
  }

  void _replace(ConfigState next) {
    final before = _state;
    // Asked before the state is replaced: the joined rows are cached, and a
    // section is compared by what it was.
    final changed = [
      for (final slice in _slices)
        if (slice.changed(before, next)) slice,
    ];
    _state = next;
    for (final slice in changed) {
      slice.tell();
    }
    notifyListeners();
  }

  /// The joined rows of [state], the same list while its two parts are.
  List<SourceRow> _joined(ConfigState state) {
    final held = _rowsOf;
    final sources = state.view.sources;
    final statuses = state.statuses;
    if (held == null ||
        !identical(held.$1, sources) ||
        !identical(held.$2, statuses)) {
      _rowsOf = (sources, statuses);
      _rows = shareList(_rows, sourceRowsOf(sources, statuses));
    }
    return _rows;
  }

  /// Writes [next] when it is not what the storage already holds. A view comes
  /// with every change of any setting; the look seldom changes with it.
  void _cache(BootCache next) {
    if (next == _cached) return;
    _cached = next;
    try {
      _storage?.write(jsonEncode(next.toJson()));
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'boot cache was not written');
    }
  }
}
