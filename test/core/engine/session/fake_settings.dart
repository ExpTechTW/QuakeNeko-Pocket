import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

import 'fake_engine.dart';

/// The engine's settings store as far as the mirror sees it: it merges `set`
/// patches, keys channels as the store does, numbers every change, and sends
/// the new view to every window.
final class FakeSettings {
  FakeSettings() {
    addWindow();
  }

  final List<FakeEngine> windows = [];
  final Map<String, JsonMap> _sections = {};
  final Map<String, int> _revisions = {};
  int _revision = 0;

  /// The first window.
  FakeEngine get engine => windows.first;

  FakeEngine addWindow() {
    final window = FakeEngine(answer: _answer);
    windows.add(window);
    return window;
  }

  /// The view as the engine sends it: every object new.
  JsonMap view({bool workspace = false}) => {
    'revision': _revision,
    'section_revisions': {..._revisions},
    for (final MapEntry(:key, :value) in _sections.entries)
      if (key != 'workspace' || workspace) key: {...value},
  };

  void publish() {
    for (final window in windows) {
      window.push('config', {'config': view()});
    }
  }

  Future<void> close() async {
    for (final window in windows) {
      await window.close();
    }
  }

  Object? _answer(String command, JsonMap args) {
    if (command != 'config_command') return null;
    final cmd = args['cmd']! as JsonMap;
    switch (cmd['type']) {
      case 'get':
        return view(workspace: cmd['include'] != null);
      case 'set':
        final section = cmd['section']! as String;
        if (section == 'workspace' &&
            cmd['base_revision'] != (_revisions[section] ?? 0)) {
          throw Exception('$staleRevision: workspace');
        }
        // A section a view leaves out reads as its defaults, so the patch
        // alone is the whole section.
        _change(section, {...?_sections[section], ...cmd['patch']! as JsonMap});
      case 'channel_prefs_set':
        final key = storedNslcKey(cmd['nslc']! as String)!;
        final channels = {...?_sections['channel_prefs']};
        final prefs = {
          ...?channels[key] as JsonMap?,
          for (final field in const ['spectro_db', 'spectro_window_s'])
            if (cmd.containsKey(field)) field: cmd[field],
        }..removeWhere((_, value) => value == null);
        prefs.isEmpty ? channels.remove(key) : channels[key] = prefs;
        _change('channel_prefs', channels);
    }
    publish();
    return view(workspace: cmd['section'] == 'workspace');
  }

  void _change(String section, JsonMap data) {
    _sections[section] = data;
    _revisions[section] = _revision += 1;
  }
}
