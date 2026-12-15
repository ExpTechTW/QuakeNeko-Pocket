/// One `DataSourceConfig` object, the element of a `connect_sources` array.
///
/// Field names and JSON types follow `qn_engine::DataSourceConfig`. There is
/// no `auto_connect`: that field exists on the desktop TypeScript type and
/// is not on the engine struct, so serde would ignore it.
library;

import 'package:quakeneko_pocket/features/wave/domain/default_channels.dart';
import 'package:quakeneko_pocket/features/wave/domain/nslc.dart';

/// SeedLink, FDSN, Winston, or Earthworm. The wire value is the enum name.
enum SourceProtocol {
  /// SeedLink `host:port`.
  seedlink,

  /// FDSN web service base URL.
  fdsn,

  /// Winston wave server.
  winston,

  /// Earthworm WaveServerV.
  earthworm,
}

/// A source the engine can connect.
final class DataSourceConfig {
  /// [streams] are explicit subscriptions. An empty list with an empty
  /// [filter] makes a SeedLink source wait on `INFO STREAMS`.
  const DataSourceConfig({
    required this.id,
    required this.name,
    required this.protocol,
    required this.enabled,
    required this.endpoint,
    required this.fdsn,
    required this.discoverTaiwan,
    required this.filter,
    required this.pollSecs,
    required this.useSeedlink,
    required this.useFdsn,
    required this.streams,
  });

  /// Stable id, such as `earthscope-tw`.
  final String id;

  /// Label the status notice uses.
  final String name;

  /// How samples are fetched.
  final SourceProtocol protocol;

  /// When false the engine skips this source.
  final bool enabled;

  /// `host:port` for SeedLink, or a base URL for FDSN.
  final String endpoint;

  /// Paired FDSN base URL. Empty when there is none.
  final String fdsn;

  /// Legacy Taiwan discovery. Left false so the data socket is not held
  /// until `INFO STREAMS` returns.
  final bool discoverTaiwan;

  /// Wildcard filter. Empty means "no wildcard"; [streams] are the list.
  final String filter;

  /// Poll interval for non-SeedLink sources, in seconds.
  final int pollSecs;

  /// Open the SeedLink socket when [protocol] is [SourceProtocol.seedlink].
  final bool useSeedlink;

  /// Query [fdsn] for station metadata and archive backfill.
  final bool useFdsn;

  /// Explicit streams. Used when discovery and [filter] are both off.
  final List<Nslc> streams;

  /// One source object. A `connect_sources` body is a list of these.
  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'protocol': protocol.name,
    'enabled': enabled,
    'endpoint': endpoint,
    'fdsn': fdsn,
    'discover_taiwan': discoverTaiwan,
    'filter': filter,
    'poll_secs': pollSecs,
    'use_seedlink': useSeedlink,
    'use_fdsn': useFdsn,
    'streams': [for (final nslc in streams) nslc.toJson()],
  };

  @override
  bool operator ==(Object other) =>
      other is DataSourceConfig &&
      other.id == id &&
      other.name == name &&
      other.protocol == protocol &&
      other.enabled == enabled &&
      other.endpoint == endpoint &&
      other.fdsn == fdsn &&
      other.discoverTaiwan == discoverTaiwan &&
      other.filter == filter &&
      other.pollSecs == pollSecs &&
      other.useSeedlink == useSeedlink &&
      other.useFdsn == useFdsn &&
      _sameStreams(other.streams, streams);

  @override
  int get hashCode => Object.hash(
    DataSourceConfig,
    id,
    name,
    protocol,
    enabled,
    endpoint,
    fdsn,
    discoverTaiwan,
    filter,
    pollSecs,
    useSeedlink,
    useFdsn,
    Object.hashAll(streams),
  );
}

/// EarthScope ring server with the eight default vertical streams.
///
/// `use_fdsn` is false, as in the live session test: the FDSN URL is recorded
/// but archive backfill stays off, and the socket opens on [streams] alone.
const DataSourceConfig defaultDataSource = DataSourceConfig(
  id: 'earthscope-tw',
  name: 'EarthScope',
  protocol: SourceProtocol.seedlink,
  enabled: true,
  endpoint: 'rtserve.earthscope.org:18000',
  fdsn: 'https://service.earthscope.org',
  discoverTaiwan: false,
  filter: '',
  pollSecs: 10,
  useSeedlink: true,
  useFdsn: false,
  streams: defaultChannels,
);

bool _sameStreams(List<Nslc> a, List<Nslc> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
