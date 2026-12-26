import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/features/review/domain/unsaved.dart';

void main() {
  EventView view({
    String current = 'a',
    bool dirty = false,
    Set<String> edited = const {},
  }) => EventView.fromJson({
    'current_id': current,
    'dirty': dirty,
    'events': [
      for (final (i, id) in const ['a', 'b', 'c'].indexed)
        {'id': id, 'number': i + 1, 'dirty': edited.contains(id)},
    ],
  });

  const save = EventCommand.saveEvent();

  test('saves the current event as it is', () {
    expect(saveCommands(view(dirty: true)), [save]);
    expect(saveCommands(view(edited: {'a'})), [save]);
  });

  test('selects the others first', () {
    expect(saveCommands(view(edited: {'a', 'c'})), [
      save,
      EventCommand.selectEvent('c'),
      save,
    ]);
  });

  test('saves only the events asked about, and comes back', () {
    final event = view(dirty: true, edited: {'b', 'c'});
    expect(saveCommands(event, ids: {'b'}, keepCurrent: true), [
      EventCommand.selectEvent('b'),
      save,
      EventCommand.selectEvent('a'),
    ]);
    expect(saveCommands(event, ids: {'a'}, keepCurrent: true), [save]);
  });

  test('has nothing to send without edits', () {
    expect(saveCommands(view()), isEmpty);
  });
}
