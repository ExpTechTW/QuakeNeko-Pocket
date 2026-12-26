/// The shortcuts a user can change, and what they changed.
///
/// The ids and the stored form are the desktop's, so a settings backup of one
/// app has the same shortcuts in the other.
library;

import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/keys/key_stroke.dart';

/// Where a shortcut works.
enum KeyScope {
  /// In every pane.
  global,

  /// In the wave pane.
  wave,

  /// In the helicorder.
  helicorder;

  /// Whether one key cannot mean two things in this scope and in [other].
  bool overlaps(KeyScope other) =>
      this == global || other == global || this == other;
}

/// One shortcut, with the keys it has until the user changes it.
enum KeyBinding {
  /// Takes back the last edit.
  undo('global.undo', KeyScope.global, [KeyCombo(key: 'z', mod: true)]),

  /// Does it again.
  redo('global.redo', KeyScope.global, [
    KeyCombo(key: 'z', mod: true, shift: true),
    KeyCombo(key: 'y', mod: true),
  ]),

  /// Saves the event.
  save('global.save', KeyScope.global, [KeyCombo(key: 's', mod: true)]),

  /// Starts a new event.
  newEvent('global.new', KeyScope.global, [KeyCombo(key: 'n', mod: true)]),

  /// Goes to the 跳到時間 field.
  goTo('global.goto', KeyScope.global, [KeyCombo(key: 'g', mod: true)]),

  /// Opens the settings.
  settings('global.settings', KeyScope.global, [KeyCombo(key: ',', mod: true)]),

  /// Opens the settings at the shortcuts.
  shortcuts('global.shortcuts', KeyScope.global, [KeyCombo(key: '?')]),

  /// The waves a fifth of the span earlier.
  panLeft('wave.pan_left', KeyScope.wave, [KeyCombo(key: 'ArrowLeft')]),

  /// The waves a fifth of the span later.
  panRight('wave.pan_right', KeyScope.wave, [KeyCombo(key: 'ArrowRight')]),

  /// Half the span.
  zoomIn('wave.zoom_in', KeyScope.wave, [
    KeyCombo(key: '='),
    KeyCombo(key: '+'),
  ]),

  /// Twice the span.
  zoomOut('wave.zoom_out', KeyScope.wave, [
    KeyCombo(key: '-'),
    KeyCombo(key: '_'),
  ]),

  /// To the time window before this one.
  back('wave.back', KeyScope.wave, [KeyCombo(key: 'Backspace')]),

  /// To now.
  live('wave.live', KeyScope.wave, [KeyCombo(key: 'End')]),

  /// Rows as waveforms.
  viewWave('wave.view_wave', KeyScope.wave, [
    KeyCombo(key: 'w', anyShift: true),
    KeyCombo(key: ','),
  ]),

  /// Rows as spectra.
  viewSpectra('wave.view_spectra', KeyScope.wave, [KeyCombo(key: '.')]),

  /// Rows as spectrograms.
  viewSpectrogram('wave.view_spectrogram', KeyScope.wave, [
    KeyCombo(key: 'g', anyShift: true),
    KeyCombo(key: '/'),
  ]),

  /// Rows as particle motion.
  viewParticle('wave.view_particle', KeyScope.wave, [
    KeyCombo(key: 'o', anyShift: true),
    KeyCombo(key: ';'),
  ]),

  /// The filter off, or the last one on.
  filter('wave.filter', KeyScope.wave, [KeyCombo(key: 'f', anyShift: true)]),

  /// Places a P pick.
  pickP('wave.pick_p', KeyScope.wave, [KeyCombo(key: 'p', anyShift: true)]),

  /// Places an S pick.
  pickS('wave.pick_s', KeyScope.wave, [KeyCombo(key: 's', anyShift: true)]),

  /// First motion up.
  polarityUp('wave.polarity_up', KeyScope.wave, [
    KeyCombo(key: 'c', anyShift: true),
  ]),

  /// First motion down.
  polarityDown('wave.polarity_down', KeyScope.wave, [
    KeyCombo(key: 'd', anyShift: true),
  ]),

  /// First motion unknown.
  polarityUnknown('wave.polarity_unknown', KeyScope.wave, [
    KeyCombo(key: 'n', anyShift: true),
  ]),

  /// Puts the pick into the event.
  associate('wave.associate', KeyScope.wave, [
    KeyCombo(key: 'a', anyShift: true),
  ]),

  /// Takes it out of the event.
  unassociate('wave.unassociate', KeyScope.wave, [
    KeyCombo(key: 'u', anyShift: true),
  ]),

  /// Deletes the pick.
  delete('wave.delete', KeyScope.wave, [
    KeyCombo(key: 'x', anyShift: true),
    KeyCombo(key: 'Delete'),
  ]),

  /// Selects the row above.
  selectUp('wave.select_up', KeyScope.wave, [KeyCombo(key: 'ArrowUp')]),

  /// Selects the row below.
  selectDown('wave.select_down', KeyScope.wave, [KeyCombo(key: 'ArrowDown')]),

