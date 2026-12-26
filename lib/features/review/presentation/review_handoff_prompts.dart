/// What a page shows while the review desk opens, asks or fails.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_handoff.dart';
import 'package:quakeneko_pocket/features/review/presentation/unsaved_prompt.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Draws what [handoff] says over [child], a page.
///
/// Every page the desk can be asked for from has its own. Only the one in front
/// draws, so that a question is never behind a page or there twice.
class ReviewHandoffPrompts extends StatelessWidget {
  /// The questions of [handoff], whose desk is [host]'s.
  const ReviewHandoffPrompts({
    required this.handoff,
    required this.host,
    required this.child,
    super.key,
  });

  /// What was asked of the desk.
  final ReviewHandoff handoff;

  /// The desk's owner.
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
      case HandoffStep.asking || HandoffStep.saving:
        Widget prompt(EventView? event) => UnsavedPrompt(
          numbers: state.unsaved,
          saving: state.step == HandoffStep.saving,
          note: state.request is CloseDeskRequest
              ? l10n.reviewDeskUnsavedClose
              : l10n.reviewDeskUnsavedReplace,
          message: event?.message,
          onCancel: handoff.cancel,
          onDiscard: handoff.discard,
          onSave: handoff.saveAndContinue,
        );
        final desk = host.desk;
        if (desk == null) return prompt(null);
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
