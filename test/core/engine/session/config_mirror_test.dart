import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';
import 'package:quakeneko_pocket/core/engine/session/boot_cache.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/config_state.dart';

import 'fake_engine.dart';
import 'fake_settings.dart';

/// A `config` notice's view; a section left out reads as its defaults.
JsonMap _view(int revision, JsonMap sections, [JsonMap parts = const {}]) => {
  'revision': revision,
  'section_revisions': sections,
  ...parts,
};

JsonMap _source(String id, String phase) => {
  'id': id,
  'name': id,
  'protocol': 'seedlink',
  'endpoint': '$id:18000',
  'phase': phase,
  'detail': '',
  'channels': 3,
};

JsonMap _summary(int epochs) => {
  'db_path': ':memory:',
  'station_count': epochs,
  'channel_count': epochs,
  'epoch_count': epochs,
  'formats': [if (epochs > 0) 'stationxml'],
  'last_import': null,
  'temporary_station_count': 0,
  'temporary_channel_count': 0,
  'temporary_epoch_count': 0,
  'temporary_last_import': null,
};

void main() {
  late FakeEngine engine;
  setUp(() => engine = FakeEngine());
  tearDown(() => engine.close());

  ConfigMirror mirrorOf(FakeEngine engine, [BootStorage? storage]) {
    final mirror = ConfigMirror(
      notices: engine.notices,
      invoke: engine.invoke,
      storage: storage,
    );
    addTearDown(mirror.dispose);
    return mirror;
  }

  int Function() callsOf(Listenable part) {
    var calls = 0;
    part.addListener(() => calls += 1);
    return () => calls;
  }

  void push(int revision, JsonMap sections, [JsonMap parts = const {}]) =>
      engine.push('config', {'config': _view(revision, sections, parts)});

  group('views', () {
    test('the first one counts whatever its revision', () {
      final mirror = mirrorOf(engine);
      expect(mirror.ready, isFalse);
      expect(mirror.view, const ConfigView());
      push(0, {});
      expect(mirror.ready, isTrue);
      expect(mirror.view.revision, 0);
    });

    test('an older one is dropped', () {
      final storage = MemoryBootStorage();
      final mirror = mirrorOf(engine, storage);
      final calls = callsOf(mirror);
      push(
        5,
        {'general': 5},
        {
          'general': {'theme': 'dark'},
        },
      );
      final held = mirror.state;
      expect(calls(), 1);

      push(
        3,
        {'general': 3},
        {
          'general': {'theme': 'light'},
        },
      );
      expect(mirror.state, same(held));
      expect(mirror.general.value.theme, ThemeSetting.dark);
      expect(calls(), 1);
      expect(BootCache.read(storage)!.revision, 5);

      // A gap in revisions is fine.
      push(9, {'general': 5});
      expect(mirror.view.revision, 9);
    });

    test('a section is told only when its revision changed', () {
      final mirror = mirrorOf(engine);
      final same0 = {'general': 1, 'sources': 1};
      push(1, {...same0, 'display': 1});
      final before = mirror.view;
      final all = callsOf(mirror);
      final display = callsOf(mirror.display);
      final others = [
        for (final part in <Listenable>[
          mirror.general,
          mirror.channelOverrides,
          mirror.map,
          mirror.locate,
          mirror.velocityModels,
          mirror.monitor,
          mirror.stations,
          mirror.subscriptions,
          mirror.ntpServer,
          mirror.discord,
          mirror.keybindings,
          mirror.sourceRows,
          mirror.needsApply,
          mirror.historySources,
          mirror.density,
          mirror.status,
          mirror.responses,
        ])
          callsOf(part),
      ];

      final parts = {
        'display': {'spectro_window_s': 8},
      };
      push(2, {...same0, 'display': 2}, parts);
      final after = mirror.view;
      expect(after.revision, 2);
      expect(after.display, isNot(before.display));
      expect(mirror.display.value.spectroWindowS, 8);
      expect((all(), display()), (1, 1));
      expect([for (final calls in others) calls()], everyElement(0));

      // The engine sent new objects for these; the mirror kept its own.
      for (final (name, part) in <(String, Object? Function(ConfigView))>[
        ('general', (view) => view.general),
        ('sources', (view) => view.sources),
        ('builtin_ids', (view) => view.builtinIds),
        ('history_sources', (view) => view.historySources),
        ('subscriptions', (view) => view.subscriptions),
        ('stations', (view) => view.stations),
        ('monitor', (view) => view.monitor),
        ('locate', (view) => view.locate),
        ('velocity_models', (view) => view.velocityModels),
        ('channel_prefs', (view) => view.channelPrefs),
        ('map', (view) => view.map),
        ('keybindings', (view) => view.keybindings),
        ('discord', (view) => view.discord),
        ('read_only_sections', (view) => view.readOnlySections),
        ('limits', (view) => view.limits),
      ]) {
        expect(part(after), same(part(before)), reason: name);
      }

      // The same view again changes nothing and wakes nobody.
      final held = mirror.state;
      push(2, {...same0, 'display': 2}, parts);
      expect(mirror.state, same(held));
      expect((all(), display()), (1, 1));
    });

    test(
      'a section can appear for the first time; the workspace is dropped',
      () {
        final prev = ConfigView.fromJson(_view(1, {}));
        final next = ConfigView.fromJson(
          _view(
            2,
            {'map': 2},
            {
              'map': {'base': 'terrain'},
              'workspace': {'rows': <Object?>[]},
            },
          ),
        );
        expect(next.workspace, isNotNull);
        final merged = mergeView(prev, next);
        expect(merged.map.base, next.map.base);
        expect(merged.map, isNot(prev.map));
        expect(merged.general, same(prev.general));
        expect(merged.workspace, isNull);
        expect(mergeView(merged, next), same(merged));
      },
    );

    test('the startup span waits for the first view', () {
      final mirror = mirrorOf(engine);
      expect(mirror.startupSpanS, isNull);
      push(
        1,
        {'display': 1},
        {
          'display': {'startup_span_s': 1800},
        },
      );
      expect(mirror.startupSpanS, 1800);
    });
  });

  group('sources', () {
    test('the rows join the settings and the links by id', () {
      final mirror = mirrorOf(engine);
      final [a, b, ...] = const ConfigView().sources;
      final custom = a.copyWith(id: 'custom', name: 'Custom');
      push(
        1,
        {'sources': 1},
        {
          'sources': [a.toJson(), b.toJson(), custom.toJson()],
        },
      );
      engine
        ..push('sources', {
          'sources': [
            _source('removed', 'reconnecting'),
            _source(b.id, 'connected'),
          ],
        })
        ..push('status', {
          'source': b.name,
          'phase': 'connected',
          'detail': 'ok',
        });
      final rows = mirror.sourceRows.value;
      expect(
        [for (final row in rows) (row.id, row.config, row.status?.phase)],
        [
          (a.id, a, null),
          (b.id, b, LinkPhase.connected),
          ('custom', custom, null),
          ('removed', null, LinkPhase.reconnecting),
        ],
      );
      expect(mirror.status.value!.detail, 'ok');
      expect(mirror.sourceRows.value, same(rows));
    });

    test('one link that changes replaces its own row only', () {
      final mirror = mirrorOf(engine);
      void links(String phase) => engine.push('sources', {
        'sources': [_source('a', 'connected'), _source('b', phase)],
      });
      links('connecting');
      final before = mirror.sourceRows.value;
      final calls = callsOf(mirror.sourceRows);
      links('connected');
      final after = mirror.sourceRows.value;
      expect(calls(), 1);
      expect(after.length, before.length);
      final a = after.indexWhere((row) => row.id == 'a');
      final b = after.indexWhere((row) => row.id == 'b');
      expect(after[a], same(before[a]));
      expect(after[b], isNot(same(before[b])));
    });

    test('equal statuses change nothing', () {
      final mirror = mirrorOf(engine);
      final calls = callsOf(mirror);
      void both() => engine
        ..push('sources', {
          'sources': [_source('a', 'connected')],
        })
        ..push('status', {'source': 'a', 'phase': 'connected', 'detail': ''});
      both();
      final held = mirror.state;
      both();
      expect(mirror.state, same(held));
      expect(calls(), 2);
      expect(sourceRowsOf(const [], held.statuses), [
        SourceRow(id: 'a', config: null, status: held.statuses.single),
      ]);
    });
  });

  group('boot cache', () {
    const workspace = {
      'rows': [
        {'nslc': 'TW.NACB..BHZ', 'kind': 'wave'},
      ],
    };

    test('is written from each view, with the cached layout kept', () {
      final storage = MemoryBootStorage(
        jsonEncode({
          'revision': 1,
          'general': <String, Object?>{},
          'workspace': workspace,
        }),
      );
      mirrorOf(engine, storage);
      push(
        4,
        {'general': 4},
        {
          'general': {
            'locale': 'en',
            'timezone': 'utc',
            'theme': 'dark',
            'run_in_background': false,
          },
          'display': {'density': 'spacious'},
        },
      );
      expect(jsonDecode(storage.text!), {
        'revision': 4,
        'general': {'locale': 'en', 'timezone': 'utc', 'theme': 'dark'},
        'display': {'density': 'spacious'},
        'workspace': workspace,
      });
      expect(storage.writes, 1);
      push(4, {'general': 4});
      expect(storage.writes, 1);
    });

    test('a broken one is replaced', () {
      final storage = MemoryBootStorage('{not json');
      expect(mirrorOf(engine, storage).boot, isNull);
      push(2, {});
      expect(jsonDecode(storage.text!), {
        'revision': 2,
        'general': {'locale': 'zh-TW', 'timezone': 'taipei', 'theme': 'dark'},
        'display': {'density': 'compact'},
      });
    });

    test('is read field by field', () {
      BootCache? read(Object? json) =>
          BootCache.read(MemoryBootStorage(jsonEncode(json)));
      expect(BootCache.read(null), isNull);
      expect(BootCache.read(MemoryBootStorage()), isNull);
      expect(BootCache.read(MemoryBootStorage('{not json')), isNull);
      expect(read([1]), isNull);
      expect(
        read({
          'revision': 7,
          'general': {'locale': 'ja', 'timezone': 'mars', 'theme': 'light'},
          'display': {'density': 'spacious'},
          'workspace': {'rows': <Object?>[]},
        }),
        const BootCache(
          revision: 7,
          locale: LocaleSetting.ja,
          theme: ThemeSetting.light,
          density: Density.spacious,
          workspace: {'rows': <Object?>[]},
        ),
      );
      expect(
        read({
          'revision': 2,
          'display': {'density': 'huge'},
        }),
        const BootCache(revision: 2),
      );
      expect(read({'general': 'dark'}), const BootCache());
    });

    test('draws the first frame, then the engine wins', () {
      final storage = MemoryBootStorage(
        jsonEncode({
          'revision': 3,
          'general': {'locale': 'en', 'timezone': 'utc', 'theme': 'dark'},
          'display': {'density': 'spacious'},
        }),
      );
      final mirror = mirrorOf(engine, storage);
      final general = callsOf(mirror.general);
      final density = callsOf(mirror.density);
      expect(mirror.ready, isFalse);
      expect(
        mirror.general.value,
        const GeneralSettings(
          locale: LocaleSetting.en,
          timezone: TimezoneSetting.utc,
        ),
      );
      expect(mirror.density.value, Density.spacious);
      expect(mirror.view.display.density, Density.compact);

      push(
        1,
        {'general': 1, 'display': 1},
        {
          'general': {'locale': 'ja', 'theme': 'light'},
          'display': {'density': 'standard'},
        },
      );
      expect(mirror.general.value.locale, LocaleSetting.ja);
      expect(mirror.general.value.timezone, TimezoneSetting.taipei);
      expect(mirror.density.value, Density.standard);
      expect((general(), density()), (1, 1));
      expect(BootCache.read(storage)!.density, Density.standard);
    });

    test('a first view that says what was cached wakes no look', () {
      final storage = MemoryBootStorage(
        jsonEncode({
          'general': {'locale': 'en', 'timezone': 'utc', 'theme': 'light'},
        }),
      );
      final mirror = mirrorOf(engine, storage);
      final general = callsOf(mirror.general);
      push(
        1,
        {'general': 1},
        {
          'general': {'locale': 'en', 'timezone': 'utc', 'theme': 'light'},
        },
      );
      expect(general(), 0);
    });

    test('keeps the layout beside the rest', () {
      final storage = MemoryBootStorage();
      final mirror = mirrorOf(engine, storage);
      push(4, {});
      mirror.cacheWorkspace({'live_span_s': 60});
      push(7, {});
      final cache = BootCache.read(storage)!;
      expect(cache.revision, 7);
      expect(cache.workspace, {'live_span_s': 60});
    });

    test('a storage that fails is not the mirror failing', () {
      final mirror = mirrorOf(engine, _FailingStorage());
      expect(mirror.boot, isNull);
      push(1, {});
      expect(mirror.ready, isTrue);
    });
  });

  group('responses', () {
    void push(int epochs, int revision) => engine.push('responses', {
      'summary': _summary(epochs),
      'revision': revision,
    });
    ResponseInventorySummary summary(int epochs) =>
        ResponseInventorySummary.fromJson(_summary(epochs));

    test('the newest wins, and a fetched one only fills the gap', () {
      final mirror = mirrorOf(engine);
      expect(mirror.responses.value, isNull);
      mirror.receiveResponses(summary(1), null);
      expect(mirror.responses.value!.summary.epochCount, 1);
      push(2, 5);
      final held = mirror.responses.value;
      final calls = callsOf(mirror.responses);
      push(9, 4);
      mirror.receiveResponses(summary(9), null);
      push(2, 5);
      expect(mirror.responses.value, same(held));
      expect(calls(), 0);
      push(0, 6);
      expect(mirror.responses.value!.summary.epochCount, 0);
    });

    test('are asked for once, and only when no notice brought them', () async {
      engine.answer = (_, _) => _summary(3);
      final mirror = mirrorOf(engine);
      await Future.wait([mirror.loadResponses(), mirror.loadResponses()]);
      await mirror.loadResponses();
      expect(
        [for (final (name, _) in engine.sent) name],
        ['get_responses_summary'],
      );
      expect(mirror.responses.value!.summary.epochCount, 3);
    });

    test('a failed fetch is tried again', () async {
      engine.answer = (_, _) => throw Exception('busy');
      final mirror = mirrorOf(engine);
      await mirror.loadResponses();
      expect(mirror.responses.value, isNull);
      engine.answer = (_, _) => _summary(1);
      await mirror.loadResponses();
      expect(mirror.responses.value, isNotNull);
    });
  });

  group('commands', () {
    late FakeSettings store;
    setUp(() => store = FakeSettings());
    tearDown(() => store.close());

    test('a reply enters the mirror even when no notice comes', () async {
      final mirror = mirrorOf(engine);
      engine.answer = (_, _) => _view(
        3,
        {'map': 3},
        {
          'map': {'base': 'terrain'},
        },
      );
      final reply = await mirror.set(SectionName.map, {'base': 'terrain'});
      expect(engine.commands('config_command'), [
        {
          'type': 'set',
          'section': 'map',
          'patch': {'base': 'terrain'},
        },
      ]);
      expect(mirror.view.revision, reply.revision);
      expect(mirror.map.value, reply.map);
    });

    test(
      'the layout is only in the reply, and saved over a revision',
      () async {
        final mirror = mirrorOf(store.engine);
        final saved = await mirror.setWorkspace({
          'live_span_s': 60,
        }, baseRevision: 0);
        expect(saved.workspace, {'live_span_s': 60});
        expect(mirror.view.workspace, isNull);
        expect(mirror.view.revision, saved.revision);
        final read = await mirror.fetch(includeWorkspace: true);
        expect(read.workspace, saved.workspace);
        expect(mirror.view.workspace, isNull);

        Object? refusal;
        try {
          await mirror.setWorkspace({'live_span_s': 90}, baseRevision: 0);
        } catch (error) {
          refusal = error;
        }
        expect(refusal, isNotNull);
        expect(isStaleRevision(refusal!), isTrue);
      },
    );

    test('a refusal is thrown and leaves the view', () async {
      final mirror = mirrorOf(engine);
      push(1, {});
      final held = mirror.state;
      engine.answer = (_, _) => throw Exception('read only');
      await expectLater(mirror.applySources(), throwsException);
      expect(mirror.state, same(held));
    });

    test('a change from another window reaches this one', () async {
      final other = mirrorOf(store.addWindow());
      final mirror = mirrorOf(store.engine);
      store.publish();
      expect(other.general.value.theme, ThemeSetting.dark);
      final general = callsOf(other.general);
      final display = callsOf(other.display);

      await mirror.set(SectionName.general, {'theme': 'light', 'locale': 'en'});
      expect(other.general.value.theme, ThemeSetting.light);
      expect(other.general.value.locale, LocaleSetting.en);
      expect(other.general.value.timezone, TimezoneSetting.taipei);
      expect(other.general.value, mirror.general.value);
      expect((general(), display()), (1, 0));
    });

    test('the source commands say what the desktop says', () async {
      engine.answer = (_, _) => _view(1, {});
      final mirror = mirrorOf(engine);
      final source = const ConfigView().sources.first;
      await mirror.upsertSource(source);
      await mirror.removeSource('a');
      await mirror.moveSource('a', before: null);
      await mirror.applySources();
      await mirror.connectSource('a');
      await mirror.disconnectSource('a');
      await mirror.connectAllSources();
      await mirror.disconnectAllSources();
      await mirror.refreshSourceFdsn('a');
      await mirror.clearCaches();
      await mirror.testDiscord(1);
      await mirror.testDiscordUrl('https://example.test/hook');
      expect(engine.commands('config_command'), [
        {'type': 'source_upsert', 'source': source.toJson()},
        {'type': 'source_remove', 'id': 'a'},
        {'type': 'source_move', 'id': 'a', 'before': null},
        {'type': 'sources_apply'},
        {'type': 'source_connect', 'id': 'a'},
        {'type': 'source_disconnect', 'id': 'a'},
        {'type': 'sources_connect_all'},
        {'type': 'sources_disconnect_all'},
        {'type': 'source_refresh_fdsn', 'id': 'a'},
        {'type': 'clear_caches'},
        {'type': 'discord_test', 'index': 1},
        {'type': 'discord_test', 'url': 'https://example.test/hook'},
      ]);
    });

    test('a reply that comes after dispose is dropped', () async {
      final storage = MemoryBootStorage();
      engine.answer = (_, _) => _view(8, {});
      final mirror = ConfigMirror(
        notices: engine.notices,
        invoke: engine.invoke,
        storage: storage,
      );
      final reply = mirror.fetch();
      mirror.dispose();
      expect((await reply).revision, 8);
      expect(mirror.ready, isFalse);
      expect(storage.writes, 0);
    });
  });
}

final class _FailingStorage implements BootStorage {
  @override
  String? read() => throw StateError('closed');

  @override
  void write(String text) => throw StateError('closed');
}