  /// Selects every row.
  selectAll('wave.select_all', KeyScope.wave, [KeyCombo(key: 'a', mod: true)]),

  /// The helicorder earlier.
  helicorderEarlier('heli.scroll_left', KeyScope.helicorder, [
    KeyCombo(key: 'ArrowLeft'),
  ]),

  /// The helicorder later.
  helicorderLater('heli.scroll_right', KeyScope.helicorder, [
    KeyCombo(key: 'ArrowRight'),
  ]),

  /// The helicorder to now.
  helicorderNow('heli.now', KeyScope.helicorder, [KeyCombo(key: 'End')]);

  const KeyBinding(this.id, this.scope, this.defaults);

  /// What the store calls it.
  final String id;

  /// Where it works.
  final KeyScope scope;

  /// Its own keys, the one to show first.
  final List<KeyCombo> defaults;

  /// Whether [stroke] is this shortcut under [overrides].
  bool matches(KeyStroke stroke, KeyOverrides overrides) =>
      overrides.combosOf(this).any(stroke.matches);
}

final Map<String, KeyBinding> _byId = {
  for (final binding in KeyBinding.values) binding.id: binding,
};

/// The shortcuts the user changed, each to one combination.
final class KeyOverrides {
  const KeyOverrides._(this._changed);

  /// Nothing changed.
  static const KeyOverrides none = KeyOverrides._({});

  /// What [stored] holds, without the ids and combinations this app cannot
  /// use: the engine keeps the section as it is given.
  factory KeyOverrides.of(Map<String, KeyCombo> stored) =>
      _read[stored] ??= KeyOverrides._({
        for (final MapEntry(key: id, value: combo) in stored.entries)
          if (_byId[id] case final binding? when !_unusable.contains(combo.key))
            binding: combo.copyWith(anyShift: false),
      });

  /// By identity: the settings keep the map until the section changes, and
  /// every key pressed asks for it.
  static final Expando<KeyOverrides> _read = Expando();

  /// Names a press has that no shortcut can be made of.
  static const Set<String> _unusable = {
    '',
    'Shift',
    'Control',
    'Meta',
    'Alt',
    'AltGraph',
    'CapsLock',
    'NumLock',
    'ScrollLock',
    'Dead',
    'Process',
    'Unidentified',
    'Escape',
  };

  final Map<KeyBinding, KeyCombo> _changed;

  /// Whether nothing is changed.
  bool get isEmpty => _changed.isEmpty;

  /// Whether [binding] is changed.
  bool has(KeyBinding binding) => _changed.containsKey(binding);

  /// The keys of [binding] now.
  List<KeyCombo> combosOf(KeyBinding binding) => switch (_changed[binding]) {
    final combo? => [combo],
    null => binding.defaults,
  };

  /// Another shortcut that [combo] would trigger beside [binding], if any.
  KeyBinding? conflict(KeyBinding binding, KeyCombo combo) {
    for (final other in KeyBinding.values) {
      if (other == binding || !binding.scope.overlaps(other.scope)) continue;
      if (combosOf(other).any((held) => _same(held, combo))) return other;
    }
    return null;
  }

  /// These with [combo] for [binding]. The one key a shortcut has by itself is
  /// no change.
  KeyOverrides withCombo(KeyBinding binding, KeyCombo combo) =>
      binding.defaults.length == 1 && _same(binding.defaults.first, combo)
      ? without(binding)
      : KeyOverrides._({..._changed, binding: combo.copyWith(anyShift: false)});

  /// These with [binding] as it was.
  KeyOverrides without(KeyBinding binding) => KeyOverrides._({
    for (final entry in _changed.entries)
      if (entry.key != binding) entry.key: entry.value,
  });

  /// By id, as the store keeps them.
  Map<String, KeyCombo> get stored => {
    for (final MapEntry(key: binding, value: combo) in _changed.entries)
      binding.id: combo,
  };
}

/// The same key and modifiers. A letter that takes any Shift counts as the
/// letter without it.
bool _same(KeyCombo a, KeyCombo b) =>
    a.copyWith(anyShift: false) == b.copyWith(anyShift: false);

/// The key caps of [combo] in the order the desktop draws them. [symbols]
/// draws the modifiers as an Apple keyboard has them.
List<String> comboCaps(KeyCombo combo, {required bool symbols}) => [
  if (combo.shift) symbols ? '⇧' : 'Shift',
  if (combo.alt) symbols ? '⌥' : 'Alt',
  if (combo.mod) symbols ? '⌘' : 'Ctrl',
  switch (combo.key) {
    'ArrowLeft' => '←',
    'ArrowRight' => '→',
    'ArrowUp' => '↑',
    'ArrowDown' => '↓',
    ' ' => 'Space',
    final key when RegExp(r'^[a-z]$').hasMatch(key) => key.toUpperCase(),
    final key => key,
  },
];

/// [combo] in one word: `⇧⌘Z` or `Shift+Ctrl+Z`.
String formatCombo(KeyCombo combo, {required bool symbols}) =>
    comboCaps(combo, symbols: symbols).join(symbols ? '' : '+');
