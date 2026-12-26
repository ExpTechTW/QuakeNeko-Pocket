/// Display settings changed from the wave pane.
library;

import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';

/// Applies [change] to the display settings. A refusal is logged as [what]:
/// the control shows the engine's value either way.
Future<void> saveDisplay(
  ConfigMirror config,
  DisplaySettings Function(DisplaySettings display) change, {
  required String what,
}) async {
  try {
    await config.updateDisplay(change);
  } catch (error, stackTrace) {
    Log.handle(error, stackTrace, '$what was not saved');
  }
}
