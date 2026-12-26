/// The keys of a hardware keyboard, for one window of the app.
library;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:quakeneko_pocket/app/keys/key_rules.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/keys/key_bindings.dart';
import 'package:quakeneko_pocket/core/keys/key_stroke.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

/// Whether a text field has the focus: the keys are then its own.
bool isTyping() =>
    FocusManager.instance.primaryFocus?.context
        ?.findAncestorWidgetOfExactType<EditableText>() !=
    null;

/// Carries out the global keys of [scope], and hands the rest to its waves.
///
/// It listens to the keyboard itself and not through the focus tree: nothing on
/// the page has the focus after a tap on the waves. While a text field has it,
/// or another page or a dialog is above this one, the keys are theirs.
class WindowKeys extends StatefulWidget {
  /// The keys of [scope] while [child] is the page on top.
  const WindowKeys({
    required this.scope,
    required this.child,
    this.onWaveKey,
    this.onEscape,
    this.onGoTo,
    this.onSettings,
    this.onShortcuts,
    super.key,
  });

  /// The window the keys act on.
  final WindowScope scope;

  /// The page.
  final Widget child;

  /// The wave pane's keys. True when it had a use for this one.
  final bool Function(WaveKey key)? onWaveKey;

  /// The first thing Esc may leave: a drag, say. True when there was one.
  final bool Function()? onEscape;

  /// Goes to the 跳到時間 field.
  final VoidCallback? onGoTo;

  /// Opens the settings.
  final VoidCallback? onSettings;

  /// Opens the settings at the shortcuts.
  final VoidCallback? onShortcuts;

  @override
  State<WindowKeys> createState() => _WindowKeysState();
}

class _WindowKeysState extends State<WindowKeys> {
  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    super.dispose();
  }

  bool _onKey(KeyEvent event) {
    if (event is KeyUpEvent || !mounted) return false;
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return false;
    final stroke = KeyStroke.of(event, HardwareKeyboard.instance);
    if (stroke == null) return false;
    if (isTyping()) {
      if (stroke.key != 'Escape') return false;
      FocusManager.instance.primaryFocus?.unfocus();
      return true;
    }
    if (widget.scope.workspace.state.modal != null) return false;
    final overrides = KeyOverrides.of(widget.scope.config.view.keybindings);
    final global = windowKeyOf(stroke, overrides);
    if (global != null) return _onGlobal(global);
    final wave = waveKeyOf(stroke, overrides);
    return wave != null && (widget.onWaveKey?.call(wave) ?? false);
  }

  bool _onGlobal(WindowKey key) {
    final desk = widget.scope.mode == WindowMode.desk;
    switch (key) {
      case WindowKey.undo:
        return desk && _edit(const EventCommand.undo());
      case WindowKey.redo:
        return desk && _edit(const EventCommand.redo());
      case WindowKey.save:
        return _edit(const EventCommand.saveEvent());
      case WindowKey.newEvent:
        if (!desk) return false;
        // The engine stops a job that is running, so this one needs no lock.
        widget.scope.events.open(const OpenAction.newEvent());
        return true;
      case WindowKey.goTo:
        widget.onGoTo?.call();
        return widget.onGoTo != null;
      case WindowKey.settings:
        widget.onSettings?.call();
        return widget.onSettings != null;
      case WindowKey.shortcuts:
        widget.onShortcuts?.call();
        return widget.onShortcuts != null;
      case WindowKey.escape:
        _escape();
        return true;
    }
  }

  /// Sends [command], unless a job holds the event. The key is used up either
  /// way.
  bool _edit(EventCommand command) {
    if (widget.scope.session.state.event?.pending == null) {
      widget.scope.events.command(command);
    }
    return true;
  }

  /// Innermost first: what the waves are doing, the armed pick, the selection.
  void _escape() {
    if (widget.onEscape?.call() ?? false) return;
    final workspace = widget.scope.workspace;
    if (workspace.state.armed != null) {
      workspace.setArmed(null);
    } else {
      workspace
        ..clearSelection()
        ..setSelectedPick(null);
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
