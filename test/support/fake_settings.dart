/// The engine's settings store, as far as a widget test needs one.
library;

import 'dart:convert';
import 'dart:io';

import 'package:quakeneko_pocket/core/engine/engine_notice.dart';

import '../core/engine/fake_engine_hub.dart';

/// Answers `config_command` on a [FakeEngineWindow] like the engine's store:
/// a `set` is merged into its section and comes back as a view and a notice.
///
/// It starts as a new store. The other commands are only recorded, and answer
/// the view as it is.
final class FakeSettings {
  /// Answers for [window] from now on.
  FakeSettings(this.window) {
    window.answers['config_command'] = _answer;
  }

  /// The window it answers for.
  final FakeEngineWindow window;

  final Map<String, Object?> _sections = {
    for (final MapEntry(:key, :value) in _defaults().entries)
      key: (value! as Map<String, Object?>)['data'],
  };
  final Map<String, int> _revisions = {};
  int _revision = 1;

  /// One section as it is stored.
  Map<String, Object?> section(String name) =>
      (_sections[name] ?? const <String, Object?>{}) as Map<String, Object?>;

  /// Merges [patch] into section [name], as another window would, and tells.
  void put(String name, Map<String, Object?> patch) {
    _merge(name, patch);
    notify();
  }

  /// Sends the `config` notice of the view as it is.
  void notify() =>
      window.addNotice(EngineNotice(type: 'config', data: {'config': _view()}));

  Object? _answer(Map<String, Object?> args) {
    final cmd = args['cmd']! as Map<String, Object?>;
    if (cmd['type'] == 'set') {
      _merge(cmd['section']! as String, cmd['patch']! as Map<String, Object?>);
      notify();
    }
    final include = cmd['include'];
    return _view(workspace: include is List && include.contains('workspace'));
  }

  void _merge(String name, Map<String, Object?> patch) {
    _sections[name] = {...section(name), ...patch};
    _revisions[name] = _revision += 1;
  }

  /// Through JSON, so a test meets the types the bridge gives.
  Map<String, Object?> _view({bool workspace = false}) => jsonDecode(
    jsonEncode({
      for (final MapEntry(:key, :value) in _sections.entries)
        if (key != 'workspace' || workspace) key: value,
      'sources': section('sources')['sources'],
      'revision': _revision,
      'section_revisions': _revisions,
    }),
  ) as Map<String, Object?>;

  static Map<String, Object?> _defaults() {
    final file = File('test/fixtures/engine/defaults-v1.json');
    final json = jsonDecode(file.readAsStringSync()) as Map<String, Object?>;
    return json['sections']! as Map<String, Object?>;
  }
}
