/// What becomes of the files dropped on the review desk. Port of the drop
/// handler in the desktop's `provider.tsx`.
library;

import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/response_drops.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_desk_controller.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/files/drop_region.dart';
import 'package:quakeneko_pocket/shared/files/file_intake.dart';

/// The page of the review desk, which takes files wherever they are dropped.
class DeskDropRegion extends StatelessWidget {
  /// Around the page [child] of the desk above it.
  const DeskDropRegion({required this.child, super.key});

  /// The page.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final intake = context.read<FileIntake?>();
    return DropRegion(
      hint: AppLocalizations.of(context).intakeDeskRelease,
      onFiles: intake == null
          ? null
          : DeskDrops.attach(context.read<WindowScope>(), intake).take,
      child: child,
    );
  }
}

/// Loads the waveforms and asks about the response files, for as long as the
/// desk is open: its page may be left while the files are copied, read, or
/// waiting for the answer.
final class DeskDrops {
  DeskDrops._(this._scope, this._intake);

  /// The one of [desk], the same every time. It ends with the desk.
  static DeskDrops attach(WindowScope desk, FileIntake intake) =>
      _attached[desk] ??= () {
        final drops = DeskDrops._(desk, intake);
        desk.attach(drops._dispose);
        return drops;
      }();

  static final Expando<DeskDrops> _attached = Expando('desk drops');

  final WindowScope _scope;
  final FileIntake _intake;

  /// The response files that are asked about, each with what gives them back.
  final List<(List<String> paths, VoidCallback release)> _asked = [];
  bool _disposed = false;

  /// Takes the files at [paths]. Completes when the engine has read the
  /// waveforms. They are added to loaded ones and replace anything else, by the
  /// desktop's rule.
  Future<void> take(List<String> paths) async {
    if (_disposed) return;
    final append = _scope.session.mseed.value != null;
    await routeWindowDrop(
      paths,
      engine: _scope.window,
      askResponses: _ask,
      loadWaves: (waves) =>
          ReviewDeskController.attach(_scope).files.load(waves, append: append),
    );
  }

  /// The question may wait for another dialog to close, and outlasts the page.
  /// The files are kept until the page state names them no more.
  void _ask(List<String> paths) {
    if (_disposed) return;
    final workspace = _scope.workspace;
    if (_asked.isEmpty) workspace.addListener(_onWorkspace);
    _asked.add((paths, _intake.hold(paths)));
    workspace.askResponses(paths);
  }

  void _onWorkspace() {
    final state = _scope.workspace.state;
    final waiting = {
      ...state.pendingResponses,
      if (state.modal case ResponseImportModal(:final paths)) ...paths,
    };
    _asked.removeWhere((asked) {
      final (paths, release) = asked;
      if (paths.any(waiting.contains)) return false;
      release();
      return true;
    });
    if (_asked.isEmpty) _scope.workspace.removeListener(_onWorkspace);
  }

  void _dispose() {
    _disposed = true;
    if (_asked.isEmpty) return;
    _scope.workspace.removeListener(_onWorkspace);
    for (final (_, release) in _asked) {
      release();
    }
    _asked.clear();
  }
}
