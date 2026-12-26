/// Waveform sources: the configured list, their live state, and the helpers
/// that edit a draft of one. The engine owns the list.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'sources.freezed.dart';

/// How a source is reached.
enum SourceProtocol implements WireEnum {
  /// SeedLink. Also what an unknown protocol reads as, as on the desktop.
  seedlink('seedlink', 'SeedLink'),

  /// FDSN web services.
  fdsn('fdsn', 'FDSN'),

  /// Winston Wave Server.
  winston('winston', 'Winston'),

  /// Earthworm WaveServerV.
  earthworm('earthworm', 'Earthworm');

  const SourceProtocol(this.wire, this.label);

  @override
  final String wire;

  /// The protocol's own name; the same in every language.
  final String label;
}

/// State of a link.
enum LinkPhase implements WireEnum {
  /// Before the first `status` notice.
  starting('starting'),

  /// Opening.
  connecting('connecting'),

  /// Samples can arrive.
  connected('connected'),

  /// Dropped, trying again.
  reconnecting('reconnecting'),

  /// Failed; the detail has the text.
  error('error'),

  /// Not connected. Also what an unknown phase reads as: never claim a link
  /// that may not be there.
  disconnected('disconnected');

  const LinkPhase(this.wire);

  @override
  final String wire;

  /// The phase spelled [raw].
  static LinkPhase parse(Object? raw) => wireEnum(values, raw, disconnected);
}

/// One configured source.
@wireModel
abstract class DataSourceConfig with _$DataSourceConfig {
  /// [endpoint] is `host:port`, or a base URL for FDSN. [fdsn] is the paired
  /// FDSN base URL for station metadata and backfill. [discoverTaiwan] falls
  /// back to the Taiwan streams. [filter] is a comma- or space-separated NSLC
  /// wildcard list. [pollSecs] is for the polled protocols. [streams] are
  /// NSLC strings the store keeps for a source that lists them.
  const factory DataSourceConfig({
    required String id,
    required String name,
    @Default(SourceProtocol.seedlink) SourceProtocol protocol,
    @Default(true) bool enabled,
    @Default(true) bool autoConnect,
    required String endpoint,
    @Default('') String fdsn,
    @Default(false) bool discoverTaiwan,
    @Default('') String filter,
    @Default(10) int pollSecs,
    @Default(true) bool useSeedlink,
    @Default(false) bool useFdsn,
    @Default(<String>[]) List<String> streams,
  }) = _DataSourceConfig;

  const DataSourceConfig._();

  /// Reads a stored source as it is; [normalizeSource] is for user input.
  factory DataSourceConfig.fromJson(Object? json) {
    final wire = Wire(json);
    final protocol = wire.choice(
      'protocol',
      SourceProtocol.values,
      SourceProtocol.seedlink,
    );
    final fdsn = wire.text('fdsn');
    return DataSourceConfig(
      id: wire.text('id'),
      name: wire.text('name'),
      protocol: protocol,
      enabled: wire.flag('enabled', true),
      autoConnect: wire.flag('auto_connect', true),
      endpoint: wire.text('endpoint'),
      fdsn: fdsn,
      discoverTaiwan: wire.flag('discover_taiwan'),
      filter: wire.text('filter'),
      pollSecs: wire.integer('poll_secs', 10),
      useSeedlink: wire.flag(
        'use_seedlink',
        protocol == SourceProtocol.seedlink,
      ),
      useFdsn: wire.flag(
        'use_fdsn',
        protocol == SourceProtocol.fdsn || fdsn.isNotEmpty,
      ),
      streams: wire.texts('streams'),
    );
  }

  /// The object `source_upsert` and `test_source` take.
  JsonMap toJson() => {
    'id': id,
    'name': name,
    'protocol': protocol.wire,
    'enabled': enabled,
    'auto_connect': autoConnect,
    'endpoint': endpoint,
    'fdsn': fdsn,
    'discover_taiwan': discoverTaiwan,
    'filter': filter,
    'poll_secs': pollSecs,
    'use_seedlink': useSeedlink,
    'use_fdsn': useFdsn,
    'streams': streams,
  };

