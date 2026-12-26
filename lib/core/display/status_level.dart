/// How well something is, before it has a colour or a shape.
library;

/// The four levels every state of the app folds into.
///
/// Its colour and its shape are an extension in `shared/ui/status.dart`: the
/// rules that decide a level do not draw it.
enum StatusLevel {
  /// As it should be.
  ok,

  /// Usable, with something to know.
  warn,

  /// Broken.
  danger,

  /// Not known, or it does not apply.
  none,
}
