/// The engine's settings as every window sees them.
///
/// The engine owns the store; this is a mirror. A patch the page sends is
/// merged shallowly into its section and validated there.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/discord.dart';
import 'package:quakeneko_pocket/core/engine/model/intensity.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/spectro.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'config.freezed.dart';

/// A section of the settings store.
enum SectionName implements WireEnum {
  /// Language, time zone, theme.
  general('general'),

  /// The NTP server.
  time('time'),

  /// The configured sources.
  sources('sources'),

  /// Channels pinned on and off.
  subscriptions('subscriptions'),

  /// History selection and favourites.
  stations('stations'),

  /// The auto monitor.
  monitor('monitor'),

  /// The velocity model.
  locate('locate'),

  /// Waveform and spectrogram display.
  display('display'),

  /// Per-channel overrides.
  channelPrefs('channel_prefs'),

  /// The map.
  map('map'),

  /// Key bindings.
  keybindings('keybindings'),

  /// The main window's layout.
  workspace('workspace'),

  /// Window geometry. Desktop only.
  window('window'),

  /// Instrument responses.
  responses('responses'),

  /// Discord webhooks. Never in an archive.
  discord('discord');

  const SectionName(this.wire);

  @override
  final String wire;

  /// Whether `set` may change it. The others have their own commands.
  bool get settable => switch (this) {
    general ||
    time ||
    stations ||
    locate ||
    display ||
    map ||
    keybindings ||
    workspace ||
    discord => true,
    _ => false,
  };
}

/// The code a refused compare-and-set starts its error with.
const String staleRevision = 'stale_revision';

/// Whether [error] is a `set` refused because the section changed meanwhile.
///
/// The engine's message starts with [staleRevision]; an exception's text has
/// its own name before that, so this looks for the code anywhere.
bool isStaleRevision(Object error) => '$error'.contains(staleRevision);

/// The interface language.
enum LocaleSetting implements WireEnum {
  /// Traditional Chinese. The default.
  zhTw('zh-TW'),

  /// Simplified Chinese.
  zhCn('zh-CN'),

  /// English.
  en('en'),

  /// Japanese.
  ja('ja'),

  /// Korean.
  ko('ko');

  const LocaleSetting(this.wire);

  @override
  final String wire;
}

/// The clock times are shown in.
enum TimezoneSetting implements WireEnum {
  /// UTC+8. The default.
  taipei('taipei', 28800),

  /// UTC.
  utc('utc', 0);

  const TimezoneSetting(this.wire, this.offsetSeconds);

  @override
  final String wire;

  /// Seconds east of UTC; neither zone has daylight saving.
  final int offsetSeconds;
}

/// The interface theme.
enum ThemeSetting implements WireEnum {
  /// The system's.
  system('system'),

  /// Light.
  light('light'),

  /// Dark. The default.
  dark('dark');

  const ThemeSetting(this.wire);

  @override
  final String wire;
}

/// Appearance and shell behaviour.
@wireModel
abstract class GeneralSettings with _$GeneralSettings {
  /// [hardwareAcceleration] and [runInBackground] are the desktop shell's.
  const factory GeneralSettings({
    @Default(LocaleSetting.zhTw) LocaleSetting locale,
    @Default(TimezoneSetting.taipei) TimezoneSetting timezone,
    @Default(ThemeSetting.dark) ThemeSetting theme,
    @Default(true) bool runInBackground,
    @Default(true) bool hardwareAcceleration,
  }) = _GeneralSettings;

  const GeneralSettings._();

  /// Reads the section.
  factory GeneralSettings.fromJson(Object? json) {
    const fallback = GeneralSettings();
    final wire = Wire(json);
    return GeneralSettings(
      locale: wire.choice('locale', LocaleSetting.values, fallback.locale),
      timezone: wire.choice(
        'timezone',
        TimezoneSetting.values,
        fallback.timezone,
      ),
      theme: wire.choice('theme', ThemeSetting.values, fallback.theme),
      runInBackground: wire.flag('run_in_background', fallback.runInBackground),
      hardwareAcceleration: wire.flag(
        'hardware_acceleration',
        fallback.hardwareAcceleration,
      ),
    );
  }

  /// The whole section.
  JsonMap toJson() => {
    'locale': locale.wire,
    'timezone': timezone.wire,
    'theme': theme.wire,
    'run_in_background': runInBackground,
    'hardware_acceleration': hardwareAcceleration,
  };
}

