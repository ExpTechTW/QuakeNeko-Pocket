/// The local drafts of Settings › Sources: the source being edited and the
/// order a drag gives. The engine owns the saved list; a draft becomes a
/// `source_upsert` or a `source_move` when it is done.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/display/secret_text.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';

final int _session = math.Random().nextInt(1 << 32);
int _sequence = 0;

/// A new source id that no other start of the app gives again, within the
/// engine's rules for one.
String nextSourceId(String prefix) {
  _sequence += 1;
  final cleaned = prefix.replaceAll(RegExp('[^A-Za-z0-9._-]'), '-');
  final slug = cleaned.substring(0, math.min(32, cleaned.length));
  return 'src-${slug.isEmpty ? 'custom' : slug}'
      '-${_session.toRadixString(36)}-$_sequence';
}

const String _seedlinkEndpoint = '127.0.0.1:18000';
const String _waveServerEndpoint = '127.0.0.1:16022';
const String _fdsnEndpoint = 'https://';

/// Where a new source of [protocol] points before the user types.
String defaultEndpoint(SourceProtocol protocol) => switch (protocol) {
  SourceProtocol.fdsn => _fdsnEndpoint,
  SourceProtocol.seedlink => _seedlinkEndpoint,
  SourceProtocol.winston || SourceProtocol.earthworm => _waveServerEndpoint,
};

/// The first draft of a new source of [protocol].
DataSourceConfig emptyDraft([
  SourceProtocol protocol = SourceProtocol.seedlink,
]) => DataSourceConfig(
  id: nextSourceId('custom'),
  name: '',
  protocol: protocol,
  endpoint: defaultEndpoint(protocol),
  pollSecs: protocol == SourceProtocol.fdsn ? 15 : 10,
  useSeedlink: protocol == SourceProtocol.seedlink,
  useFdsn: protocol == SourceProtocol.fdsn,
);

/// [draft] with another protocol: an address nobody typed goes along.
DataSourceConfig withProtocol(
  DataSourceConfig draft,
  SourceProtocol protocol,
) => draft.copyWith(
  protocol: protocol,
  endpoint: SourceProtocol.values.map(defaultEndpoint).contains(draft.endpoint)
      ? defaultEndpoint(protocol)
      : draft.endpoint,
);

/// A new, enabled source from [preset], ready to save.
DataSourceConfig presetSource(SourcePreset preset) {
  final slug = preset.name
      .toLowerCase()
      .replaceAll(RegExp('[^a-z0-9]+'), '-')
      .replaceAll(RegExp(r'^-|-$'), '');
  return DataSourceConfig(
    id: nextSourceId(slug.isEmpty ? 'preset' : slug),
    name: preset.name,
    protocol: preset.protocol,
    endpoint: preset.endpoint,
    fdsn: preset.fdsn,
    filter: preset.filter,
    pollSecs: preset.pollSecs,
    useSeedlink: preset.protocol == SourceProtocol.seedlink,
    useFdsn:
        preset.protocol == SourceProtocol.fdsn || preset.fdsn.trim().isNotEmpty,
  );
}

/// What a connection test checks: a change to any of these needs a new test.
///
/// It holds the addresses as they are, passwords included: compare it, never
/// show it.
String probeKey(DataSourceConfig source) => [
  source.protocol.wire,
  source.endpoint,
  source.fdsn,
  source.filter,
  source.discoverTaiwan ? '1' : '0',
  source.useSeedlink ? '1' : '0',
  source.useFdsn ? '1' : '0',
].join('|');

/// Whether saving [draft] must pass a connection test first: a new source,
/// changed connection parameters, or an enabled source. [originalKey] is the
/// [probeKey] of the saved source the editor opened with.
bool needsProbe(
  DataSourceConfig draft, {
  required bool isNew,
  required String? originalKey,
}) => isNew || originalKey != probeKey(draft) || draft.enabled;

/// The source to save from the editor's [draft]: normalised, with the streams
/// of the saved source of its id, since the editor has no field for them. Null
/// when the draft has no address.
DataSourceConfig? savedSource(
  DataSourceConfig draft,
  List<DataSourceConfig> saved,
) {
  final source = normalizeSource(
    id: draft.id,
    // A source without a name is called by its address, and a name is shown.
    name: draft.name.trim().isEmpty ? maskSecrets(draft.endpoint) : draft.name,
    protocol: draft.protocol,
    enabled: draft.enabled,
    autoConnect: draft.autoConnect,
    endpoint: draft.endpoint,
    fdsn: draft.fdsn,
    discoverTaiwan: draft.discoverTaiwan,
    filter: draft.filter,
    pollSecs: draft.pollSecs,
    useSeedlink: draft.useSeedlink,
    useFdsn: draft.useFdsn,
  );
  return source?.copyWith(
    streams:
        saved.where((stored) => stored.id == source.id).firstOrNull?.streams ??
        const [],
  );
}

/// The enabled sources as they are shown: in [order] from a drop until the
/// engine has answered it, with the ones it does not know after it, else as
/// saved.
List<DataSourceConfig> enabledInOrder(
  List<DataSourceConfig> sources,
  List<String>? order,
) {
  final enabled = [
    for (final source in sources)
      if (source.enabled) source,
  ];
  if (order == null) return enabled;
  final byId = {for (final source in enabled) source.id: source};
  return [
    for (final id in order) ?byId[id],
    for (final source in enabled)
      if (!order.contains(source.id)) source,
  ];
}

/// The `source_move` that gives the enabled sources [order]: [id] goes before
/// the next enabled one, or last. Null when the drag left it where it was.
({String id, String? before})? dropMove(
  List<DataSourceConfig> sources,
  List<String> order,
  String id,
) {
  final enabled = [
    for (final source in sources)
      if (source.enabled) source.id,
  ];
  final at = order.indexOf(id);
  if (at < 0 || order.join('\n') == enabled.join('\n')) return null;
  return (id: id, before: order.elementAtOrNull(at + 1));
}

/// The stations and channels [status] is subscribed to; [total] is how many
/// stations the server has, when that is more.
({int stations, int channels, int? total}) subscribedOf(
  SourceStatusView status,
) {
  final stations = {
    for (final stream in status.streams) stream.split('.').take(2).join('.'),
  }.length;
  return (
    stations: stations,
    channels: status.channels,
    total: status.availableStations > stations && stations > 0
        ? status.availableStations
        : null,
  );
}