  /// Whether SeedLink and a paired FDSN URL can be toggled independently.
  bool get hasDualTransports =>
      protocol == SourceProtocol.seedlink && fdsn.trim().isNotEmpty;

  /// Toggles one transport of a dual-transport source without ever leaving
  /// both off: turning off the last active one flips to the other. Any other
  /// source is returned as it is.
  DataSourceConfig toggleTransport({required bool seedlink}) {
    if (!hasDualTransports) return this;
    if (seedlink) {
      return useSeedlink
          ? copyWith(useSeedlink: false, useFdsn: true)
          : copyWith(useSeedlink: true);
    }
    return useFdsn
        ? copyWith(useFdsn: false, useSeedlink: true)
        : copyWith(useFdsn: true);
  }
}

/// A source from user input, cleaned the way the engine expects it. Null when
/// there is no endpoint: that is the one field nothing can stand in for.
DataSourceConfig? normalizeSource({
  String id = '',
  String name = '',
  SourceProtocol protocol = SourceProtocol.seedlink,
  bool enabled = true,
  bool autoConnect = true,
  required String endpoint,
  String fdsn = '',
  bool discoverTaiwan = false,
  String filter = '',
  num? pollSecs,
  bool? useSeedlink,
  bool? useFdsn,
  List<String> streams = const [],
  String fallbackId = 'src-custom',
}) {
  final address = endpoint.trim();
  if (address.isEmpty) return null;
  final paired = fdsn.trim();
  final trimmedName = name.trim();
  final trimmedId = id.trim();
  var seedlinkOn = useSeedlink ?? protocol == SourceProtocol.seedlink;
  var fdsnOn = useFdsn ?? (protocol == SourceProtocol.fdsn || paired != '');
  switch (protocol) {
    case SourceProtocol.seedlink:
      if (paired.isEmpty) {
        seedlinkOn = true;
        fdsnOn = false;
      } else if (!seedlinkOn && !fdsnOn) {
        // An enabled source never has both transports off; turning the whole
        // source off is `enabled: false`.
        seedlinkOn = true;
      }
    case SourceProtocol.fdsn:
      seedlinkOn = false;
      fdsnOn = true;
    case SourceProtocol.winston:
    case SourceProtocol.earthworm:
      seedlinkOn = false;
      if (paired.isEmpty) fdsnOn = false;
  }
  final poll = pollSecs == null || !pollSecs.isFinite ? 10 : pollSecs.round();
  return DataSourceConfig(
    id: trimmedId.isEmpty ? fallbackId : trimmedId,
    name: trimmedName.isEmpty ? address : trimmedName,
    protocol: protocol,
    enabled: enabled,
    autoConnect: autoConnect,
    endpoint: address,
    fdsn: paired,
    discoverTaiwan: discoverTaiwan,
    filter: filter.trim(),
    pollSecs: poll.clamp(3, 300),
    useSeedlink: seedlinkOn,
    useFdsn: fdsnOn,
    streams: streams,
  );
}

/// Moves [fromId] to the position of [toId] within the enabled sources; the
/// disabled ones keep their places.
List<DataSourceConfig> reorderEnabledSources(
  List<DataSourceConfig> sources,
  String fromId,
  String toId,
) {
  final enabled = [
    for (final source in sources)
      if (source.enabled) source,
  ];
  final from = enabled.indexWhere((source) => source.id == fromId);
  final to = enabled.indexWhere((source) => source.id == toId);
  if (from < 0 || to < 0 || from == to) return [...sources];
  enabled.insert(to, enabled.removeAt(from));
  var cursor = 0;
  return [
    for (final source in sources) source.enabled ? enabled[cursor++] : source,
  ];
}

