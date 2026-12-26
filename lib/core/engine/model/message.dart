/// A sentence the engine wants shown, as a key and its arguments.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'message.freezed.dart';

/// [key] names the sentence, such as `event.need_picks`; [args] fill its
/// placeholders. The page words it in its own language.
@wireModel
abstract class MessageView with _$MessageView {
  /// A message with its arguments, already formatted by the engine.
  const factory MessageView({
    required String key,
    @Default(<String, String>{}) Map<String, String> args,
  }) = _MessageView;

  /// Reads one message. An argument that is not a string is written as text.
  factory MessageView.fromJson(Object? json) {
    final wire = Wire(json);
    final args = jsonMapOrNull(wire['args']);
    return MessageView(
      key: wire.text('key'),
      args: args == null || args.isEmpty
          ? const {}
          : Map.unmodifiable({
              for (final entry in args.entries)
                if (entry.value case final value?) entry.key: '$value',
            }),
    );
  }
}
