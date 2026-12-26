/// What the settings sections are built from.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The name of a setting, with an optional action at the end of its line.
class SettingLabel extends StatelessWidget {
  /// A label reading [text].
  const SettingLabel(this.text, {this.actions = const [], super.key});

  /// The setting's name.
  final String text;

  /// Buttons at the end of the line; they go under a name they would squeeze.
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final label = Semantics(
      header: true,
      child: Text(
        text,
        style: context.qnText.sm.copyWith(
          color: context.qnColors.mutedForeground,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
    if (actions.isEmpty) return label;
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      children: [
        label,
        Wrap(spacing: 4, children: actions),
      ],
    );
  }
}

/// A sentence that explains a setting.
class SettingHint extends StatelessWidget {
  /// An explanation reading [text].
  const SettingHint(this.text, {super.key});

  /// The sentence.
  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: context.qnText.microMuted);
}

/// One setting: a label over its control and its explanation.
class SettingBlock extends StatelessWidget {
  /// A block of [children].
  const SettingBlock({required this.children, this.line = false, super.key});

  /// Top to bottom.
  final List<Widget> children;

  /// Whether a line parts it from the block above.
  final bool line;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: line ? const EdgeInsets.only(top: 12) : null,
    decoration: line
        ? BoxDecoration(
            border: Border(top: BorderSide(color: context.qnColors.border)),
          )
        : null,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 4,
      children: children,
    ),
  );
}

/// Exclusive choices that go on to the next line where a phone is narrow.
class SettingChoices<T> extends StatelessWidget {
  /// A control over [options], each a value and its name.
  const SettingChoices({
    required this.semanticLabel,
    required this.options,
    required this.value,
    required this.onSelected,
    this.reason,
    super.key,
  });

  /// What is being chosen.
  final String semanticLabel;

  /// The choices, in order.
  final List<(T, String)> options;

  /// The one that is on; null when what is stored is none of them.
  final T? value;

  /// Called with the pressed one; null disables all of them.
  final ValueChanged<T>? onSelected;

  /// Why they are disabled.
  final String? reason;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    explicitChildNodes: true,
    label: semanticLabel,
    child: Wrap(
      spacing: 4,
      children: [
        for (final (option, label) in options)
          QnPressable(
            role: QnControlRole.choice,
            selected: option == value,
            reason: reason,
            onPressed: onSelected == null ? null : () => onSelected!(option),
            builder: (context, state) => QnButtonFace(
              state: state,
              variant: QnButtonVariant.outline,
              active: option == value,
              label: label,
            ),
          ),
      ],
    ),
  );
}

/// Something that is on or off, with its name beside the box.
class SettingCheck extends StatelessWidget {
  /// A box called [label].
  const SettingCheck({
    required this.label,
    required this.value,
    required this.onChanged,
    this.hint,
    this.detail,
    this.reason,
    super.key,
  });

  /// Its name.
  final String label;

  /// Whether it is on.
  final bool value;

  /// Called with the new value; null disables it.
  final ValueChanged<bool>? onChanged;

  /// A figure at the end of the line, such as a size.
  final String? detail;

  /// What it does, under the name.
  final String? hint;

  /// Why it is disabled.
  final String? reason;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final text = context.qnText;
    final onChanged = this.onChanged;
    return MergeSemantics(
      child: Semantics(
        checked: value,
        child: QnPressable(
          fill: true,
          reason: reason,
          onPressed: onChanged == null ? null : () => onChanged(!value),
          builder: (context, state) => Opacity(
            opacity: state.enabled ? 1 : 0.5,
            child: Row(
              spacing: 8,
              children: [
                Icon(
                  value ? Icons.check_box : Icons.check_box_outline_blank,
                  size: context.qnDensity.icon + 4,
                  color: value ? colors.accent : colors.mutedForeground,
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: text.ui),
                      if (hint case final hint?)
                        Text(hint, style: text.microMuted),
                    ],
                  ),
                ),
                if (detail case final detail?)
                  Text(detail, style: text.monoMicroMuted),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A value the page shows and nobody edits, such as a folder.
class SettingValue extends StatelessWidget {
  /// Shows [text].
  const SettingValue(this.text, {super.key});

  /// The value.
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: context.qnColors.raised.withValues(alpha: 0.5),
      borderRadius: QnRadius.allSmall,
      border: Border.all(color: context.qnColors.border),
    ),
    child: SelectableText(text, style: context.qnText.monoSmMuted),
  );
}

/// A small switch for a row of them: a box and its name in one frame.
class SettingToggle extends StatelessWidget {
  /// A switch called [label].
  const SettingToggle({
    required this.label,
    required this.value,
    required this.onChanged,
    this.tooltip,
    super.key,
  });

  /// Its name.
  final String label;

  /// Whether it is on.
  final bool value;

  /// Called with the new value.
  final ValueChanged<bool> onChanged;

  /// What it does, on a long press.
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    return MergeSemantics(
      child: Semantics(
        checked: value,
        child: QnPressable(
          tooltip: tooltip,
          onPressed: () => onChanged(!value),
          builder: (context, state) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: value ? colors.accent.withValues(alpha: 0.12) : null,
              borderRadius: QnRadius.all,
              border: Border.all(
                color: value
                    ? colors.accent.withValues(alpha: 0.5)
                    : colors.border,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 4,
              children: [
                Icon(
                  value ? Icons.check_box : Icons.check_box_outline_blank,
                  size: context.qnDensity.icon,
                  color: value ? colors.accent : colors.mutedForeground,
                ),
                Flexible(
                  child: Text(
                    label,
                    style: context.qnText.micro.copyWith(
                      color: value ? colors.foreground : colors.mutedForeground,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One of a few exclusive choices that each need a sentence.
class SettingOption extends StatelessWidget {
  /// The choice called [title].
  const SettingOption({
    required this.title,
    required this.hint,
    required this.selected,
    required this.onSelected,
    this.icon,
    this.reason,
    super.key,
  });

  /// Its name.
  final String title;

  /// What it means.
  final String hint;

  /// Whether it is the one that is on.
  final bool selected;

  /// Chooses it; null disables it.
  final VoidCallback? onSelected;

  /// A picture of it.
  final IconData? icon;

  /// Why it is disabled.
  final String? reason;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final density = context.qnDensity;
    return QnPressable(
      role: QnControlRole.choice,
      selected: selected,
      fill: true,
      reason: reason,
      onPressed: onSelected,
      builder: (context, state) => Opacity(
        opacity: state.enabled ? 1 : 0.5,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: selected || state.lit
                ? colors.accent.withValues(alpha: 0.1)
                : null,
            borderRadius: QnRadius.all,
            border: Border.all(color: selected ? colors.accent : colors.border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                size: density.icon,
                color: selected ? colors.accent : colors.mutedForeground,
              ),
              if (icon case final icon?)
                Icon(icon, size: density.icon, color: colors.accent),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.qnText.uiStrong),
                    Text(hint, style: context.qnText.smMuted),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The way back out of something a section opened over itself, such as an
/// editor; null when it has nothing open. The page's back button takes it
/// before it leaves the section.
typedef SectionBack = ValueNotifier<VoidCallback?>;
