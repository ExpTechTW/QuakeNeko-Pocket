/// The question before unsaved changes are lost.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The words of an engine message, its key when there are none.
String messageText(AppLocalizations l10n, MessageView message) =>
    desktopText(l10n, message.key, message.args) ?? message.key;

/// `事件 #1、#3 有未儲存的變更。` with 取消, 捨棄 and 儲存後繼續.
class UnsavedPrompt extends StatelessWidget {
  /// Asks about the events [numbers].
  const UnsavedPrompt({
    required this.numbers,
    required this.saving,
    required this.onCancel,
    required this.onDiscard,
    required this.onSave,
    this.note,
    this.message,
    super.key,
  });

  /// The numbers of the events with changes.
  final List<int> numbers;

  /// Whether the saves were sent. Only cancelling is left then.
  final bool saving;

  /// What would lose them, when the page around the question does not say.
  final String? note;

  /// What the engine says about the save, shown while [saving].
  final MessageView? message;

  /// Drops the question.
  final VoidCallback onCancel;

  /// Loses the changes.
  final VoidCallback onDiscard;

  /// Saves them first.
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final muted = context.qnText.smMuted;
    final events = numbers.map((n) => '#$n').join(l10n.confirmSeparator);
    final said = message;
    return QnModalFrame(
      title: l10n.confirmTitle,
      onClose: onCancel,
      actions: [
        QnButton(
          label: l10n.confirmCancel,
          variant: QnButtonVariant.ghost,
          onPressed: onCancel,
        ),
        QnButton(
          label: l10n.confirmDiscard,
          variant: QnButtonVariant.destructive,
          reason: l10n.eventBusy,
          onPressed: saving ? null : onDiscard,
        ),
        QnButton(
          label: l10n.confirmSaveContinue,
          variant: QnButtonVariant.primary,
          busy: saving,
          reason: l10n.eventBusy,
          onPressed: saving ? null : onSave,
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Text(
            numbers.length > 1
                ? l10n.confirmUnsavedMany(events: events)
                : l10n.confirmUnsavedOne(events: events),
          ),
          if (note case final note?) Text(note, style: muted),
          if (saving && said != null)
            Text(messageText(l10n, said), style: muted),
        ],
      ),
    );
  }
}
