/// The questions of the page's modal slot: before edits are lost, before an
/// automatic pick clears manual ones, before an automatic event is deleted.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart' show dash;
import 'package:quakeneko_pocket/core/display/event_list.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/review/domain/unsaved.dart';
import 'package:quakeneko_pocket/features/review/presentation/unsaved_prompt.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The dialog of [modal] when it is one of the review questions, else null: the
/// app asks each feature for its own.
Widget? reviewModal(WorkspaceModal modal) => switch (modal) {
  ConfirmModal(:final then) => ConfirmDiscard(then: then),
  ConfirmAutopickModal(:final manualCount, :final command) => ConfirmAutoPick(
    manualCount: manualCount,
    command: command,
  ),
  DeleteAutoModal(:final id) => ConfirmDeleteAuto(id: id),
  _ => null,
};

/// Asks before [then] loses edits.
///
/// 儲存後繼續 saves the events it would lose, waits until none has edits, and
/// then runs it.
class ConfirmDiscard extends StatefulWidget {
  /// About [then].
  const ConfirmDiscard({required this.then, super.key});

  /// What the user asked for.
  final ConfirmAction then;

  @override
  State<ConfirmDiscard> createState() => _ConfirmDiscardState();
}

class _ConfirmDiscardState extends State<ConfirmDiscard> {
  late final EngineSession _session = context.read<EngineSession>();
  late final WorkspaceController _workspace = context
      .read<WorkspaceController>();
  late final EventActions _events = context.read<EventActions>();

  /// As it was asked: the saves clear the flags one by one.
  late final List<int> _numbers = dirtyNumbers(_event, _ids);
  bool _saving = false;

  EventView? get _event => _session.event.value;

  Set<String>? get _ids => switch (widget.then) {
    RemoveEvent(:final id) => {id},
    ClearWorkspace() => null,
  };

  @override
  void initState() {
    super.initState();
    _session.event.addListener(_onEvent);
  }

  @override
  void dispose() {
    _session.event.removeListener(_onEvent);
    super.dispose();
  }

  void _onEvent() {
    if (_saving && dirtyNumbers(_event, _ids).isEmpty) _finish();
  }

  void _finish() {
    _saving = false;
    _events.send(widget.then);
    _workspace.closeModal();
  }

  void _save() {
    final event = _event;
    if (event == null) return;
    setState(() => _saving = true);
    final then = widget.then;
    unawaited(
      _events.sequence(
        saveCommands(
          event,
          ids: _ids,
          keepCurrent: then is RemoveEvent && then.id != event.currentId,
        ),
      ),
    );
    // Saved elsewhere while the question was open.
    _onEvent();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: _session.event,
    builder: (context, event, _) => UnsavedPrompt(
      numbers: _numbers,
      saving: _saving,
      message: event?.message,
      onCancel: _workspace.closeModal,
      onDiscard: _finish,
      onSave: _save,
    ),
  );
}

/// Asks before [command] clears [manualCount] picks made by hand.
class ConfirmAutoPick extends StatelessWidget {
  /// About [command].
  const ConfirmAutoPick({
    required this.manualCount,
    required this.command,
    super.key,
  });

  /// How many picks would go.
  final int manualCount;

  /// The automatic pick to run.
  final EventCommand command;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final workspace = context.read<WorkspaceController>();
    return QnModalFrame(
      title: l10n.confirmAutopickTitle,
      onClose: workspace.closeModal,
      actions: [
        QnButton(
          label: l10n.confirmCancel,
          variant: QnButtonVariant.ghost,
          onPressed: workspace.closeModal,
        ),
        QnButton(
          label: l10n.confirmAutopickConfirm,
          variant: QnButtonVariant.destructive,
          onPressed: () {
            final events = context.read<EventActions>();
            workspace.closeModal();
            unawaited(
              events.sequence([const EventCommand.clearWorkspace(), command]),
            );
          },
        ),
      ],
      child: Text(
        l10n.confirmAutopickBody(n: '$manualCount'),
        style: context.qnText.ui.copyWith(
          color: context.qnColors.mutedForeground,
        ),
      ),
    );
  }
}

/// Asks before the automatic event [id] and its record are deleted.
class ConfirmDeleteAuto extends StatefulWidget {
  /// About the automatic event [id].
  const ConfirmDeleteAuto({required this.id, super.key});

  /// The monitor's id.
  final String id;

  @override
  State<ConfirmDeleteAuto> createState() => _ConfirmDeleteAutoState();
}

class _ConfirmDeleteAutoState extends State<ConfirmDeleteAuto> {
  bool _deleting = false;

  /// As it was when asked. The monitor goes on revising events.
  late final AutoEventItem? _item = context
      .read<EngineSession>()
      .autoEvents
      .value
      .where((item) => item.id == widget.id)
      .firstOrNull;

  Future<void> _delete() async {
    setState(() => _deleting = true);
    final workspace = context.read<WorkspaceController>();
    final window = context.read<WindowScope>().window;
    try {
      await window.monitor(MonitorCommand.delete(widget.id).toJson());
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'the automatic event was not deleted');
    }
    if (mounted) workspace.closeModal();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final close = context.read<WorkspaceController>().closeModal;
    final item = _item;
    return QnModalFrame(
      title: l10n.monitorDeleteTitle,
      onClose: _deleting ? null : close,
      actions: [
        QnButton(
          label: l10n.confirmCancel,
          variant: QnButtonVariant.ghost,
          reason: l10n.eventBusy,
          onPressed: _deleting ? null : close,
        ),
        QnButton(
          label: l10n.monitorDeleteConfirm,
          variant: QnButtonVariant.destructive,
          busy: _deleting,
          reason: l10n.eventBusy,
          onPressed: _deleting ? null : () => unawaited(_delete()),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Text(l10n.monitorDeleteBody),
          if (item != null) _AutoEventSummary(item),
        ],
      ),
    );
  }
}

class _AutoEventSummary extends StatelessWidget {
  const _AutoEventSummary(this.item);

  final AutoEventItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final offset = context.select<ConfigMirror, int>(
      (config) => config.general.value.timezone.offsetSeconds,
    );
    final mono = context.qnText.monoSm;
    final muted = context.qnText.monoSmMuted;
    final magnitude = magnitudeBadge(item.magnitude);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: colors.raised.withValues(alpha: 0.6),
        borderRadius: QnRadius.all,
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 2,
        children: [
          Row(
            spacing: 8,
            children: [
              Text(
                magnitude,
                style: magnitude == dash
                    ? muted
                    : mono.copyWith(fontWeight: FontWeight.w500),
              ),
              Expanded(
                child: Text(
                  originStamp(item.origin.time, offset),
                  style: muted,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text('r${item.revision}', style: muted),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: Text(
                  placeText(item),
                  style: muted,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                '${autoDepthText(item.origin.depthKm)} · ${picksText(item)}',
                style: muted,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
