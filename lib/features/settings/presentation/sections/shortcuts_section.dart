/// Settings › Shortcuts.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/keys/key_bindings.dart';
import 'package:quakeneko_pocket/core/keys/key_stroke.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/setting_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The shortcuts of a hardware keyboard: a tap on one records its next key.
class ShortcutsSection extends StatefulWidget {
  /// The section.
  const ShortcutsSection({super.key});

  @override
  State<ShortcutsSection> createState() => _ShortcutsSectionState();
}

class _ShortcutsSectionState extends State<ShortcutsSection> {
  late final ConfigMirror _config = context.read<ConfigMirror>();
  KeyBinding? _recording;

  /// The key that was refused, and what has it.
  (KeyCombo, KeyBinding)? _conflict;

  KeyOverrides get _overrides => KeyOverrides.of(_config.keybindings.value);

  @override
  void initState() {
    super.initState();
    _config.keybindings.addListener(_changed);
    // Before the focus tree: the box that was pressed has the focus, and Enter,
    // Tab and the arrows are keys a shortcut may have.
    FocusManager.instance.addEarlyKeyEventHandler(_onKey);
  }

  @override
  void dispose() {
    FocusManager.instance.removeEarlyKeyEventHandler(_onKey);
    _config.keybindings.removeListener(_changed);
    super.dispose();
  }

  void _changed() => setState(() {});

  void _record(KeyBinding? binding) => setState(() {
    _recording = binding;
    _conflict = null;
  });

  KeyEventResult _onKey(KeyEvent event) {
    final binding = _recording;
    if (binding == null || !(ModalRoute.of(context)?.isCurrent ?? true)) {
      return KeyEventResult.ignored;
    }
    // Not a repeat: the Enter that pressed the box may still be held.
    if (event is KeyDownEvent) {
      final stroke = KeyStroke.of(event, HardwareKeyboard.instance);
      if (stroke != null) _take(binding, stroke);
    }
    return KeyEventResult.handled;
  }

  void _take(KeyBinding binding, KeyStroke stroke) {
    final combo = stroke.combo;
    if (combo == null) return _record(null);
    final other = _overrides.conflict(binding, combo);
    if (other != null) return setState(() => _conflict = (combo, other));
    _store((overrides) => overrides.withCombo(binding, combo));
    _record(null);
  }

  void _store(KeyOverrides Function(KeyOverrides current) change) => unawaited(
    _config.updateKeybindings(
      (stored) => change(KeyOverrides.of(stored)).stored,
    ),
  );

  void _reset(KeyBinding binding) {
    _store((overrides) => overrides.without(binding));
    _record(_recording == binding ? null : _recording);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final overrides = _overrides;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingHint(l10n.inputKeyboardOnly),
        const SizedBox(height: 4),
        SettingLabel(
          l10n.keysRecordHint,
          actions: [
            QnButton(
              label: l10n.keysResetAll,
              icon: Icons.replay,
              reason: l10n.backupNoChange,
              onPressed: overrides.isEmpty
                  ? null
                  : () {
                      _store((_) => KeyOverrides.none);
                      _record(null);
                    },
            ),
          ],
        ),
        for (final scope in KeyScope.values) ...[
          const SizedBox(height: 8),
          QnSectionHeader(
            title: switch (scope) {
              KeyScope.global => l10n.keysGroupGlobal,
              KeyScope.wave => l10n.keysGroupWave,
              KeyScope.helicorder => l10n.keysGroupHelicorder,
            },
          ),
          for (final binding in KeyBinding.values)
            if (binding.scope == scope) ...[
              _row(l10n, binding, overrides),
              const QnDivider(),
            ],
          if (_fixed(l10n, scope) case (final label, final keys)?)
            _ShortcutRow(
              label: label,
              keys: Opacity(
                opacity: 0.7,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: _Keys(keys, between: '–'),
                ),
              ),
            ),
        ],
      ],
    );
  }

  /// The keys of [scope] that nobody can change.
  (String, List<List<String>>)? _fixed(AppLocalizations l10n, KeyScope scope) =>
      switch (scope) {
        KeyScope.global => (
          l10n.keysEscape,
          [
            ['Esc'],
          ],
        ),
        KeyScope.wave => (
          l10n.keysWeight,
          [
            ['0'],
            ['4'],
          ],
        ),
        KeyScope.helicorder => null,
      };

  Widget _row(
    AppLocalizations l10n,
    KeyBinding binding,
    KeyOverrides overrides,
  ) {
    final recording = _recording == binding;
    final custom = overrides.has(binding);
    final symbols = _symbols;
    final combos = overrides.combosOf(binding);
    final label = binding.label(l10n);
    final conflict = recording ? _conflict : null;
    return _ShortcutRow(
      key: ValueKey(binding),
      label: label,
      custom: custom ? l10n.keysCustomised : null,
      // Where the finger is: the list is longer than a phone's screen.
      warning: conflict == null
          ? null
          : l10n.keysConflict(
              key: formatCombo(conflict.$1, symbols: symbols),
              action: conflict.$2.label(l10n),
            ),
      keys: QnPressable(
        selected: recording,
        tooltip: recording ? l10n.keysRecordingTip : l10n.keysClickToRecord,
        semanticLabel:
            '$label: ${recording ? l10n.keysRecording : combos.map((combo) => formatCombo(combo, symbols: symbols)).join(' / ')}',
        onPressed: () => _record(recording ? null : binding),
        builder: (context, state) {
          final colors = context.qnColors;
          return Container(
            constraints: BoxConstraints(
              minHeight: context.qnDensity.control,
              minWidth: 72,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: recording
                  ? colors.accent.withValues(alpha: 0.15)
                  : colors.raised.withValues(alpha: state.lit ? 1 : 0.4),
              borderRadius: QnRadius.all,
              border: Border.all(
                color: recording || state.lit
                    ? colors.accent
                    : custom
                    ? colors.accent.withValues(alpha: 0.5)
                    : colors.border,
              ),
            ),
            child: Center(
              widthFactor: 1,
              heightFactor: 1,
              child: recording
                  ? Text(
                      l10n.keysRecording,
                      style: context.qnText.micro.copyWith(
                        color: colors.accent,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  : _Keys([
                      for (final combo in combos)
                        comboCaps(combo, symbols: symbols),
                    ]),
            ),
          );
        },
      ),
      reset: custom
          ? QnButton.icon(
              icon: Icons.replay,
              tooltip: l10n.keysResetOne,
              onPressed: () => _reset(binding),
            )
          : null,
    );
  }

  /// Apple's keyboards have the modifiers as symbols.
  static bool get _symbols => switch (defaultTargetPlatform) {
    TargetPlatform.iOS || TargetPlatform.macOS => true,
    _ => false,
  };
}

/// One shortcut: its name, its keys and the way back to its own.
class _ShortcutRow extends StatelessWidget {
  const _ShortcutRow({
    required this.label,
    required this.keys,
    this.custom,
    this.warning,
    this.reset,
    super.key,
  });

  final String label;
  final Widget keys;

  /// What the mark of a changed one says.
  final String? custom;
  final String? warning;
  final Widget? reset;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      ConstrainedBox(
        constraints: const BoxConstraints(minHeight: QnDensity.minTouch),
        child: LayoutBuilder(
          builder: (context, constraints) => Row(
            spacing: 4,
            children: [
              Expanded(
                child: Row(
                  spacing: 6,
                  children: [
                    Flexible(child: Text(label, style: context.qnText.sm)),
                    if (custom case final custom?) QnDot(semanticLabel: custom),
                  ],
                ),
              ),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: constraints.maxWidth / 2),
                child: keys,
              ),
              // Kept free, so the keys of all rows end at one line.
              SizedBox(width: QnDensity.minTouch, child: reset),
            ],
          ),
        ),
      ),
      if (warning case final warning?)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Semantics(
            liveRegion: true,
            child: Text(
              warning,
              style: context.qnText.sm.copyWith(color: context.qnColors.warn),
            ),
          ),
        ),
    ],
  );
}

