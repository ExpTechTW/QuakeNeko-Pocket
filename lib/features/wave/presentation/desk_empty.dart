/// The wave pane of a review desk without records.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/job.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// How far the fetch is, or how to get records and why the last try failed.
class DeskEmpty extends StatefulWidget {
  /// The empty desk of the window around it. [onImport] lets the user choose
  /// files.
  const DeskEmpty({required this.onImport, super.key});

  /// Opens the file picker.
  final VoidCallback onImport;

  @override
  State<DeskEmpty> createState() => _DeskEmptyState();
}

class _DeskEmptyState extends State<DeskEmpty> {
  late final WindowScope _scope = context.read<WindowScope>();
  late final Listenable _changes = Listenable.merge([
    _scope.session.history,
    _scope.session.problems,
  ]);

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _changes,
    builder: (context, _) {
      final history = _scope.session.history.value;
      return LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 8,
                ),
                child: history?.state == HistoryState.loading
                    ? _Loading(progress: history?.progress)
                    : _invitation(context, history),
              ),
            ),
          ),
        ),
      );
    },
  );

  Widget _invitation(BuildContext context, HistoryView? history) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final failure =
        (history?.state == HistoryState.error ? history?.error : null) ??
        _scope.session.problems.value.messages.lastOrNull;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 448),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          Icon(
            Icons.history,
            size: 24,
            color: context.qnColors.mutedForeground,
          ),
          Text(
            l10n.modeManualEmptyTitle,
            textAlign: TextAlign.center,
            style: text.lg,
          ),
          Text(
            l10n.reviewShellEmptyHint,
            textAlign: TextAlign.center,
            style: text.smMuted,
          ),
          if (failure != null)
            Text(
              failure,
              textAlign: TextAlign.center,
              style: text.sm.copyWith(color: context.qnColors.danger),
            ),
          QnButton(
            label: l10n.fileImport,
            icon: Icons.upload_file,
            variant: QnButtonVariant.primary,
            onPressed: widget.onImport,
          ),
        ],
      ),
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading({required this.progress});

  final HistoryProgressView? progress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final shown = historyProgressDisplay(progress, l10n);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 288),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          QnProgressLabel(
            stage: shown.stage,
            figures: ProgressFigures.of(shown.done, shown.total),
          ),
          QnProgressBar(fraction: shown.fraction, label: shown.stage),
          Text(
            shown.eta ?? l10n.historyEtaEstimating,
            textAlign: TextAlign.center,
            style: context.qnText.monoSmMuted,
          ),
        ],
      ),
    );
  }
}