/// The interface density. The order is the settings' own.
enum Density implements WireEnum {
  /// The default.
  compact('compact'),

  /// Standard.
  standard('standard'),

  /// Spacious.
  spacious('spacious');

  const Density(this.wire);

  @override
  final String wire;
}

/// Whose picks the waves show.
enum PickDisplay implements WireEnum {
  /// The current event's.
  current('current'),

  /// Every pick. The default.
  all('all');

  const PickDisplay(this.wire);

  @override
  final String wire;
}

/// Waveform and spectrogram display.
@wireModel
abstract class DisplaySettings with _$DisplaySettings {
  /// [rowHeightPx] is null when the rows fit the view. [startupSpanS] is the
  /// live span the app opens with.
  const factory DisplaySettings({
    @Default(Density.compact) Density density,
    @Default(PickDisplay.all) PickDisplay pickDisplay,
    int? rowHeightPx,
    @Default(600) double startupSpanS,
    @Default(SpectroPalette.inferno) SpectroPalette spectroPalette,
    @Default(SpectroDbRange()) SpectroDbRange spectroDb,
    @Default(defaultSpectroWindowS) double spectroWindowS,
  }) = _DisplaySettings;

  const DisplaySettings._();

  /// Reads the section.
  factory DisplaySettings.fromJson(Object? json) {
    const fallback = DisplaySettings();
    final wire = Wire(json);
    return DisplaySettings(
      density: wire.choice('density', Density.values, fallback.density),
      pickDisplay: wire.choice(
        'pick_display',
        PickDisplay.values,
        fallback.pickDisplay,
      ),
      rowHeightPx: wire.integerOrNull('row_height_px'),
      startupSpanS: wire.number('startup_span_s', fallback.startupSpanS),
      spectroPalette: wire.choice(
        'spectro_palette',
        SpectroPalette.values,
        fallback.spectroPalette,
      ),
      spectroDb: SpectroDbRange.fromJson(wire['spectro_db']),
      spectroWindowS: normalizeSpectroWindowS(
        wire.numberOrNull('spectro_window_s'),
      ),
    );
  }

  /// The whole section.
  JsonMap toJson() => {
    'density': density.wire,
    'pick_display': pickDisplay.wire,
    'row_height_px': rowHeightPx,
    'startup_span_s': startupSpanS,
    'spectro_palette': spectroPalette.wire,
    'spectro_db': spectroDb.toJson(),
    'spectro_window_s': spectroWindowS,
  };
}

/// One channel's overrides of the display settings; null keeps the global one.
@wireModel
abstract class ChannelPrefs with _$ChannelPrefs {
  /// The spectrogram's range and window.
  const factory ChannelPrefs({
    SpectroDbRange? spectroDb,
    double? spectroWindowS,
  }) = _ChannelPrefs;

  /// Reads one channel's overrides.
  factory ChannelPrefs.fromJson(Object? json) {
    final wire = Wire(json);
    return ChannelPrefs(
      spectroDb: wire.object('spectro_db', SpectroDbRange.fromJson),
      spectroWindowS: wire.numberOrNull('spectro_window_s'),
    );
  }
}

/// What the map shows.
enum MapMode implements WireEnum {
  /// Stations, events and the location. The default.
  locate('locate'),

  /// Seismic intensity.
  intensity('intensity');

  const MapMode(this.wire);

  @override
  final String wire;
}

/// The base map.
enum MapBase implements WireEnum {
  /// Standard. The default.
  standard('standard'),

  /// Terrain.
  terrain('terrain'),

  /// Streets.
  streets('streets');

  const MapBase(this.wire);

  @override
  final String wire;
}

/// The base map, its layers and the map mode.
@wireModel
abstract class MapSettings with _$MapSettings {
  /// Every layer is on in a new store.
  const factory MapSettings({
    @Default(MapBase.standard) MapBase base,
    @Default(true) bool showCatalog,
    @Default(true) bool showLabels,
    @Default(true) bool showCircles,
    @Default(MapMode.locate) MapMode mode,
    @Default(IntensityScaleId.cwa) IntensityScaleId intensityScale,
  }) = _MapSettings;

  const MapSettings._();

  /// Reads the section.
  factory MapSettings.fromJson(Object? json) {
    const fallback = MapSettings();
    final wire = Wire(json);
    return MapSettings(
      base: wire.choice('base', MapBase.values, fallback.base),
      showCatalog: wire.flag('show_catalog', fallback.showCatalog),
      showLabels: wire.flag('show_labels', fallback.showLabels),
      showCircles: wire.flag('show_circles', fallback.showCircles),
      mode: wire.choice('mode', MapMode.values, fallback.mode),
      intensityScale: wire.choice(
        'intensity_scale',
        IntensityScaleId.values,
        fallback.intensityScale,
      ),
    );
  }

