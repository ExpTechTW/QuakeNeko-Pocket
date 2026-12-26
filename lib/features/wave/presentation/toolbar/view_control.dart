/// W, S, G and O: how the rows are drawn.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_rows.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_menus.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The views of the selected rows, or of all of them when none or every one is
/// selected.
@immutable
final class ViewChoice {
  /// The choice as [state] has it.
  ViewChoice.of(WorkspaceState state)
    : rows = state.rows.length,
      selected =
          state.selection.isNotEmpty &&
              state.selection.length < state.rows.length
          ? state.selection.length
          : 0,
      _common = commonKind(
        state.rows,
        state.selection.isNotEmpty && state.selection.length < state.rows.length
            ? state.selection
            : [for (final row in state.rows) row.nslc],
      );

  /// How many rows there are.
  final int rows;

  /// How many of them the choice is for; 0 for all.
  final int selected;

  final ({RowKind? kind, bool mixed}) _common;

  /// The view of all the rows it is for, or null.
  RowKind? get kind => _common.kind;

  /// Whether they are drawn in different ways.
  bool get mixed => _common.mixed;

  /// Whether there is a choice between one row and all.
  bool get hasScope => rows > 1;

  /// `All`, or how many are selected.
  String scopeLabel(AppLocalizations l10n) => selected > 0
      ? l10n.waveViewScopeSelected(n: selected)
      : l10n.waveViewScopeAll;
}

/// Draws the rows [ViewChoice] is for as [kind].
void applyView(WorkspaceController workspace, RowKind kind) {
  final state = workspace.state;
  if (ViewChoice.of(state).selected > 0) {
    workspace.setKind(state.selection, kind);
  } else {
    workspace.setAllKind(kind);
  }
}

/// From the selected rows to all, or from all to the first.
void toggleViewScope(WorkspaceController workspace) {
  final state = workspace.state;
  if (ViewChoice.of(state).selected > 0) {
    workspace.clearSelection();
  } else if (state.rows.firstOrNull case final first?) {
    workspace.select(first.nslc);
  }
}

/// The choice on the toolbar's line.
class ViewControl extends StatelessWidget {
  /// The control of [workspace], showing [choice].
  const ViewControl({required this.workspace, required this.choice, super.key});

  /// What it changes.
  final WorkspaceController workspace;

  /// What it shows.
  final ViewChoice choice;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final empty = choice.rows == 0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        QnSegmented<RowKind>(
          semanticLabel: l10n.waveView,
          value: choice.kind,
          reason: empty ? l10n.waveViewNeedRows : null,
          onSelected: empty ? null : (kind) => applyView(workspace, kind),
          segments: [
            for (final kind in viewKinds)
              QnSegment(
                value: kind,
                label: viewLetter(kind),
                semanticLabel: viewName(l10n, kind),
                tooltip: choice.mixed
                    ? '${viewName(l10n, kind)}\n${l10n.waveViewMixed}'
                    : viewName(l10n, kind),
              ),
          ],
        ),
        if (choice.hasScope)
          QnButton(
            label: choice.scopeLabel(l10n),
            variant: choice.selected > 0
                ? QnButtonVariant.secondary
                : QnButtonVariant.ghost,
            tooltip: choice.selected > 0
                ? l10n.waveViewScopeSelectedTip
                : l10n.waveViewScopeAllTip,
            onPressed: () => toggleViewScope(workspace),
          ),
      ],
    );
  }
}

/// The choice inside `⋯`.
List<QnMenuEntry> viewEntries(
  AppLocalizations l10n,
  WorkspaceController workspace,
  ViewChoice choice,
) => [
  QnMenuHeading(
    choice.mixed ? '${l10n.waveView} · ${l10n.waveViewMixed}' : l10n.waveView,
  ),
  for (final kind in viewKinds)
    QnMenuItem(
      label: viewName(l10n, kind),
      detail: viewLetter(kind),
      checked: choice.kind == kind,
      reason: choice.rows == 0 ? l10n.waveViewNeedRows : null,
      onPressed: choice.rows == 0 ? null : () => applyView(workspace, kind),
    ),
  if (choice.hasScope)
    QnMenuItem(
      label: l10n.waveToolbarViewScope,
      detail: choice.scopeLabel(l10n),
      keepOpen: true,
      onPressed: () => toggleViewScope(workspace),
    ),
];