/// The archives history lists, as the engine derives
/// `ConfigView.history_sources`. The page reads the engine's list; this copy
/// is the default view's. Enabled sources only: polled ones as themselves,
/// SeedLink ones with FDSN on and a paired URL as `<id>-fdsn`. With nothing to
/// list, the built-in EarthScope source's FDSN.
List<HistorySourceOption> historySourcesOf(List<DataSourceConfig> sources) {
  final out = <HistorySourceOption>[];
  final seen = <String>{};
  for (final source in sources) {
    if (!source.enabled) continue;
    final paired = source.fdsn.trim();
    if (source.protocol != SourceProtocol.seedlink) {
      if (!seen.add(
        '${source.protocol.wire}|${source.endpoint}|${source.filter}',
      )) {
        continue;
      }
      out.add(
        HistorySourceOption(
          id: source.id,
          name: '${source.name} (${source.protocol.label})',
          protocol: source.protocol,
          endpoint: source.endpoint,
          filter: source.filter,
        ),
      );
    } else if (source.useFdsn && paired.isNotEmpty) {
      if (!seen.add('fdsn|$paired|${source.filter}')) continue;
      out.add(
        HistorySourceOption(
          id: '${source.id}-fdsn',
          name: '${source.name} (FDSN)',
          protocol: SourceProtocol.fdsn,
          endpoint: paired,
          filter: source.filter,
        ),
      );
    }
  }
  if (out.isEmpty) {
    out.add(
      const HistorySourceOption(
        id: 'earthscope-tw-fdsn',
        name: 'EarthScope (FDSN)',
        protocol: SourceProtocol.fdsn,
        endpoint: 'https://service.earthscope.org',
        filter: 'TW.*.*.BH?, IU.TATO.00.BH?',
      ),
    );
  }
  return List.unmodifiable(out);
}

/// One source the engine runs, from the `sources` notice.
@wireModel
abstract class SourceStatusView with _$SourceStatusView {
  /// [streams] are the subscribed NSLC keys. [availableStations] is how many
  /// stations its server advertises, 0 when it did not say.
  const factory SourceStatusView({
    required String id,
    required String name,
    required SourceProtocol protocol,
    required String endpoint,
    required LinkPhase phase,
    required String detail,
    required int channels,
    @Default(<String>[]) List<String> streams,
    @Default(0) int availableStations,
  }) = _SourceStatusView;

  /// Reads one status.
  factory SourceStatusView.fromJson(Object? json) {
    final wire = Wire(json);
    return SourceStatusView(
      id: wire.text('id'),
      name: wire.text('name'),
      protocol: wire.choice(
        'protocol',
        SourceProtocol.values,
        SourceProtocol.seedlink,
      ),
      endpoint: wire.text('endpoint'),
      phase: LinkPhase.parse(wire['phase']),
      detail: wire.text('detail'),
      channels: wire.integer('channels'),
      streams: wire.texts('streams'),
      availableStations: wire.integer('available_stations'),
    );
  }
}

/// The answer to `test_source`.
@wireModel
abstract class SourceTestResult with _$SourceTestResult {
  /// [detail] is the engine's text.
  const factory SourceTestResult({
    required bool ok,
    required SourceProtocol protocol,
    required String endpoint,
    required int channels,
    required int stations,
    required String detail,
  }) = _SourceTestResult;

  /// Reads one result.
  factory SourceTestResult.fromJson(Object? json) {
    final wire = Wire(json);
    return SourceTestResult(
      ok: wire.flag('ok'),
      protocol: wire.choice(
        'protocol',
        SourceProtocol.values,
        SourceProtocol.seedlink,
      ),
      endpoint: wire.text('endpoint'),
      channels: wire.integer('channels'),
      stations: wire.integer('stations'),
      detail: wire.text('detail'),
    );
  }
}

/// One archive history can fetch from.
@wireModel
abstract class HistorySourceOption with _$HistorySourceOption {
  /// [id] is what `fetch_history` targets name.
  const factory HistorySourceOption({
    required String id,
    required String name,
    required SourceProtocol protocol,
    required String endpoint,
    required String filter,
  }) = _HistorySourceOption;

