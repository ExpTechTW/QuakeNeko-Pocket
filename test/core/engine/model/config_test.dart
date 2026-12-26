import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

Object? _fixture(String name) =>
    jsonDecode(File('test/fixtures/engine/$name').readAsStringSync());

void main() {
  /// The `data` of every section of a new store, by section name.
  final sections = {
    for (final entry in Wire(
      Wire(_fixture('defaults-v1.json'))['sections'],
    ).map.entries)
      entry.key: Wire(entry.value)['data'],
  };

  /// The sections as a `config` notice carries them: never the workspace.
  Map<String, Object?> viewOf(Map<String, Object?> data) => {
    ...data,
    'sources': Wire(data['sources'])['sources'],
    'channel_prefs': Wire(data['channel_prefs'])['channels'],
  }..remove('workspace');

  test('an empty view, the default view and a new store are the same', () {
    const fallback = ConfigView();
    expect(ConfigView.fromJson(null), fallback);
    expect(ConfigView.fromJson(viewOf(sections)), fallback);
    expect(fallback.revision, 0);
    expect(fallback.workspace, isNull);
    expect(fallback.builtinIds, [for (final s in builtinSources) s.id]);
  });

  test('every field of a stored section is one this build reads', () {
    // Written back, the defaults give the engine's own text: a field spelled
    // wrong would only show here, because reading falls back quietly.
    const view = ConfigView();
    expect(view.general.toJson(), sections['general']);
    expect(view.stations.toJson(), sections['stations']);
    expect(view.monitor.toJson(), sections['monitor']);
    expect(view.locate.toJson(), sections['locate']);
    expect(view.display.toJson(), sections['display']);
    expect(view.map.toJson(), sections['map']);
    expect({
      'pinned': view.subscriptions.pinned,
      'unpinned': view.subscriptions.unpinned,
    }, sections['subscriptions']);
    expect([
      for (final source in view.sources) source.toJson(),
    ], Wire(sections['sources'])['sources']);
  });

  test('the bundled velocity models are the engine catalogue', () {
    final catalogue = _fixture('velocity_models.json')! as List;
    expect(catalogue.length, greaterThan(10));
    expect(
      bundledVelocityModels,
      catalogue.map(VelocityModelView.fromJson).toList(),
    );
  });

  test('section revisions and read-only sections are typed', () {
    final view = ConfigView.fromJson({
      'revision': 9,
      'section_revisions': {'map': 7, 'display': 9, 'hologram': 3},
      'read_only_sections': ['monitor', 'hologram'],
      'time': {'ntp_server': 'time.example'},
      'keybindings': {
        'overrides': {
          'undo': {'key': 'z', 'mod': true},
          // Not the letter without ⌘.
          'save': {'key': 's', 'mod': 'yes'},
          'goto': 'g',
        },
      },
    });
    expect(view.revisionOf(SectionName.map), 7);
    expect(view.revisionOf(SectionName.display), 9);
    expect(view.revisionOf(SectionName.locate), 0);
    expect(view.readOnlySections, [SectionName.monitor]);
    expect(view.ntpServer, 'time.example');
    expect(view.keybindings, {'undo': const KeyCombo(key: 'z', mod: true)});
  });

  test('a compare-and-set refusal is told from any other error', () {
    expect(isStaleRevision(staleRevision), isTrue);
    expect(isStaleRevision(Exception('$staleRevision: map')), isTrue);
    expect(isStaleRevision(Exception('disk full')), isFalse);
  });
}
