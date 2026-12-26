/// A text field for something that may hold a password.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/secret_text.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// A field that hides its text while that is a secret, with a button that
/// shows it.
///
/// An address is one only when it carries `user:password@`. One the user types
/// here stays readable while it is typed: a line that turns into dots at its
/// `@` looks broken.
class SecretField extends StatefulWidget {
  /// A field over [controller]. With [always], whatever it holds is a secret.
  const SecretField({
    required this.controller,
    this.always = false,
    this.autofocus = false,
    this.label,
    this.semanticLabel,
    this.placeholder,
    this.error,
    this.onChanged,
    this.onSubmitted,
    this.onBlur,
    super.key,
  });

  /// What is typed.
  final TextEditingController controller;

  /// Whether the text is a secret whatever it looks like.
  final bool always;

  /// Whether it takes the focus when it appears.
  final bool autofocus;

  /// The name over the field.
  final String? label;

  /// The name read aloud when there is none over it.
  final String? semanticLabel;

  /// What an empty field shows.
  final String? placeholder;

  /// What is wrong with the text.
  final String? error;

  /// Called on every change.
  final ValueChanged<String>? onChanged;

  /// Called on the keyboard's action key.
  final ValueChanged<String>? onSubmitted;

  /// Called when the field loses the focus.
  final VoidCallback? onBlur;

  @override
  State<SecretField> createState() => _SecretFieldState();
}

class _SecretFieldState extends State<SecretField> {
  late bool _secret = _isSecret;
  bool _shown = false;
  final FocusNode _focus = FocusNode();

  bool get _isSecret => widget.always || hasSecret(widget.controller.text);

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onText);
    if (widget.autofocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focus.requestFocus();
      });
    }
  }

  @override
  void didUpdateWidget(SecretField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller == widget.controller) return;
    oldWidget.controller.removeListener(_onText);
    widget.controller.addListener(_onText);
    _secret = _isSecret;
    _shown = false;
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onText);
    _focus.dispose();
    super.dispose();
  }

  void _onText() {
    final secret = _isSecret;
    if (secret == _secret) return;
    setState(() {
      _secret = secret;
      // It became one under the user's fingers, or is gone.
      _shown = secret && _focus.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return QnTextField(
      controller: widget.controller,
      focusNode: _focus,
      label: widget.label,
      semanticLabel: widget.semanticLabel,
      placeholder: widget.placeholder,
      error: widget.error,
      mono: true,
      obscure: _secret && !_shown,
      // An Android keyboard learns what is typed into a URL field, and never
      // what is typed into a password field, shown or not.
      keyboardType: _secret ? TextInputType.visiblePassword : TextInputType.url,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      onBlur: widget.onBlur,
      trailing: _secret
          ? QnButton.icon(
              icon: _shown
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              tooltip: _shown ? l10n.discordUrlHide : l10n.discordUrlShow,
              onPressed: () => setState(() => _shown = !_shown),
            )
          : null,
    );
  }
}