  /// Reads one option.
  factory HistorySourceOption.fromJson(Object? json) {
    final wire = Wire(json);
    return HistorySourceOption(
      id: wire.text('id'),
      name: wire.text('name'),
      protocol: wire.choice(
        'protocol',
        SourceProtocol.values,
        SourceProtocol.seedlink,
      ),
      endpoint: wire.text('endpoint'),
      filter: wire.text('filter'),
    );
  }
}

/// A source the add dialog offers.
@wireModel
abstract class SourcePreset with _$SourcePreset {
  /// What [normalizeSource] starts from.
  const factory SourcePreset({
    required String name,
    required SourceProtocol protocol,
    required String endpoint,
    @Default('') String fdsn,
    @Default('') String filter,
    @Default(10) int pollSecs,
  }) = _SourcePreset;
}

/// The offered presets, in order.
const List<SourcePreset> sourcePresets = [
  SourcePreset(
    name: 'GEOFON (GFZ)',
    protocol: SourceProtocol.seedlink,
    endpoint: 'geofon.gfz-potsdam.de:18000',
    fdsn: 'https://geofon.gfz-potsdam.de',
    filter: 'GE.*.*.BHZ',
  ),
  SourcePreset(
    name: 'Raspberry Shake',
    protocol: SourceProtocol.seedlink,
    endpoint: 'caps.raspberryshakedata.com:18000',
    fdsn: 'https://data.raspberryshake.org',
    filter: 'AM.*.*.EHZ',
  ),
  SourcePreset(
    name: 'ETHZ / EIDA',
    protocol: SourceProtocol.seedlink,
    endpoint: 'eida.ethz.ch:18000',
    fdsn: 'https://eida.ethz.ch',
    filter: 'CH.*.*.HHZ',
  ),
  SourcePreset(
    name: 'EarthScope FDSN',
    protocol: SourceProtocol.fdsn,
    endpoint: 'https://service.earthscope.org',
    filter: 'TW.*.*.BH?, IU.TATO.00.BH?',
    pollSecs: 15,
  ),
  SourcePreset(
    name: 'GeoNet (NZ) FDSN',
    protocol: SourceProtocol.fdsn,
    endpoint: 'https://service.geonet.org.nz',
    filter: 'NZ.*.*.HHZ',
    pollSecs: 15,
  ),
  SourcePreset(
    name: 'Local SeedLink',
    protocol: SourceProtocol.seedlink,
    endpoint: '127.0.0.1:18000',
  ),
  SourcePreset(
    name: 'Local Winston (WWS)',
    protocol: SourceProtocol.winston,
    endpoint: '127.0.0.1:16022',
    pollSecs: 5,
  ),
  SourcePreset(
    name: 'Local Earthworm',
    protocol: SourceProtocol.earthworm,
    endpoint: '127.0.0.1:16022',
    pollSecs: 5,
  ),
];

/// The built-in sources of a new store. The engine owns them; the first frame
/// and tests use this copy.
const List<DataSourceConfig> builtinSources = [
  DataSourceConfig(
    id: 'earthscope-tw',
    name: 'EarthScope',
    endpoint: 'rtserve.earthscope.org:18000',
    fdsn: 'https://service.earthscope.org',
    discoverTaiwan: true,
    filter: 'TW.*.*.BH?, IU.TATO.00.BH?',
    useFdsn: true,
  ),
  DataSourceConfig(
    id: 'exptech-studio',
    name: 'ExpTech Studio',
    endpoint: 'seedlink.exptech.dev:18000',
    fdsn: 'https://fdsn.exptech.dev',
    filter:
        'ET.*.*.*, TW.*.*.BH?, IU.TATO.00.BH?, IU.MAJO.00.BH?, '
        'IU.GUMO.00.BH?, IU.INCN.00.BH?',
    useFdsn: true,
  ),
];
