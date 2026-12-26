/// The desktop's `state/keybindings.test.ts`, and what a keyboard event of a
/// phone or tablet has to be named to fit it.
library;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/keys/key_bindings.dart';
import 'package:quakeneko_pocket/core/keys/key_stroke.dart';

/// The stroke of [key] typing [character] while [held] are down.
Future<KeyStroke?> press(
  WidgetTester tester,
  LogicalKeyboardKey key, {
  String? character,
  List<LogicalKeyboardKey> held = const [],
}) async {
  KeyStroke? stroke;
  bool listen(KeyEvent event) {
    if (event is KeyDownEvent && event.logicalKey == key) {
      stroke = KeyStroke.of(event, HardwareKeyboard.instance);
    }
    return true;
  }

  HardwareKeyboard.instance.addHandler(listen);
  for (final modifier in held) {
    await tester.sendKeyDownEvent(modifier);
  }
  await tester.sendKeyEvent(key, character: character);
  for (final modifier in held) {
    await tester.sendKeyUpEvent(modifier);
  }
  HardwareKeyboard.instance.removeHandler(listen);
  return stroke;
}

void main() {
  const shift = LogicalKeyboardKey.shiftLeft;
  const meta = LogicalKeyboardKey.metaLeft;
  const control = LogicalKeyboardKey.controlLeft;
  const alt = LogicalKeyboardKey.altLeft;

  group('a press', () {
    testWidgets('is recorded as the desktop records it', (tester) async {
      expect(await press(tester, shift), isNull);
      expect(await press(tester, meta), isNull);
      final escape = await press(tester, LogicalKeyboardKey.escape);
      expect(escape!.combo, isNull);

      final j = await press(
        tester,
        LogicalKeyboardKey.keyJ,
        character: 'J',
        held: [meta, shift],
      );
      expect(j!.combo, const KeyCombo(key: 'j', mod: true, shift: true));
      // What it types already has the Shift in it.
      final question = await press(
        tester,
        LogicalKeyboardKey.slash,
        character: '?',
        held: [shift],
      );
      expect(question!.combo, const KeyCombo(key: '?'));
      final f2 = await press(tester, LogicalKeyboardKey.f2);
      expect(f2!.combo, const KeyCombo(key: 'F2'));
      final space = await press(
        tester,
        LogicalKeyboardKey.space,
        character: ' ',
        held: [alt],
      );
      expect(space!.combo, const KeyCombo(key: ' ', alt: true));
      final home = await press(tester, LogicalKeyboardKey.home, held: [shift]);
      expect(home!.combo, const KeyCombo(key: 'Home', shift: true));
    });

    testWidgets('has its own key where Ctrl or ⌥ makes it type another', (
      tester,
    ) async {
      final ctrlA = await press(
        tester,
        LogicalKeyboardKey.keyA,
        character: '\u0001',
        held: [control],
      );
      expect(ctrlA!.combo, const KeyCombo(key: 'a', mod: true));

      final optionK = await press(
        tester,
        LogicalKeyboardKey.keyK,
        character: '˚',
        held: [alt],
      );
      expect(optionK!.combo, const KeyCombo(key: 'k', alt: true));
      // What a desktop on a Mac stored for the same press.
      expect(optionK.matches(const KeyCombo(key: '˚', alt: true)), isTrue);
      expect(optionK.matches(const KeyCombo(key: 'k')), isFalse);
    });

    testWidgets('with ⌘ and Shift is the character Shift makes', (
      tester,
    ) async {
      final combo = const KeyCombo(key: '?', mod: true, shift: true);
      final typed = await press(
        tester,
        LogicalKeyboardKey.slash,
        character: '?',
        held: [meta, shift],
      );
      expect(typed!.combo, combo);
      expect(typed.matches(combo), isTrue);
    });
  });

  group('a combination', () {
    test('matches its own modifiers only', () {
      const combo = KeyCombo(key: 'k', mod: true, alt: true);
      expect(const KeyStroke('k', mod: true, alt: true).matches(combo), isTrue);
      expect(const KeyStroke('k', mod: true).matches(combo), isFalse);
      expect(
        const KeyStroke('k', mod: true, alt: true, shift: true).matches(combo),
        isFalse,
      );
    });

    test('is drawn as the keyboard has it', () {
      const combo = KeyCombo(key: 'k', mod: true, alt: true);
      expect(formatCombo(combo, symbols: true), '⌥⌘K');
      expect(formatCombo(combo, symbols: false), 'Alt+Ctrl+K');
      expect(formatCombo(const KeyCombo(key: 'ArrowUp'), symbols: true), '↑');
      expect(formatCombo(const KeyCombo(key: ' '), symbols: true), 'Space');
    });
  });

  group('the changed shortcuts', () {
    test('conflict in one scope and with the global ones', () {
      const none = KeyOverrides.none;
      const arrow = KeyCombo(key: 'ArrowLeft');
      // The waves and the helicorder are never on top together.
      expect(none.conflict(KeyBinding.panLeft, arrow), isNull);
      expect(
        none.conflict(KeyBinding.pickP, const KeyCombo(key: 's')),
        KeyBinding.pickS,
      );
      const save = KeyCombo(key: 's', mod: true);
      expect(none.conflict(KeyBinding.filter, save), KeyBinding.save);
      final moved = none.withCombo(
        KeyBinding.save,
        const KeyCombo(key: 's', mod: true, shift: true),
      );
      expect(moved.conflict(KeyBinding.filter, save), isNull);
    });

    test('leave out unknown ids and what is no key', () {
      final overrides = KeyOverrides.of(const {
        'unknown.id': KeyCombo(key: 'x'),
        'global.save': KeyCombo(key: 'Escape'),
        'global.undo': KeyCombo(key: ''),
        'global.goto': KeyCombo(key: 'j', mod: true),
        'wave.zoom_in': KeyCombo(key: '=', mod: true, anyShift: true),
      });
      expect(overrides.stored, const {
        'global.goto': KeyCombo(key: 'j', mod: true),
        'wave.zoom_in': KeyCombo(key: '=', mod: true),
      });
      expect(overrides.combosOf(KeyBinding.save), KeyBinding.save.defaults);
    });

    test('forget the one key a shortcut has by itself', () {
      final changed = KeyOverrides.none.withCombo(
        KeyBinding.filter,
        const KeyCombo(key: 'b', shift: true),
      );
      expect(changed.has(KeyBinding.filter), isTrue);
      final back = changed.withCombo(
        KeyBinding.filter,
        const KeyCombo(key: 'f'),
      );
      expect(back.isEmpty, isTrue);
      // Of two keys, one alone is a change.
      final one = KeyOverrides.none.withCombo(
        KeyBinding.zoomIn,
        const KeyCombo(key: '='),
      );
      expect(one.has(KeyBinding.zoomIn), isTrue);
    });
  });

  test('every id is the desktop\'s', () {
    // `BINDINGS` of the desktop's `state/keybindings.ts`: a backup names them.
    expect(KeyBinding.values.map((binding) => binding.id), [
      'global.undo',
      'global.redo',
      'global.save',
      'global.new',
      'global.goto',
      'global.settings',
      'global.shortcuts',
      'wave.pan_left',
      'wave.pan_right',
      'wave.zoom_in',
      'wave.zoom_out',
      'wave.back',
      'wave.live',
      'wave.view_wave',
      'wave.view_spectra',
      'wave.view_spectrogram',
      'wave.view_particle',
      'wave.filter',
      'wave.pick_p',
      'wave.pick_s',
      'wave.polarity_up',
      'wave.polarity_down',
      'wave.polarity_unknown',
      'wave.associate',
      'wave.unassociate',
      'wave.delete',
      'wave.select_up',
      'wave.select_down',
      'wave.select_all',
      'heli.scroll_left',
      'heli.scroll_right',
      'heli.now',
    ]);
  });
}