  /// The whole section.
  JsonMap toJson() => {
    'base': base.wire,
    'show_catalog': showCatalog,
    'show_labels': showLabels,
    'show_circles': showCircles,
    'mode': mode.wire,
    'intensity_scale': intensityScale.wire,
  };
}

/// How the station picker lists stations.
enum PickerMode implements WireEnum {
  /// On the map. The default.
  map('map'),

  /// As a list.
  list('list');

  const PickerMode(this.wire);

  @override
  final String wire;
}

/// History selection, picker mode and favourites.
@wireModel
abstract class StationsSettings with _$StationsSettings {
  /// [historySelection] and [favourites] are the store's keys.
  const factory StationsSettings({
    @Default(<String>[]) List<String> historySelection,
    @Default(PickerMode.map) PickerMode pickerMode,
    @Default(<String>[]) List<String> favourites,
  }) = _StationsSettings;

  const StationsSettings._();

  /// Reads the section.
  factory StationsSettings.fromJson(Object? json) {
    final wire = Wire(json);
    return StationsSettings(
      historySelection: wire.texts('history_selection'),
      pickerMode: wire.choice('picker_mode', PickerMode.values, PickerMode.map),
      favourites: wire.texts('favourites'),
    );
  }

  /// The whole section.
  JsonMap toJson() => {
    'history_selection': historySelection,
    'picker_mode': pickerMode.wire,
    'favourites': favourites,
  };
}

/// Channels the user pinned on or off, over the sources' own filters.
@wireModel
abstract class SubscriptionsSettings with _$SubscriptionsSettings {
  /// Both are NSLC keys.
  const factory SubscriptionsSettings({
    @Default(<String>[]) List<String> pinned,
    @Default(<String>[]) List<String> unpinned,
  }) = _SubscriptionsSettings;

  /// Reads the section.
  factory SubscriptionsSettings.fromJson(Object? json) {
    final wire = Wire(json);
    return SubscriptionsSettings(
      pinned: wire.texts('pinned'),
      unpinned: wire.texts('unpinned'),
    );
  }
}

/// How a location is asked for.
@wireModel
abstract class LocateSettings with _$LocateSettings {
  /// [model] is a [VelocityModelView] id.
  const factory LocateSettings({
    @Default('taiwan_h14_1d') String model,
    @Default(true) bool stationTerms,
  }) = _LocateSettings;

  const LocateSettings._();

  /// Reads the section.
  factory LocateSettings.fromJson(Object? json) {
    const fallback = LocateSettings();
    final wire = Wire(json);
    return LocateSettings(
      model: wire.text('model', fallback.model),
      stationTerms: wire.flag('station_terms', fallback.stationTerms),
    );
  }

  /// The whole section.
  JsonMap toJson() => {'model': model, 'station_terms': stationTerms};
}

/// How wide a velocity model applies.
enum VelocityModelScope implements WireEnum {
  /// Worldwide. Tried beside the chosen model, never chosen.
  global('global'),

  /// One region.
  regional('regional'),

  /// Anywhere, roughly. Also what an unknown scope reads as.
  generic('generic');

  const VelocityModelScope(this.wire);

  @override
  final String wire;
}

/// What a velocity model is made of.
enum VelocityModelKind implements WireEnum {
  /// Flat layers. Also what an unknown kind reads as.
  layers('layers'),

  /// A travel-time table.
  table('table'),

  /// A 3-D grid; its station tables are built in the background.
  grid3d('grid3d'),

  /// Teleseismic depth phases, never located in.
  depthPhaseTable('depth_phase_table');

  const VelocityModelKind(this.wire);

  @override
  final String wire;
}

/// One model of the engine's travel-time catalogue.
@wireModel
abstract class VelocityModelView with _$VelocityModelView {
  /// [id] is what the locate settings store. An origin located in the model
  /// reports [name] as its `velocityModel`. [region] is `taiwan`, `japan`, …,
  /// `global` or `generic`. [locatable]: a location can be asked for it.
  /// [stationTerms]: it has station terms to add.
  const factory VelocityModelView({
    required String id,
    required String name,
    required VelocityModelScope scope,
    required String region,
    required VelocityModelKind kind,
    required bool locatable,
    required bool stationTerms,
  }) = _VelocityModelView;

