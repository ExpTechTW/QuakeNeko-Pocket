/// The dialog of a window, for each kind its page state can hold.
library;

import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/share_image_dialog.dart';
import 'package:quakeneko_pocket/features/channel/presentation/channel_details_dialog.dart';
import 'package:quakeneko_pocket/features/review/presentation/confirm_modals.dart';
import 'package:quakeneko_pocket/features/settings/presentation/response_import_dialog.dart';
import 'package:quakeneko_pocket/shared/files/file_intake.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Asks how to use the response files [paths], from a page over a window.
///
/// A page has no window state of its own to hold the question. Files that came
/// from another app are kept until it is closed.
Future<void> askResponses(BuildContext context, List<String> paths) {
  final engine = context.read<WindowScope>().window;
  final release = holdFiles(context, paths);
  return showQnModal<void>(
    context,
    builder: (_, close) =>
        ResponseImportDialog(paths: paths, engine: engine, onClose: close),
  ).whenComplete(release);
}

/// The dialog of [modal] in the window of [context].
Widget windowModal(BuildContext context, WorkspaceModal modal) {
  final scope = context.read<WindowScope>();
  final close = scope.workspace.closeModal;
  return switch (modal) {
    ConfirmModal() ||
    ConfirmAutopickModal() ||
    DeleteAutoModal() => reviewModal(modal)!,
    ShareReportModal(:final waitAutoId) => ShareReportDialog(
      waitAutoId: waitAutoId,
      onClose: close,
    ),
    ShareIntensityModal(:final scale, :final t0, :final t1) =>
      ShareIntensityDialog(scale: scale, t0: t0, t1: t1, onClose: close),
    ChannelDetailsModal(:final nslc, :final t0, :final t1) =>
      ChannelDetailsDialog(nslc: nslc, t0: t0, t1: t1, onClose: close),
    // Another choice of files is another question.
    ResponseImportModal(:final paths) => ResponseImportDialog(
      key: ValueKey(paths.join('\n')),
      paths: paths,
      engine: scope.window,
      onClose: close,
    ),
  };
}
