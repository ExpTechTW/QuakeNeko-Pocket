/// What the review desk does by itself, for as long as it is open.
library;

import 'dart:async';

import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/review/presentation/file_import.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_query.dart';

/// The logic of one open desk that must not wait for a page.
///
/// Each hand-off shows the data tab, and the history query loads it. Files that
/// load become what the data chip names. A catalogue earthquake is looked up
/// once the catalogue lists it, which may be after the hand-off.
final class ReviewDeskController {
  ReviewDeskController._(this._scope) : _desk = _scope.desk! {
    _desk.addListener(_onDesk);
    _scope.session.catalog.addListener(_resolve);
    _notices = _scope.session.notices.listen((notice) {
      if (notice is MseedLoadedNotice) _desk.setScope(const DeskFileScope());
    });
    // Not here: this may be in the middle of a build. Before the query's own
    // start, which takes the waiting hand-off.
    scheduleMicrotask(() {
      if (!_disposed) _onDesk();
    });
    history = HistoryQuery(_scope);
    files = FileImport(_scope);
  }

  /// The controller of [desk], the same one every time.
  ///
  /// Give this to `DeskHost.onOpen`: a hand-off then loads even when the desk's
  /// page was never shown. It ends with the desk.
  static ReviewDeskController attach(WindowScope desk) =>
      _attached[desk] ??= () {
        final controller = ReviewDeskController._(desk);
        desk.attach(controller._dispose);
        return controller;
      }();

  static final Expando<ReviewDeskController> _attached = Expando(
    'review desk controller',
  );

  final WindowScope _scope;
  final ReviewDesk _desk;
  late final StreamSubscription<Notice> _notices;
  int _shown = 0;
  bool _disposed = false;

  /// The desk's history query.
  late final HistoryQuery history;

  /// The desk's file import.
  late final FileImport files;

  /// A catalogue row's window [t0]–[t1] for the query, for the inspector's
  /// 目錄 list. Does nothing while 檔案 shows: the user works with files.
  void pickTime(double t0, double t1) {
    if (!t0.isFinite || !t1.isFinite || t1 <= t0) return;
    if (_desk.source != DeskSource.history) return;
    _desk.setPickTime(t0, t1);
    _scope.workspace.setLeft(tab: LeftTab.data, collapsed: false);
  }

  void _onDesk() {
    // Read before the query takes it: a request is gone once it loads.
    final request = _desk.request;
    if (request != null && request.seq != _shown) {
      _shown = request.seq;
      _scope.workspace.showHandOffLayout();
    }
    _resolve();
  }

  void _resolve() {
    final reference = _desk.reference;
    if (reference == null || reference.origin != null) return;
    final items = _scope.session.catalog.value?.items ?? const <CatalogItem>[];
    for (final item in items) {
      if (item.id == reference.id) return _desk.resolveReference(item);
    }
  }

  void _dispose() {
    _disposed = true;
    _desk.removeListener(_onDesk);
    _scope.session.catalog.removeListener(_resolve);
    unawaited(_notices.cancel());
    history.dispose();
    files.dispose();
  }
}