  /// Reads one model.
  factory VelocityModelView.fromJson(Object? json) {
    final wire = Wire(json);
    return VelocityModelView(
      id: wire.text('id'),
      name: wire.text('name'),
      scope: wire.choice(
        'scope',
        VelocityModelScope.values,
        VelocityModelScope.generic,
      ),
      region: wire.text('region'),
      kind: wire.choice(
        'kind',
        VelocityModelKind.values,
        VelocityModelKind.layers,
      ),
      locatable: wire.flag('locatable'),
      stationTerms: wire.flag('station_terms'),
    );
  }
}

/// A key and its modifiers, for a hardware keyboard.
@wireModel
abstract class KeyCombo with _$KeyCombo {
  /// [mod] is ⌘ or Ctrl. [anyShift]: an unmodified letter matches even with
  /// Shift or Caps Lock held; the built-in single-letter keys set it.
  const factory KeyCombo({
    required String key,
    @Default(false) bool mod,
    @Default(false) bool shift,
    @Default(false) bool alt,
    @Default(false) bool anyShift,
  }) = _KeyCombo;

  const KeyCombo._();

  /// Reads one combination.
  factory KeyCombo.fromJson(Object? json) {
    final wire = Wire(json);
    return KeyCombo(
      key: wire.text('key'),
      mod: wire.flag('mod'),
      shift: wire.flag('shift'),
      alt: wire.flag('alt'),
      anyShift: wire.flag('any_shift'),
    );
  }

  /// The object the store keeps; a modifier that is off is left out.
  JsonMap toJson() => {
    'key': key,
    if (mod) 'mod': true,
    if (shift) 'shift': true,
    if (alt) 'alt': true,
    if (anyShift) 'any_shift': true,
  };
}

/// Whether [json] is a combination. The engine keeps a shortcut as it is given,
/// and one with a modifier that says neither yes nor no is not read as another.
bool _isCombo(Object? json) =>
    json is Map &&
    json['key'] is String &&
    ['mod', 'shift', 'alt'].every((name) => json[name] is bool?);

/// The monitor ranges the engine accepts, `(min, max)`.
@wireModel
abstract class MonitorLimits with _$MonitorLimits {
  /// The validators of the monitor's form read these.
  const factory MonitorLimits({
    @Default((1, 600)) (double, double) stepS,
    @Default((30, 3600)) (double, double) windowS,
    @Default((-5, 10)) (double, double) notifyMagnitude,
  }) = _MonitorLimits;

  /// Reads the ranges.
  factory MonitorLimits.fromJson(Object? json) {
    const fallback = MonitorLimits();
    final wire = Wire(json);
    return MonitorLimits(
      stepS: rangeOf(wire['step_s'], fallback.stepS),
      windowS: rangeOf(wire['window_s'], fallback.windowS),
      notifyMagnitude: rangeOf(
        wire['notify_magnitude'],
        fallback.notifyMagnitude,
      ),
    );
  }
}

/// The ranges the engine accepts.
@wireModel
abstract class ConfigLimits with _$ConfigLimits {
  /// One set per section that has any.
  const factory ConfigLimits({
    @Default(MonitorLimits()) MonitorLimits monitor,
    @Default(DiscordLimits()) DiscordLimits discord,
  }) = _ConfigLimits;

  /// Reads the limits.
  factory ConfigLimits.fromJson(Object? json) {
    final wire = Wire(json);
    return ConfigLimits(
      monitor: MonitorLimits.fromJson(wire['monitor']),
      discord: DiscordLimits.fromJson(wire['discord']),
    );
  }
}

