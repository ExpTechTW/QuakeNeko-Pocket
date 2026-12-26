/// The part of a page that takes files dragged in from another app.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/secret_text.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/files/file_intake.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Takes the copied files at the paths. They are deleted when it completes,
/// unless something still holds them ([FileIntake.hold]).
typedef TakeFiles = Future<void> Function(List<String> paths);

/// What went wrong while files came in, for the user.
String intakeText(AppLocalizations l10n, Object error) => switch (error) {
  IntakeException(tooMuch: true) => l10n.intakeTooMuch(
    files: '$maxIntakeFiles',
    megabytes: '$maxIntakeMegabytes',
  ),
  EngineCommandException(:final message) => maskSecrets(message),
  _ => l10n.intakeFailed(error: maskSecrets('$error')),
};

/// Which files could not be read, a line for each of the first few.
String unreadText(AppLocalizations l10n, List<UnreadFile> unread) => [
  for (final file in unread.take(_listedUnread))
    file.folder
        ? l10n.intakeFolderUnreadable(name: file.name)
        : l10n.filesReadFailed(name: file.name, error: file.why),
  if (unread.length > _listedUnread) '… +${unread.length - _listedUnread}',
].join('\n');

const int _listedUnread = 3;

/// Takes the files let go anywhere on [child].
///
/// Whatever covers the region takes the place from it: another page, a dialog
/// of the navigator. A page that takes none needs nothing for that. While files
/// are over it, it says what letting go does; then that they are read, and what
/// could not be.
class DropRegion extends StatefulWidget {
  /// Hands the files to [onFiles]. Without it the region takes nothing, and
  /// what lies around it may.
  const DropRegion({
    required this.hint,
    required this.onFiles,
    required this.child,
    super.key,
  });

  /// What letting go does.
  final String hint;

  /// Takes the files.
  final TakeFiles? onFiles;

  /// The part of the page.
  final Widget child;

  @override
  State<DropRegion> createState() => _DropRegionState();
}

class _DropRegionState extends State<DropRegion> implements DropTarget {
  bool _over = false;
  int _reading = 0;
  String? _problem;
  Timer? _problemEnds;

  @override
  void dispose() {
    _problemEnds?.cancel();
    super.dispose();
  }

  @override
  void onDrag({required bool over}) {
    if (mounted) setState(() => _over = over);
  }

  @override
  Future<void> onDrop(Future<ReceivedFiles> coming) async {
    // Whose files they are is settled where they are let go. Copying takes a
    // moment, and the user may have left the page by then: they still go where
    // the desktop, which has nothing to copy, would have sent them at once.
    final take = widget.onFiles;
    final l10n = AppLocalizations.of(context);
    setState(() {
      _reading += 1;
      _problem = null;
    });
    try {
      final files = await coming;
      try {
        if (files.paths.isNotEmpty) await take?.call(files.paths);
      } finally {
        files.release?.call();
      }
      if (files.unread.isNotEmpty) _say(unreadText(l10n, files.unread));
    } on Object catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'dropped files were not taken');
      _say(intakeText(l10n, error));
    } finally {
      if (mounted) setState(() => _reading -= 1);
    }
  }

  void _say(String problem) {
    if (!mounted) return;
    setState(() => _problem = problem);
    _problemEnds?.cancel();
    _problemEnds = Timer(PageNote.time, () {
      if (mounted) setState(() => _problem = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Stack(
      fit: StackFit.passthrough,
      children: [
        MetaData(
          metaData: widget.onFiles == null ? null : this,
          behavior: HitTestBehavior.translucent,
          child: widget.child,
        ),
        // Nothing here is touched: the finger holds the files.
        if (_over) Positioned.fill(child: _Hint(widget.hint)),
        if (_problem case final problem?)
          PageNote(problem, level: StatusLevel.warn)
        else if (_reading > 0)
          PageNote(l10n.filesReading, busy: true),
      ],
    );
  }
}

/// What letting go does, over the whole region.
class _Hint extends StatelessWidget {
  const _Hint(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    return IgnorePointer(
      child: Semantics(
        liveRegion: true,
        child: SafeArea(
          child: Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(12),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.accent.withValues(alpha: 0.1),
              borderRadius: QnRadius.all,
              border: Border.all(color: colors.accent, width: 2),
            ),
            // The page's own material may lie under this one's stack.
            child: Material(
              color: colors.panel,
              shape: RoundedRectangleBorder(
                borderRadius: QnRadius.all,
                side: BorderSide(color: colors.border),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 8,
                  children: [
                    Icon(
                      Icons.upload_file,
                      size: context.qnDensity.icon,
                      color: colors.accent,
                    ),
                    Flexible(child: Text(text, style: context.qnText.uiStrong)),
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
