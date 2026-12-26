/// What to do with instrument response files the user chose.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/response_drops.dart';
import 'package:quakeneko_pocket/core/display/secret_text.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';
import 'package:quakeneko_pocket/features/settings/domain/engine_text.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Asks whether [paths] are used until the app ends or go into the library,
/// imports them, and shows the counts.
///
/// Closing it before that imports nothing. Everything it needs is an argument:
/// a page without a workspace asks the same question.
class ResponseImportDialog extends StatefulWidget {
  /// The question about [paths].
  const ResponseImportDialog({
    required this.paths,
    required this.engine,
    required this.onClose,
    super.key,
  });

  /// The chosen files.
  final List<String> paths;

  /// Where they are imported.
  final EngineWindow engine;

  /// Closes the dialog.
  final VoidCallback onClose;

  @override
  State<ResponseImportDialog> createState() => _ResponseImportDialogState();
}

class _ResponseImportDialogState extends State<ResponseImportDialog> {
  ResponseUse _use = ResponseUse.temporary;
  bool _busy = false;
  bool _done = false;
  ResponseImportStats? _stats;
  String? _error;

  Future<void> _import() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final stats = await importDroppedResponses(
        widget.engine,
        widget.paths,
        _use,
      );
      if (!mounted) return;
      setState(() {
        _done = true;
        _stats = stats;
      });
    } on Object catch (error) {
      if (mounted) setState(() => _error = engineText(error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final files = droppedFilesLabel(widget.paths, l10n.confirmSeparator);
    return QnModalFrame(
      title: l10n.responsesUseTitle,
      closeLabel: l10n.actionClose,
      onClose: widget.onClose,
      actions: [
        if (_done)
          QnButton(
            label: l10n.actionDone,
            variant: QnButtonVariant.primary,
            onPressed: widget.onClose,
          )
        else
          QnButton(
            label: l10n.actionNext,
            variant: QnButtonVariant.primary,
            busy: _busy,
            reason: l10n.filesReading,
            onPressed: _busy ? null : () => unawaited(_import()),
          ),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Text(
            l10n.responsesUseFiles(count: files.count, names: files.names),
            style: context.qnText.smMuted,
          ),
          if (_done)
            ..._result(l10n)
          else ...[
            for (final (use, icon, title, hint) in [
              (
                ResponseUse.temporary,
                Icons.schedule,
                l10n.responsesUseTemporary,
                l10n.responsesUseTemporaryHint,
              ),
              (
                ResponseUse.saved,
                Icons.storage,
                l10n.responsesUseSaved,
                l10n.responsesUseSavedHint,
              ),
            ])
              _Option(
                icon: icon,
                title: title,
                hint: hint,
                selected: use == _use,
                reason: l10n.filesReading,
                onSelected: _busy ? null : () => setState(() => _use = use),
              ),
            if (_error case final error?) QnFieldNote(message: error),
          ],
        ],
      ),
    );
  }

  List<Widget> _result(AppLocalizations l10n) => [
    QnFieldNote(
      level: StatusLevel.ok,
      message: [
        switch (_use) {
          ResponseUse.temporary => l10n.responsesTemporaryTitle,
          ResponseUse.saved => l10n.responsesSectionTitle,
        },
        if (_stats case final stats?)
          l10n.responsesImportResult(
            files: '${stats.filesScanned}',
            added: '${stats.added}',
            replaced: '${stats.replaced}',
          ),
      ].join('\n'),
    ),
    for (final line in _stats?.errors ?? const <String>[])
      Text(
        maskSecrets(line),
        style: context.qnText.micro.copyWith(color: context.qnColors.warn),
      ),
  ];
}

class _Option extends StatelessWidget {
  const _Option({
    required this.icon,
    required this.title,
    required this.hint,
    required this.selected,
    required this.reason,
    required this.onSelected,
  });

  final IconData icon;
  final String title;
  final String hint;
  final bool selected;
  final String reason;
  final VoidCallback? onSelected;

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