/// Combinations of key caps, any of which does it.
class _Keys extends StatelessWidget {
  const _Keys(this.combos, {this.between = '/'});

  final List<List<String>> combos;
  final String between;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 4,
    runSpacing: 2,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      for (final (index, caps) in combos.indexed)
        // Another line for what a narrow phone has no room for beside a name.
        Wrap(
          spacing: 2,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (index > 0) ...[
              Text(between, style: context.qnText.microMuted),
              const SizedBox(width: 2),
            ],
            for (final cap in caps) _KeyCap(cap),
          ],
        ),
    ],
  );
}

class _KeyCap extends StatelessWidget {
  const _KeyCap(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(minWidth: 18),
    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
    decoration: BoxDecoration(
      color: context.qnColors.panel,
      borderRadius: QnRadius.allSmall,
      border: Border.all(color: context.qnColors.border),
    ),
    child: Text(
      text,
      maxLines: 1,
      textAlign: TextAlign.center,
      style: context.qnText.monoMicro,
    ),
  );
}

/// What a shortcut does.
extension on KeyBinding {
  String label(AppLocalizations l10n) => switch (this) {
    KeyBinding.undo => l10n.keysUndo,
    KeyBinding.redo => l10n.keysRedo,
    KeyBinding.save => l10n.keysSave,
    KeyBinding.newEvent => l10n.keysNew,
    KeyBinding.goTo => l10n.keysGoto,
    KeyBinding.settings => l10n.keysSettings,
    KeyBinding.shortcuts => l10n.keysShortcuts,
    KeyBinding.panLeft => l10n.keysPanLeft,
    KeyBinding.panRight => l10n.keysPanRight,
    KeyBinding.zoomIn => l10n.keysZoomIn,
    KeyBinding.zoomOut => l10n.keysZoomOut,
    KeyBinding.back => l10n.keysBack,
    KeyBinding.live => l10n.keysLive,
    KeyBinding.viewWave => l10n.keysKindWave,
    KeyBinding.viewSpectra => l10n.keysKindSpectra,
    KeyBinding.viewSpectrogram => l10n.keysKindSpectrogram,
    KeyBinding.viewParticle => l10n.keysKindParticle,
    KeyBinding.filter => l10n.keysFilter,
    KeyBinding.pickP => l10n.keysPickP,
    KeyBinding.pickS => l10n.keysPickS,
    KeyBinding.polarityUp => l10n.keysPolarityUp,
    KeyBinding.polarityDown => l10n.keysPolarityDown,
    KeyBinding.polarityUnknown => l10n.keysPolarityUnknown,
    KeyBinding.associate => l10n.keysAssociate,
    KeyBinding.unassociate => l10n.keysUnassociate,
    KeyBinding.delete => l10n.keysDelete,
    KeyBinding.selectUp => l10n.keysSelectUp,
    KeyBinding.selectDown => l10n.keysSelectDown,
    KeyBinding.selectAll => l10n.keysSelectAll,
    KeyBinding.helicorderEarlier => l10n.keysHeliScrollLeft,
    KeyBinding.helicorderLater => l10n.keysHeliScrollRight,
    KeyBinding.helicorderNow => l10n.keysHeliNow,
  };
}
