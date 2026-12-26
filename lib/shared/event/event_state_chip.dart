import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Whether an event is empty, unsaved, or saved and in which file.
class EventStateChip extends StatelessWidget {
  /// The state of [event].
  const EventStateChip(this.event, {super.key});

  /// Null before the engine sent one.
  final EventView? event;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final (:state, :name) = headerChip(event);
    final dirty = state == ChipState.dirty;
    return Tooltip(
      message: name ?? '',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: colors.raised,
          borderRadius: QnRadius.all,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 4,
          children: [
            Flexible(
              child: Text.rich(
                TextSpan(
                  text: switch (state) {
                    ChipState.empty => l10n.eventpanelEmpty,
                    ChipState.saved => l10n.eventpanelSaved,
                    ChipState.dirty ||
                    ChipState.clean => l10n.eventpanelUnsaved,
                  },
                  children: [
                    if (state == ChipState.saved)
                      TextSpan(text: ' $name', style: text.monoSmMuted),
                  ],
                ),
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: dirty ? text.sm : text.smMuted,
              ),
            ),
            // The word says it too.
            if (dirty)
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.accent,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
