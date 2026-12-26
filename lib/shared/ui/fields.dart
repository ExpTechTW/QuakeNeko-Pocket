/// Text input.
library;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/shared/ui/status.dart';

/// The frame of an input: the border says its state, the ring its focus.
class QnFieldFrame extends StatelessWidget {
  /// A frame around [child].
  const QnFieldFrame({
    required this.child,
    required this.focused,
    this.level,
    super.key,
  });

  /// The input and what stands beside it.
  final Widget child;

  /// Whether the input has the focus.
  final bool focused;

  /// The level of what is wrong with the entry.
  final StatusLevel? level;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final density = context.qnDensity;
    return Container(
      constraints: BoxConstraints(
        minHeight: density.control < QnDensity.minTouch
            ? QnDensity.minTouch
            : density.control,
      ),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: QnRadius.all,
        border: Border.all(
          color: focused ? colors.ring : level?.colorOf(colors) ?? colors.input,
        ),
      ),
      child: child,
    );
  }
}

/// A line under an input that says what is wrong with it.
class QnFieldNote extends StatelessWidget {
  /// The note [message] at [level].
  const QnFieldNote({
    required this.message,
    this.level = StatusLevel.danger,
    this.action,
    super.key,
  });

  /// What is wrong.
  final String message;

  /// How bad it is.
  final StatusLevel level;

  /// A way out, at the end of the line.
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final tint = level.colorOf(colors);
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: tint.withValues(alpha: 0.1),
          borderRadius: QnRadius.allSmall,
          border: Border.all(color: tint.withValues(alpha: 0.4)),
        ),
        child: Row(
          spacing: 6,
          children: [
            StatusIcon(level),
            Expanded(
              // The way out goes under a message it would squeeze.
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 6,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text(
                      message,
                      style: context.qnText.micro.copyWith(color: tint),
                    ),
                  ),
                  ?action,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A single-line text input.
class QnTextField extends StatefulWidget {
  /// An input over [controller].
  const QnTextField({
    required this.controller,
    this.label,
    this.placeholder,
    this.error,
    this.leading,
    this.trailing,
    this.mono = false,
    this.obscure = false,
    this.enabled = true,
    this.focusNode,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.onChanged,
    this.onSubmitted,
    this.onBlur,
    this.semanticLabel,
    super.key,
  });

  /// The text.
  final TextEditingController controller;

  /// The name above the input.
  final String? label;

  /// Shown while it is empty.
  final String? placeholder;

  /// Why the entry was refused, under the input.
  final String? error;

  /// Before the text, such as a search icon.
  final Widget? leading;

  /// After the text, such as a unit or a clear button.
  final Widget? trailing;

  /// Whether the text is a code or figures.
  final bool mono;

  /// Whether the text is a secret.
  final bool obscure;

  /// Whether it can be edited.
  final bool enabled;

  /// A focus node of the host.
  final FocusNode? focusNode;

  /// The keyboard it asks for.
  final TextInputType? keyboardType;

  /// The keyboard's action key.
  final TextInputAction? textInputAction;

  /// Limits on what can be typed.
  final List<TextInputFormatter>? inputFormatters;

  /// Called with every change.
  final ValueChanged<String>? onChanged;

  /// Called with the text on the keyboard's action key.
  final ValueChanged<String>? onSubmitted;

  /// Called when the input loses the focus.
  final VoidCallback? onBlur;

  /// Read as the input's name when [label] is not given.
  final String? semanticLabel;

  @override
  State<QnTextField> createState() => _QnTextFieldState();
}

class _QnTextFieldState extends State<QnTextField> {
  FocusNode? _own;
  bool _focused = false;

  FocusNode get _node => widget.focusNode ?? (_own ??= FocusNode());

  @override
  void initState() {
    super.initState();
    _node.addListener(_onFocus);
  }

  @override
  void didUpdateWidget(QnTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      (oldWidget.focusNode ?? _own)?.removeListener(_onFocus);
      _node.addListener(_onFocus);
    }
  }

  @override
  void dispose() {
    _node.removeListener(_onFocus);
    _own?.dispose();
    super.dispose();
  }

  void _onFocus() {
    if (_node.hasFocus == _focused) return;
    setState(() => _focused = _node.hasFocus);
    if (!_focused) widget.onBlur?.call();
  }

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    final error = widget.error;
    final style = widget.mono ? text.mono : text.ui;
    return Opacity(
      opacity: widget.enabled ? 1 : 0.5,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 4,
        children: [
          if (widget.label case final label?)
            ExcludeSemantics(child: Text(label, style: text.microMuted)),
          QnFieldFrame(
            focused: _focused,
            level: error == null ? null : StatusLevel.danger,
            child: Row(
              children: [
                if (widget.leading case final leading?)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 8),
                    child: leading,
                  ),
                Expanded(
                  child: Semantics(
                    label: widget.label ?? widget.semanticLabel,
                    child: TextField(
                      controller: widget.controller,
                      focusNode: _node,
                      enabled: widget.enabled,
                      obscureText: widget.obscure,
                      autocorrect: false,
                      enableSuggestions: !widget.obscure,
                      keyboardType: widget.keyboardType,
                      textInputAction: widget.textInputAction,
                      inputFormatters: widget.inputFormatters,
                      onChanged: widget.onChanged,
                      onSubmitted: widget.onSubmitted,
                      onTapOutside: (_) => _node.unfocus(),
                      style: style,
                      decoration: qnBareInput(
                        hint: widget.placeholder,
                        hintStyle: style.copyWith(
                          color: context.qnColors.mutedForeground,
                        ),
                      ),
                    ),
                  ),
                ),
                ?widget.trailing,
              ],
            ),
          ),
          if (error != null) QnFieldNote(message: error),
        ],
      ),
    );
  }
}

/// The decoration of a text field whose frame is a [QnFieldFrame].
InputDecoration qnBareInput({String? hint, TextStyle? hintStyle}) =>
    InputDecoration(
      isDense: true,
      filled: false,
      hintText: hint,
      hintStyle: hintStyle,
      border: InputBorder.none,
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
      disabledBorder: InputBorder.none,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    );
