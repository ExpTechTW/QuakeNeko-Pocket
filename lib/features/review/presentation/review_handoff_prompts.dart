/// What a page shows while a review desk opens, asks or fails.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/features/review/presentation/open_desks.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_handoff.dart';
import 'package:quakeneko_pocket/features/review/presentation/unsaved_prompt.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Draws what [handoff] says over [child], a page.
///
/// Every page a desk can be asked for from has its own. Only the one in front
/// draws, so that a question is never behind a page or there twice.
class ReviewHandoffPrompts extends StatelessWidget {
  /// The questions of [handoff], whose desks are [host]'s.
  const ReviewHandoffPrompts({
    required this.handoff,
    required this.host,
    required this.child,
    super.key,
  });

  /// What was asked of the desks.
  final ReviewHandoff handoff;

  /// The desks' owner.
  final DeskHost host;

  /// The page.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final front = ModalRoute.isCurrentOf(context) ?? true;
    return ValueListenableBuilder(
      valueListenable: handoff,
      child: child,
      builder: (context, state, page) => QnModalHost(
        onClose: handoff.cancel,
        modal: front ? _modal(context, state) : null,
        child: Stack(
          fit: StackFit.expand,
          children: [
            page!,
            if (front &&
                state.step == HandoffStep.opening &&
                state.request is! CloseDeskRequest)
              const _Opening(),
          ],
        ),
      ),
    );
  }

  Widget? _modal(BuildContext context, HandoffState state) {
    final l10n = AppLocalizations.of(context);
    switch (state.step) {
      case HandoffStep.idle || HandoffStep.opening:
        return null;
      case HandoffStep.choosing:
        return _DeskChoice(handoff: handoff, host: host);
      case HandoffStep.asking || HandoffStep.saving:
        final desk = state.desk;
        Widget prompt(EventView? event) => UnsavedPrompt(
          numbers: state.unsaved,
          saving: state.step == HandoffStep.saving,
          // The page behind is that desk's own, or it is one of several.
          note: desk == null || state.request is CloseDeskRequest
              ? l10n.reviewDeskUnsavedClose
              : l10n.desksUnsavedClose(desk: roleChipOf(l10n, desk).name),
          message: event?.message,
          onCancel: handoff.cancel,
          onDiscard: handoff.discard,
          onSave: handoff.saveAndContinue,
        );
        if (desk == null || !host.desks.contains(desk)) return prompt(null);
        return ValueListenableBuilder(
          valueListenable: desk.session.event,
          builder: (context, event, _) => prompt(event),
        );
      case HandoffStep.failed:
        final error = state.error;
        return QnModalFrame(
          title: l10n.reviewDeskFailedTitle,
          onClose: handoff.cancel,
          actions: [
            QnButton(
              label: l10n.confirmCancel,
              variant: QnButtonVariant.ghost,
              onPressed: handoff.cancel,
            ),
            QnButton(
              label: l10n.catalogRetry,
              variant: QnButtonVariant.primary,
              onPressed: handoff.retry,
            ),
          ],
          child: Text(
            l10n.reviewDeskFailed(
              error: error is EngineCommandException ? error.message : '$error',
            ),
          ),
        );
    }
  }
}

/// Which desk closes for the one that was asked for. One with unsaved changes
/// is asked about before it does.
class _DeskChoice extends StatelessWidget {
  const _DeskChoice({required this.handoff, required this.host});

  final ReviewHandoff handoff;
  final DeskHost host;

  @override
  Widget build(BuildContext context) => OpenDesks(
    host: host,
    builder: (context) {
      final l10n = AppLocalizations.of(context);
      final colors = context.qnColors;
      return QnModalFrame(
        title: l10n.desksFullTitle,
        onClose: handoff.cancel,
        actions: [
          QnButton(
            label: l10n.confirmCancel,
            variant: QnButtonVariant.ghost,
            onPressed: handoff.cancel,
          ),
        ],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.desksFull(n: '${host.desks.length}')),
            const SizedBox(height: 8),
            for (final desk in host.desks)
              if (roleChipOf(l10n, desk) case final chip)
                QnListRow(
                  key: ValueKey(desk.window.label),
                  title: chip.name,
                  semanticLabel: '${l10n.reviewDeskClose} ${chip.text}',
                  onTap: () => handoff.makeRoom(desk),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 8,
                    children: [
                      if (chip.mark case final mark?)
                        Text(
                          mark,
                          style: context.qnText.sm.copyWith(color: colors.warn),
                        ),
                      Icon(
                        Icons.close,
                        size: context.qnDensity.icon,
                        color: colors.mutedForeground,
                      ),
                    ],
                  ),
                ),
          ],
        ),
      );
    },
  );
}

/// `正在開啟審閱台…`: the page under it stays usable.
class _Opening extends StatelessWidget {
  const _Opening();

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    return IgnorePointer(
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: colors.panel,
            borderRadius: QnRadius.all,
            border: Border.all(color: colors.border),
            boxShadow: qnFloatingShadow,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              const QnSpinner(),
              Flexible(
                child: Text(
                  AppLocalizations.of(context).reviewDeskOpening,
                  style: context.qnText.ui,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
