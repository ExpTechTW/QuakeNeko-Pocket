/// A word over a page.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/shared/ui/spinner.dart';
import 'package:quakeneko_pocket/shared/ui/status.dart';

/// Says something at the bottom of a page for a moment. A child of the page's
/// [Stack]; the page takes it away after [time], or when it is no longer true.
class PageNote extends StatelessWidget {
  /// The note [message].
  const PageNote(
    this.message, {
    this.level = StatusLevel.none,
    this.busy = false,
    super.key,
  });

  /// How long one stays that nothing else ends.
  static const Duration time = Duration(seconds: 6);

  /// The words.
  final String message;

  /// How bad it is.
  final StatusLevel level;

  /// Whether it is about something that still goes on.
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    return Positioned(
      left: 12,
      right: 12,
      bottom: 12 + MediaQuery.paddingOf(context).bottom,
      // What lies under it stays within reach.
      child: IgnorePointer(
        child: Center(
          child: Semantics(
            liveRegion: true,
            // The page's own material may lie under this one's stack.
            child: Material(
              color: colors.panel,
              shape: RoundedRectangleBorder(
                borderRadius: QnRadius.all,
                side: BorderSide(
                  color: level == StatusLevel.none
                      ? colors.border
                      : level.colorOf(colors).withValues(alpha: 0.5),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 8,
                  children: [
                    if (busy) const QnSpinner(),
                    Flexible(child: Text(message, style: context.qnText.sm)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
