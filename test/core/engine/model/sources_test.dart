import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';

final DataSourceConfig _taiwan = builtinSources[0];
final DataSourceConfig _exptech = builtinSources[1];

DataSourceConfig _source(
  String id, {
  required SourceProtocol protocol,
  required String endpoint,
  String fdsn = '',
  bool enabled = true,
  bool useSeedlink = false,
  bool useFdsn = false,
}) => _taiwan.copyWith(
  id: id,
  name: id,
  protocol: protocol,
  endpoint: endpoint,
  fdsn: fdsn,
  enabled: enabled,
  useSeedlink: useSeedlink,
  useFdsn: useFdsn,
);

void main() {
  test('history sources are FDSN, WaveServer and paired SeedLink', () {
    final history = historySourcesOf([
      _taiwan,
      _source(
        'wws',
        protocol: SourceProtocol.winston,
        endpoint: '127.0.0.1:16022',
      ),
      _source(
        'sl-nofdsn',
        protocol: SourceProtocol.seedlink,
        endpoint: '127.0.0.1:18000',
        useSeedlink: true,
      ),
    ]);
    expect(history.map((h) => (h.protocol, h.endpoint)), [
      (SourceProtocol.fdsn, 'https://service.earthscope.org'),
      (SourceProtocol.winston, '127.0.0.1:16022'),
    ]);
  });

  test('only enabled sources with an archive are listed', () {
    final list = [
      _exptech.copyWith(enabled: false),
      _source(
        'sl-only',
        protocol: SourceProtocol.seedlink,
        endpoint: 'sl.example:18000',
        fdsn: 'https://sl.example',
        useSeedlink: true,
      ),
      _source(
        'geofon',
        protocol: SourceProtocol.fdsn,
        endpoint: 'https://geofon.example',
        useFdsn: true,
      ),
      _source(
        'ws',
        protocol: SourceProtocol.winston,
        endpoint: '127.0.0.1:16022',
      ),
      _source(
        'ws-off',
        protocol: SourceProtocol.winston,
        endpoint: '127.0.0.1:16023',
        enabled: false,
      ),
    ];
    expect(historySourcesOf(list).map((h) => h.id), ['geofon', 'ws']);
    // Nothing to list: the built-in archive, under the id its history uses.
    expect(
      historySourcesOf([for (final s in list) s.copyWith(enabled: false)]),
      [
        HistorySourceOption(
          id: 'earthscope-tw-fdsn',
          name: 'EarthScope (FDSN)',
          protocol: SourceProtocol.fdsn,
          endpoint: 'https://service.earthscope.org',
          filter: _taiwan.filter,
        ),
      ],
    );
  });

  test('the default view lists what its built-in sources give', () {
    expect(const ConfigView().historySources, historySourcesOf(builtinSources));
  });

  test('transports toggle without ever turning both off', () {
    expect((_exptech.useSeedlink, _exptech.useFdsn), (true, true));
    final fdsnOnly = _exptech.toggleTransport(seedlink: true);
    expect((fdsnOnly.useSeedlink, fdsnOnly.useFdsn), (false, true));
    final seedlinkOnly = fdsnOnly.toggleTransport(seedlink: false);
    expect((seedlinkOnly.useSeedlink, seedlinkOnly.useFdsn), (true, false));
    final back = seedlinkOnly.toggleTransport(seedlink: true);
    expect((back.useSeedlink, back.useFdsn), (false, true));
    final both = back.toggleTransport(seedlink: true);
    expect((both.useSeedlink, both.useFdsn), (true, true));
    // A source without a paired URL has nothing to toggle.
    final single = _exptech.copyWith(fdsn: ' ');
    expect(single.toggleTransport(seedlink: true), same(single));
  });

  test('enabled sources reorder, disabled ones keep their places', () {
    final base = [
      _taiwan,
      _exptech,
      normalizeSource(
        id: 'disabled-one',
        name: 'Disabled',
        enabled: false,
        endpoint: '127.0.0.1:18000',
      )!,
    ];
    expect(
      reorderEnabledSources(
        base,
        'exptech-studio',
        'earthscope-tw',
      ).map((s) => s.id),
      ['exptech-studio', 'earthscope-tw', 'disabled-one'],
    );
    expect(
      reorderEnabledSources(
        base,
        'disabled-one',
        'earthscope-tw',
      ).map((s) => s.id),
      ['earthscope-tw', 'exptech-studio', 'disabled-one'],
    );
  });

  test('user input is cleaned into a source the engine takes', () {
    expect(normalizeSource(endpoint: '   '), isNull);
    final bare = normalizeSource(endpoint: ' h:18000 ', useFdsn: true)!;
    expect(
      (bare.id, bare.name, bare.endpoint),
      ('src-custom', 'h:18000', 'h:18000'),
    );
    // No paired URL, so FDSN cannot be on.
    expect((bare.useSeedlink, bare.useFdsn), (true, false));
    expect(bare.pollSecs, 10);

    final neither = normalizeSource(
      endpoint: 'h:18000',
      fdsn: 'https://h',
      useSeedlink: false,
      useFdsn: false,
    )!;
    expect((neither.useSeedlink, neither.useFdsn), (true, false));

    final fdsn = normalizeSource(
      protocol: SourceProtocol.fdsn,
      endpoint: 'https://h',
      useSeedlink: true,
      useFdsn: false,
      pollSecs: 1,
    )!;
    expect((fdsn.useSeedlink, fdsn.useFdsn, fdsn.pollSecs), (false, true, 3));
    expect(normalizeSource(endpoint: 'h', pollSecs: double.nan)!.pollSecs, 10);
    expect(normalizeSource(endpoint: 'h', pollSecs: 9000)!.pollSecs, 300);
  });

  test('a source round-trips through its JSON', () {
    for (final source in builtinSources) {
      expect(DataSourceConfig.fromJson(source.toJson()), source);
    }
  });

  test('a phase nobody knows is disconnected', () {
    expect(LinkPhase.parse('connected'), LinkPhase.connected);
    expect(LinkPhase.parse('warping'), LinkPhase.disconnected);
  });
}
