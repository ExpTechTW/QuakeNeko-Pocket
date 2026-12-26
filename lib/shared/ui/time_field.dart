/// The one time input: 24 h ISO in the display zone, which stands beside it.
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/shared/ui/fields.dart';
import 'package:quakeneko_pocket/shared/ui/pressable.dart';
import 'package:quakeneko_pocket/shared/ui/status.dart';
import 'package:quakeneko_pocket/shared/ui/time_field_controller.dart';
import 'package:quakeneko_pocket/shared/ui/time_parse.dart';

export 'package:quakeneko_pocket/shared/ui/time_field_controller.dart';

/// What a [TimeField] says when it refuses an entry.
@immutable
class TimeFieldMessages {
  /// The messages, in the app's language.
  const TimeFieldMessages({
    required this.invalid,
    required this.range,
    required this.future,
    required this.snap,
  });

  /// The text means no time.
  final String invalid;

  /// The time is outside the data.
  final String range;

  /// The time has not come yet.
  final String future;

  /// The button that moves the entry into the data.
  final String snap;

  /// The message of [error].
  String of(TimeFieldError error) => switch (error) {
    TimeFieldError.invalid => invalid,
    TimeFieldError.range => range,
    TimeFieldError.future => future,
  };
}

/// The input of a [TimeFieldController].
///
/// The enter key and leaving the field commit, Escape cancels. It selects all
/// of its text when it gets the focus, since most edits replace the whole
/// time.
class TimeField extends StatefulWidget {
  /// The input of [controller], called [label].
  const TimeField({
    required this.controller,
    required this.label,
    required this.messages,
    this.focusNode,
    this.autofocus = false,
    super.key,
  });

  /// The host's state.
  final TimeFieldController controller;

  /// The name above the input.
  final String label;

  /// What it says when it refuses an entry.
  final TimeFieldMessages messages;

  /// A focus node of the host.
  final FocusNode? focusNode;

  /// Whether it takes the focus when it appears.
  final bool autofocus;

  @override
  State<TimeField> createState() => _TimeFieldState();
}

class _TimeFieldState extends State<TimeField> {
  final TextEditingController _text = TextEditingController();
  FocusNode? _own;
  bool _focused = false;

  /// Escape cancels, and the loss of focus it brings (a popover closing) must
  /// not commit what was just dropped.
  bool _cancelled = false;

  FocusNode get _node => widget.focusNode ?? (_own ??= FocusNode());

  @override
  void initState() {
    super.initState();
    _text.text = widget.controller.text;
    widget.controller.addListener(_onState);
    _node.addListener(_onFocus);
  }

  @override
  void didUpdateWidget(TimeField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onState);
      widget.controller.addListener(_onState);
      _show(widget.controller.text);
    }
    if (oldWidget.focusNode != widget.focusNode) {
      (oldWidget.focusNode ?? _own)?.removeListener(_onFocus);
      _node.addListener(_onFocus);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onState);
    _node.removeListener(_onFocus);
    _own?.dispose();
    _text.dispose();
    super.dispose();
  }

  void _show(String text) {
    // Same text: leave the caret and the keyboard's composing range alone.
    if (_text.text == text) return;
    _text.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  void _onState() {
    _show(widget.controller.text);
    setState(() {});
  }

  void _onFocus() {
    if (_node.hasFocus == _focused) return;
    setState(() => _focused = _node.hasFocus);
    if (_focused) {
      _cancelled = false;
      // After the tap that brought the focus has placed its caret.
      scheduleMicrotask(() {
        if (!mounted || !_node.hasFocus) return;
        _text.selection = TextSelection(
          baseOffset: 0,
          extentOffset: _text.text.length,
        );
      });
    } else if (_cancelled) {
      _cancelled = false;
    } else {
      widget.controller.commit(TimeFieldVia.blur);
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.escape &&
        !_text.value.composing.isValid) {
      _cancelled = true;
      widget.controller.cancel();
    }
    // Not handled: the popover around the field closes on the same key.
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final text = context.qnText;
    final controller = widget.controller;
    final error = controller.error;
    final level = switch (error) {
      null => null,
      TimeFieldError.invalid => StatusLevel.danger,
      _ => StatusLevel.warn,
    };
    final zone = zoneLabel(controller.offsetSeconds);
    return TextFieldTapRegion(
      // The note and its button count as the field: pressing "snap" must not
      // take the focus, since leaving the field commits.
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 4,
        children: [
          ExcludeSemantics(child: Text(widget.label, style: text.microMuted)),
          QnFieldFrame(
            focused: _focused,
            level: level,
            child: Row(
              children: [
                Expanded(
                  child: Semantics(
                    label: '${widget.label} ($zone)',
                    child: Focus(
                      canRequestFocus: false,
                      skipTraversal: true,
                      onKeyEvent: _onKey,
                      child: TextField(
                        controller: _text,
                        focusNode: _node,
                        autofocus: widget.autofocus,
                        autocorrect: false,
                        enableSuggestions: false,
                        // The date keyboard of Android has no letters, and
                        // `now` and `-10m` need them.
                        keyboardType:
                            Theme.of(context).platform == TargetPlatform.iOS
                            ? TextInputType.datetime
                            : TextInputType.text,
                        textInputAction: TextInputAction.done,
                        onChanged: (value) {
                          _cancelled = false;
                          controller.edit(value);
                        },
                        // Keeps the focus: a refused entry stays under the
                        // caret, to be corrected.
                        onEditingComplete: () =>
                            controller.commit(TimeFieldVia.enter),
                        onTapOutside: (_) => _node.unfocus(),
                        style: text.monoSm,
                        decoration: qnBareInput(
                          hint: 'YYYY-MM-DD HH:MM:SS',
                          hintStyle: text.monoSmMuted,
                        ),
                      ),
                    ),
                  ),
                ),
                ExcludeSemantics(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      border: BorderDirectional(
                        start: BorderSide(color: colors.input),
                      ),
                    ),
                    child: Text(zone, style: text.monoMicroMuted),
                  ),
                ),
              ],
            ),
          ),
          if (error != null)
            QnFieldNote(
              message: widget.messages.of(error),
              level: level!,
              action: controller.canSnap
                  ? QnPressable(
                      onPressed: controller.snap,
                      builder: (context, state) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          widget.messages.snap,
                          style: text.micro.copyWith(
                            fontWeight: FontWeight.w500,
                            color: state.lit
                                ? colors.foreground
                                : level.colorOf(colors),
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    )
                  : null,
            ),
        ],
      ),
    );
  }
}
