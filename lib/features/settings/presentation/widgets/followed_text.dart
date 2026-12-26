/// A text field that goes along with what is stored.
library;

import 'package:flutter/widgets.dart';

/// The text of one field, which takes every new stored value until the user
/// edits it.
///
/// A change from the other window is then shown, and never sent back stale by
/// a field that only looked at the old one.
class FollowedText {
  /// A field that starts with [stored].
  FollowedText(String stored)
    : _followed = stored,
      field = TextEditingController(text: stored);

  /// For the text field.
  final TextEditingController field;
  String _followed;

  /// What is typed now.
  String get text => field.text;

  /// Takes [stored], unless the field was edited.
  void follow(String stored) {
    if (field.text == _followed && field.text != stored) field.text = stored;
    _followed = stored;
  }

  /// [stored] was made from what is typed: shows it, and follows from it.
  void settle(String stored) {
    if (field.text != stored) field.text = stored;
    _followed = stored;
  }

  /// Lets the field go.
  void dispose() => field.dispose();
}
