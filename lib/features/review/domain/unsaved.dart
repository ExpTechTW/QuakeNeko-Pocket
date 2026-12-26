/// Saving what a question about unsaved changes is about.
library;

import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';

/// The commands that save the events of [view] with edits, all of them or only
/// those of [ids]. One that is not current is selected first, because the engine
/// saves the current one.
///
/// [keepCurrent] goes back to the current event at the end when that moved away
/// from it.
List<EventCommand> saveCommands(
  EventView view, {
  Set<String>? ids,
  bool keepCurrent = false,
}) {
  final current = view.currentId;
  final targets = [
    for (final item in view.events)
      if ((ids == null || ids.contains(item.id)) &&
          (item.dirty || (item.id == current && view.dirty)))
        item.id,
  ];
  return [
    for (final id in targets) ...[
      if (id != current) EventCommand.selectEvent(id),
      const EventCommand.saveEvent(),
    ],
    if (keepCurrent && targets.any((id) => id != current))
      EventCommand.selectEvent(current),
  ];
}