/// What every window sees of the settings.
@wireModel
abstract class ConfigView with _$ConfigView {
  /// [revision] is the store's; a mirror drops an older view.
  /// [sectionRevisions] says which sections changed. [readOnlySections] were
  /// written by a newer build: shown with defaults, never written.
  /// [ntpServer] is null for the built-in one. [sources] are in priority
  /// order, [builtinIds] the ones that cannot be deleted. [needsApply]: the
  /// enabled sources differ from the ones last applied. [channelPrefs] is
  /// keyed by [storedNslcKey] form. [workspace] is the raw layout document,
  /// only in the reply to a `get` that asked for it.
  const factory ConfigView({
    @Default(0) int revision,
    @Default(<SectionName, int>{}) Map<SectionName, int> sectionRevisions,
    @Default(<SectionName>[]) List<SectionName> readOnlySections,
    @Default(GeneralSettings()) GeneralSettings general,
    String? ntpServer,
    @Default(builtinSources) List<DataSourceConfig> sources,
    @Default(_builtinIds) List<String> builtinIds,
    @Default(false) bool needsApply,
    @Default(_builtinHistorySources) List<HistorySourceOption> historySources,
    @Default(SubscriptionsSettings()) SubscriptionsSettings subscriptions,
    @Default(StationsSettings()) StationsSettings stations,
    @Default(MonitorSettings()) MonitorSettings monitor,
    @Default(LocateSettings()) LocateSettings locate,
    @Default(bundledVelocityModels) List<VelocityModelView> velocityModels,
    @Default(DisplaySettings()) DisplaySettings display,
    @Default(<String, ChannelPrefs>{}) Map<String, ChannelPrefs> channelPrefs,
    @Default(MapSettings()) MapSettings map,
    @Default(<String, KeyCombo>{}) Map<String, KeyCombo> keybindings,
    @Default(DiscordSettings()) DiscordSettings discord,
    JsonMap? workspace,
    @Default(ConfigLimits()) ConfigLimits limits,
  }) = _ConfigView;

  const ConfigView._();

  /// Reads one view. A section that is missing is a new store's.
  factory ConfigView.fromJson(Object? json) {
    const fallback = ConfigView();
    final wire = Wire(json);
    final revisions = jsonMapOrNull(wire['section_revisions']) ?? const {};
    final channels = jsonMapOrNull(wire['channel_prefs']) ?? const {};
    final overrides =
        jsonMapOrNull(Wire(wire['keybindings'])['overrides']) ?? const {};
    return ConfigView(
      revision: wire.integer('revision'),
      sectionRevisions: Map.unmodifiable({
        for (final section in SectionName.values)
          section: ?intOrNull(revisions[section.wire]),
      }),
      readOnlySections: List.unmodifiable([
        for (final name in wire.texts('read_only_sections'))
          ?wireEnumOrNull(SectionName.values, name),
      ]),
      general: GeneralSettings.fromJson(wire['general']),
      ntpServer: Wire(wire['time']).textOrNull('ntp_server'),
      sources: wire['sources'] is List
          ? wire.objects('sources', DataSourceConfig.fromJson)
          : fallback.sources,
      builtinIds: wire['builtin_ids'] is List
          ? wire.texts('builtin_ids')
          : fallback.builtinIds,
      needsApply: wire.flag('needs_apply'),
      historySources: wire['history_sources'] is List
          ? wire.objects('history_sources', HistorySourceOption.fromJson)
          : fallback.historySources,
      subscriptions: SubscriptionsSettings.fromJson(wire['subscriptions']),
      stations: StationsSettings.fromJson(wire['stations']),
      monitor: MonitorSettings.fromJson(wire['monitor']),
      locate: LocateSettings.fromJson(wire['locate']),
      velocityModels: wire['velocity_models'] is List
          ? wire.objects('velocity_models', VelocityModelView.fromJson)
          : fallback.velocityModels,
      display: DisplaySettings.fromJson(wire['display']),
      channelPrefs: Map.unmodifiable({
        for (final entry in channels.entries)
          entry.key: ChannelPrefs.fromJson(entry.value),
      }),
      map: MapSettings.fromJson(wire['map']),
      keybindings: Map.unmodifiable({
        for (final entry in overrides.entries)
          if (_isCombo(entry.value)) entry.key: KeyCombo.fromJson(entry.value),
      }),
      discord: DiscordSettings.fromJson(wire['discord']),
      workspace: jsonMapOrNull(wire['workspace']),
      limits: ConfigLimits.fromJson(wire['limits']),
    );
  }

  /// The revision of [section], 0 before it was ever stored.
  int revisionOf(SectionName section) => sectionRevisions[section] ?? 0;
}

const List<String> _builtinIds = ['earthscope-tw', 'exptech-studio'];

/// What [historySourcesOf] gives for [builtinSources]; a test compares them.
const List<HistorySourceOption> _builtinHistorySources = [
  HistorySourceOption(
    id: 'earthscope-tw-fdsn',
    name: 'EarthScope (FDSN)',
    protocol: SourceProtocol.fdsn,
    endpoint: 'https://service.earthscope.org',
    filter: 'TW.*.*.BH?, IU.TATO.00.BH?',
  ),
  HistorySourceOption(
    id: 'exptech-studio-fdsn',
    name: 'ExpTech Studio (FDSN)',
    protocol: SourceProtocol.fdsn,
    endpoint: 'https://fdsn.exptech.dev',
    filter:
        'ET.*.*.*, TW.*.*.BH?, IU.TATO.00.BH?, IU.MAJO.00.BH?, '
        'IU.GUMO.00.BH?, IU.INCN.00.BH?',
  ),
];

