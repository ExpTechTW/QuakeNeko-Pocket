/// One press on a hardware keyboard, named as the desktop names it.
library;

import 'package:flutter/services.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';

/// One key with its modifiers. [mod] is ⌘ or Ctrl.
final class KeyStroke {
  /// [key] is what the key types, or the name of one that types nothing.
  const KeyStroke(
    this.key, {
    this.mod = false,
    this.shift = false,
    this.alt = false,
    this.typed,
  });

  /// The stroke of [event] while [keyboard] holds its modifiers. Null for a
  /// key without a name, a modifier on its own among them.
  static KeyStroke? of(KeyEvent event, HardwareKeyboard keyboard) {
    final mod = keyboard.isMetaPressed || keyboard.isControlPressed;
    final alt = keyboard.isAltPressed;
    final shift = keyboard.isShiftPressed;
    final typed = _printable(event.character);
    // With ⌘ or ⌥ held, what the key types is not the key that was pressed.
    final printed = mod || alt ? _printable(event.logicalKey.keyLabel) : null;
    // Shift makes another key of `/`, and the desktop stores that one: `?`.
    final shifted = shift && !alt && printed != null && !_isLetter(printed);
    final key =
        _named[event.logicalKey] ??
        (shifted ? typed ?? printed : printed ?? typed);
    if (key == null) return null;
    return KeyStroke(
      key,
      mod: mod,
      shift: shift,
      alt: alt,
      typed: key.length > 1 || typed == key ? null : typed,
    );
  }

  /// The names a browser has for the keys that type nothing, and for those
  /// whose own name Flutter spells otherwise.
  static final Map<LogicalKeyboardKey, String> _named = {
    LogicalKeyboardKey.escape: 'Escape',
    LogicalKeyboardKey.arrowLeft: 'ArrowLeft',
    LogicalKeyboardKey.arrowRight: 'ArrowRight',
    LogicalKeyboardKey.arrowUp: 'ArrowUp',
    LogicalKeyboardKey.arrowDown: 'ArrowDown',
    LogicalKeyboardKey.backspace: 'Backspace',
    LogicalKeyboardKey.delete: 'Delete',
    LogicalKeyboardKey.insert: 'Insert',
    LogicalKeyboardKey.home: 'Home',
    LogicalKeyboardKey.end: 'End',
    LogicalKeyboardKey.pageUp: 'PageUp',
    LogicalKeyboardKey.pageDown: 'PageDown',
    LogicalKeyboardKey.enter: 'Enter',
    LogicalKeyboardKey.numpadEnter: 'Enter',
    LogicalKeyboardKey.tab: 'Tab',
    LogicalKeyboardKey.space: ' ',
    LogicalKeyboardKey.contextMenu: 'ContextMenu',
    for (final (index, key) in _functionKeys.indexed) key: 'F${index + 1}',
  };

  static const List<LogicalKeyboardKey> _functionKeys = [
    LogicalKeyboardKey.f1,
    LogicalKeyboardKey.f2,
    LogicalKeyboardKey.f3,
    LogicalKeyboardKey.f4,
    LogicalKeyboardKey.f5,
    LogicalKeyboardKey.f6,
    LogicalKeyboardKey.f7,
    LogicalKeyboardKey.f8,
    LogicalKeyboardKey.f9,
    LogicalKeyboardKey.f10,
    LogicalKeyboardKey.f11,
    LogicalKeyboardKey.f12,
    LogicalKeyboardKey.f13,
    LogicalKeyboardKey.f14,
    LogicalKeyboardKey.f15,
    LogicalKeyboardKey.f16,
    LogicalKeyboardKey.f17,
    LogicalKeyboardKey.f18,
    LogicalKeyboardKey.f19,
    LogicalKeyboardKey.f20,
    LogicalKeyboardKey.f21,
    LogicalKeyboardKey.f22,
    LogicalKeyboardKey.f23,
    LogicalKeyboardKey.f24,
  ];

  /// A letter in lower case, another character as typed, or a name.
  final String key;

  /// ⌘ or Ctrl is held.
  final bool mod;

  /// Shift is held.
  final bool shift;

  /// ⌥ or Alt is held.
  final bool alt;

  /// What the key types when that is not [key]: ⌥K types `˚`, and that is what
  /// a Mac's desktop app stored for it.
  final String? typed;

  /// Neither ⌘, Ctrl nor ⌥ is held.
  bool get plain => !mod && !alt;

  /// This press as the desktop records it, or null for Esc, which leaves the
  /// recording.
  KeyCombo? get combo => key == 'Escape'
      ? null
      : KeyCombo(
          key: key,
          mod: mod,
          // What a character key types already says whether Shift was held.
          shift: shift && !(_isCharacter(key) && !_isLetter(key) && plain),
          alt: alt,
        );

  /// Whether this press is [combo].
  bool matches(KeyCombo combo) {
    if (combo.mod != mod || combo.alt != alt) return false;
    if (combo.key != key && combo.key != typed) return false;
    if (_isLetter(combo.key)) return combo.anyShift || combo.shift == shift;
    if (_isCharacter(combo.key) && plain) return true;
    return combo.shift == shift;
  }
}

/// [text] when it is one character a key can be called by, a letter in lower
/// case. Ctrl turns what a key types into a control character on some systems.
String? _printable(String? text) {
  if (text == null || text.length != 1) return null;
  final code = text.codeUnitAt(0);
  if (code < 0x20 || code == 0x7f) return null;
  return _isLetter(text) ? text.toLowerCase() : text;
}

/// An ASCII letter: only those have an upper case that Shift alone makes on
/// every layout.
bool _isLetter(String key) =>
    key.length == 1 && RegExp('[A-Za-z]').hasMatch(key);

/// A key that types something visible.
bool _isCharacter(String key) => key.length == 1 && key != ' ';
