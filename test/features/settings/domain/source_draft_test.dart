import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/features/settings/domain/source_draft.dart';

DataSourceConfig _source(String id, {bool enabled = true}) => builtinSources
    .first
    .copyWith(id: id, name: id, enabled: enabled, streams: const []);

void main() {
  test('new drafts and presets get ids the engine accepts', () {
    final ids = [
      nextSourceId('custom'),
      nextSourceId('日本 / x'),
      nextSourceId(''),
      emptyDraft(SourceProtocol.fdsn).id,
      for (final preset in sourcePresets) presetSource(preset).id,
    ];
    for (final id in ids) {
      expect(id, matches(RegExp(r'^[A-Za-z0-9._-]{1,64}$')));
    }
    expect(ids.toSet(), hasLength(ids.length));
  });

  test('a new draft and a preset are enabled, with their transports', () {
    final fdsn = emptyDraft(SourceProtocol.fdsn);
    expect(fdsn.endpoint, 'https://');
    expect(fdsn.pollSecs, 15);
    expect((fdsn.useSeedlink, fdsn.useFdsn), (false, true));
    expect(emptyDraft(SourceProtocol.winston).endpoint, '127.0.0.1:16022');

    final geofon = presetSource(sourcePresets.first);
    expect(geofon.name, 'GEOFON (GFZ)');
    expect((geofon.enabled, geofon.autoConnect), (true, true));
    expect((geofon.useSeedlink, geofon.useFdsn), (true, true));
    expect(geofon.streams, isEmpty);
    final local = presetSource(
      sourcePresets.firstWhere((preset) => preset.name == 'Local SeedLink'),
    );
    expect(local.useFdsn, isFalse);
  });

  test('another protocol moves only an address nobody typed', () {
    final draft = emptyDraft();
    expect(
      withProtocol(draft, SourceProtocol.earthworm).endpoint,
      '127.0.0.1:16022',
    );
    expect(
      withProtocol(
        draft.copyWith(endpoint: 'host.test:18000'),
        SourceProtocol.fdsn,
      ).endpoint,
      'host.test:18000',
    );
  });

  test('saving tests a new, changed or enabled source', () {
    final saved = _source('a', enabled: false);
    final key = probeKey(saved);
    bool probe(DataSourceConfig draft, {bool isNew = false}) =>
        needsProbe(draft, isNew: isNew, originalKey: isNew ? null : key);
    expect(probe(saved, isNew: true), isTrue);
    expect(probe(saved), isFalse);
    expect(probe(saved.copyWith(name: 'Renamed')), isFalse);
    expect(probe(saved.copyWith(endpoint: 'other:18000')), isTrue);
    expect(probe(saved.copyWith(enabled: true)), isTrue);
    expect(probeKey(saved.copyWith(autoConnect: false)), key);
  });

  test('the saved source keeps the stored streams and is normalised', () {
    final stored = _source('a').copyWith(streams: ['TW.NACB.--.BHZ']);
    final draft = stored.copyWith(name: '  New name  ', pollSecs: 1);
    expect(
      savedSource(draft, [stored]),
      stored.copyWith(name: 'New name', pollSecs: 3),
    );
    expect(savedSource(draft.copyWith(id: 'new'), [stored])?.streams, isEmpty);
    expect(savedSource(draft.copyWith(endpoint: '  '), [stored]), isNull);
  });

  test('an address that names its source does not show its password', () {
    final saved = savedSource(
      emptyDraft().copyWith(endpoint: 'user:example@host.test:18000'),
      const [],
    )!;
    expect(saved.name, '****@host.test:18000');
    expect(saved.endpoint, 'user:example@host.test:18000');
  });

  test('a drag shows its order and drops as one move', () {
    final list = [
      _source('a'),
      _source('off', enabled: false),
      _source('b'),
      _source('c'),
    ];
    List<String> shown(List<String>? order) => [
      for (final source in enabledInOrder(list, order)) source.id,
    ];
    expect(shown(null), ['a', 'b', 'c']);
    expect(shown(['c', 'a', 'b']), ['c', 'a', 'b']);
    // A source enabled meanwhile keeps its place after the drag's order.
    expect(shown(['b', 'a']), ['b', 'a', 'c']);

    expect(dropMove(list, ['c', 'a', 'b'], 'c'), (id: 'c', before: 'a'));
    expect(dropMove(list, ['b', 'c', 'a'], 'a'), (id: 'a', before: null));
    expect(dropMove(list, ['a', 'b', 'c'], 'a'), isNull);
    expect(dropMove(list, ['b', 'a', 'c'], 'x'), isNull);
  });

  test('the subscribed stations are counted once each', () {
    const status = SourceStatusView(
      id: 'a',
      name: 'a',
      protocol: SourceProtocol.seedlink,
      endpoint: 'host.test:18000',
      phase: LinkPhase.connected,
      detail: '',
      channels: 3,
      streams: ['TW.NACB..BHZ', 'TW.NACB..BHN', 'IU.TATO.00.BHZ'],
      availableStations: 9,
    );
    expect(subscribedOf(status), (stations: 2, channels: 3, total: 9));
    expect(subscribedOf(status.copyWith(availableStations: 2)).total, isNull);
    expect(subscribedOf(status.copyWith(streams: const [])), (
      stations: 0,
      channels: 3,
      total: null,
    ));
  });
}