/// The bundled travel-time catalogue as the engine lists it. The engine owns
/// it; the first frame and tests use this copy.
const List<VelocityModelView> bundledVelocityModels = [
  VelocityModelView(
    id: 'iasp91',
    name: 'IASP91',
    scope: VelocityModelScope.global,
    region: 'global',
    kind: VelocityModelKind.table,
    locatable: false,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'ak135',
    name: 'AK135',
    scope: VelocityModelScope.global,
    region: 'global',
    kind: VelocityModelKind.table,
    locatable: false,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'ak135_depth_phases',
    name: 'AK135 depth phases',
    scope: VelocityModelScope.global,
    region: 'global',
    kind: VelocityModelKind.depthPhaseTable,
    locatable: false,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'taiwan_1d',
    name: 'Taiwan 1-D',
    scope: VelocityModelScope.regional,
    region: 'taiwan',
    kind: VelocityModelKind.layers,
    locatable: true,
    stationTerms: true,
  ),
  VelocityModelView(
    id: 'taiwan_h14_1d',
    name: 'Taiwan H14 1-D',
    scope: VelocityModelScope.regional,
    region: 'taiwan',
    kind: VelocityModelKind.layers,
    locatable: true,
    stationTerms: true,
  ),
  VelocityModelView(
    id: 'tw_ps_h14',
    name: 'TW-PS-H14 3-D',
    scope: VelocityModelScope.regional,
    region: 'taiwan',
    kind: VelocityModelKind.grid3d,
    locatable: true,
    stationTerms: true,
  ),
  VelocityModelView(
    id: 'jma2001',
    name: 'JMA2001',
    scope: VelocityModelScope.regional,
    region: 'japan',
    kind: VelocityModelKind.table,
    locatable: true,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'jma2020a',
    name: 'JMA2020A',
    scope: VelocityModelScope.regional,
    region: 'japan',
    kind: VelocityModelKind.table,
    locatable: true,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'jma2020b',
    name: 'JMA2020B',
    scope: VelocityModelScope.regional,
    region: 'japan',
    kind: VelocityModelKind.table,
    locatable: true,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'jma2020c',
    name: 'JMA2020C',
    scope: VelocityModelScope.regional,
    region: 'japan',
    kind: VelocityModelKind.table,
    locatable: true,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'neic_wus',
    name: 'NEIC WUS',
    scope: VelocityModelScope.regional,
    region: 'usa',
    kind: VelocityModelKind.table,
    locatable: true,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'neic_cus',
    name: 'NEIC CUS',
    scope: VelocityModelScope.regional,
    region: 'usa',
    kind: VelocityModelKind.table,
    locatable: true,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'neic_ogs',
    name: 'NEIC OGS',
    scope: VelocityModelScope.regional,
    region: 'usa',
    kind: VelocityModelKind.table,
    locatable: true,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'scsn_hk',
    name: 'SCSN Hadley-Kanamori',
    scope: VelocityModelScope.regional,
    region: 'usa',
    kind: VelocityModelKind.layers,
    locatable: true,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'neic_cia',
    name: 'NEIC CIA',
    scope: VelocityModelScope.regional,
    region: 'italy',
    kind: VelocityModelKind.table,
    locatable: true,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'ncs_india',
    name: 'NCS India',
    scope: VelocityModelScope.regional,
    region: 'india',
    kind: VelocityModelKind.layers,
    locatable: true,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'ncs_delhi',
    name: 'NCS Delhi',
    scope: VelocityModelScope.regional,
    region: 'india',
    kind: VelocityModelKind.layers,
    locatable: true,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'ncs_chamoli',
    name: 'NCS Chamoli',
    scope: VelocityModelScope.regional,
    region: 'india',
    kind: VelocityModelKind.layers,
    locatable: true,
    stationTerms: false,
  ),
  VelocityModelView(
    id: 'swarm_default',
    name: 'Swarm default',
    scope: VelocityModelScope.generic,
    region: 'generic',
    kind: VelocityModelKind.layers,
    locatable: true,
    stationTerms: false,
  ),
];
