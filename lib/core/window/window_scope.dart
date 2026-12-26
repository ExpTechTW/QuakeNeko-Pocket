/// Everything one window's pages share: the engine, what it said, its settings,
/// its frames, and the page's own state.
///
/// The desktop has a webview per window and a provider inside each. Here both
/// windows are in one app, so what belongs to a window has to be one object:
/// a widget that mixed the monitor wall's session with the desk's workspace
/// would show one window's event over the other's waves.
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/frame/frame_store.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/engine/session/boot_cache.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/realtime/app_time.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/core/window/event_load_sync.dart';
import 'package:quakeneko_pocket/core/workspace/layout_sync.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_layout.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

export 'package:quakeneko_pocket/core/window/event_actions.dart';

/// One window, from when its engine opens to when it closes.
///
/// It outlives the pages: leaving the desk's page for the monitor wall keeps
/// the desk's edits, its running job and the event it is about to open.
final class WindowScope {
  WindowScope._({
    required this.mode,
    required this.window,
    required WorkspaceState Function(BootCache? boot) initial,
    BootStorage? storage,
    ({double t0, double t1})? range,
  }) : session = EngineSession(notices: window.notices, invoke: window.invoke),
       frames = FrameStore()..listen(window.frames),
       desk = mode == WindowMode.desk ? ReviewDesk(range: range) : null {
    // After the session, always: a waiting hand-off goes to the first listener
    // of the notices and is not sent again.
    config = ConfigMirror(
      notices: window.notices,
      invoke: window.invoke,
      storage: storage,
    );
    workspace = WorkspaceController(
      initial: initial(config.boot),
      now: () => now,
    );
    events = EventActions(
      mode: mode,
      window: window,
      session: session,
      workspace: workspace,
    );
    _loads = EventLoadSync(
      session: session,
      events: events,
      workspace: workspace,
    );
    _notices = session.notices.listen(_onNotice);
    if (desk case final desk?) {
      _reviews = session.reviews.listen(desk.handOver);
    }
  }

  /// The monitor wall on [window].
  ///
  /// [storage] holds the look of the first frame. [folded] starts with both
  /// side panels folded, until the user's own layout is known. [time] is the
  /// app's clock, which follows this engine's.
  factory WindowScope.live(
    EngineWindow window, {
    required bool folded,
    BootStorage? storage,
    EngineTimeSource? time,
  }) {
    final scope = WindowScope._(
      mode: WindowMode.live,
      window: window,
      storage: storage,
      initial: (boot) {
        final fresh = WorkspaceState.monitor(folded: folded);
        final layout = boot?.workspace;
        return layout == null ? fresh : readLayout(layout, fresh);
      },
    );
    return scope
      .._seedSpan()
      .._keepLayout()
      .._followClock(time);
  }

  /// The review desk on [window], empty. It opens on its data tab, because
  /// loading data is the first thing to do there. [range] is the first query's
  /// window.
  ///
  /// Its layout is not kept: it opens the same way every time.
  factory WindowScope.desk(
    EngineWindow window, {
    ({double t0, double t1})? range,
  }) => WindowScope._(
    mode: WindowMode.desk,
    window: window,
    range: range,
    initial: (_) => WorkspaceState.desk(),
  );

  /// Monitor wall or review desk.
  final WindowMode mode;

  /// Its engine.
  final EngineWindow window;

  /// What the engine said.
  final EngineSession session;

  /// The settings. One store, mirrored once per window.
  late final ConfigMirror config;

  /// The latest wave and helicorder frames.
  final FrameStore frames;

  /// The page's state.
  late final WorkspaceController workspace;

  /// Event commands.
  late final EventActions events;

  /// The desk's own state, null on the monitor wall.
  final ReviewDesk? desk;

  late final EventLoadSync _loads;
  late final StreamSubscription<Notice> _notices;
  StreamSubscription<Object?>? _reviews;
  LayoutSync? _layout;
  final List<VoidCallback> _onDispose = [];
  bool _disposed = false;

  /// Keeps the monitor wall's layout; null on the desk. A settings import
  /// holds it.
  LayoutSync? get layout => _layout;

  /// The engine's clock, UTC epoch seconds. Until the engine has told it, the
  /// app's own calibrated clock.
  double get now =>
      session.engineNow ??
      frames.engineNow ??
      AppTime.utc.microsecondsSinceEpoch / Duration.microsecondsPerSecond;

  /// Runs [dispose] when this window closes: for a feature's logic that has to
  /// go on while its page is not on screen.
  void attach(VoidCallback dispose) => _onDispose.add(dispose);

  /// Ends everything here. The engine itself belongs to the hub.
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    for (final dispose in _onDispose.reversed) {
      dispose();
    }
    unawaited(_notices.cancel());
    unawaited(_reviews?.cancel());
    // Saves a change still waiting, so before the mirror it is sent through.
    _layout?.stop();
    _loads.dispose();
    events.dispose();
    workspace.dispose();
    desk?.dispose();
    frames.dispose();
    config.dispose();
    session.dispose();
  }

  void _onNotice(Notice notice) {
    switch (notice) {
      case MseedLoadedNotice(:final mseed):
        _showLoaded(mseed.channels, mseed.t0, mseed.t1);
      case HistoryNotice(
        history: HistoryView(
          state: HistoryState.ready,
          :final channels,
          :final t0,
          :final t1,
        ),
      ):
        _showLoaded(channels, t0, t1);
      case _:
    }
  }

  void _showLoaded(List<Nslc> channels, double? t0, double? t1) =>
      workspace.showLoaded(
        [for (final channel in channels) channel.key],
        t0: t0,
        t1: t1,
      );

  /// Opens on the span the settings ask for, unless the user moved first.
  void _seedSpan() {
    final untouched = workspace.state.window;
    void seed() {
      final span = config.startupSpanS;
      if (span == null) return;
      config.removeListener(seed);
      workspace.seedLiveSpan(span, untouched: untouched);
    }

    config.addListener(seed);
    seed();
  }

  void _keepLayout() {
    int? revision() =>
        config.ready ? config.view.revisionOf(SectionName.workspace) : null;
    final layout = _layout = LayoutSync(
      controller: workspace,
      views: config,
      revision: revision,
      load: () async {
        final view = await config.fetch(includeWorkspace: true);
        final revision = view.revisionOf(SectionName.workspace);
        // A store that never kept a layout answers the desktop's default one,
        // with a panel open. That is nobody's choice, and on a phone the panel
        // would cover the waves at the first start.
        final doc = revision == 0 ? null : view.workspace;
        if (doc != null) config.cacheWorkspace(doc);
        return (doc: doc, revision: revision);
      },
      save: (doc, baseRevision) async {
        final view = await config.setWorkspace(doc, baseRevision: baseRevision);
        config.cacheWorkspace(doc);
        return view.revisionOf(SectionName.workspace);
      },
    );
    // The system may end the app without another word once it is hidden.
    final lifecycle = AppLifecycleListener(onHide: layout.flush);
    attach(lifecycle.dispose);
  }

  void _followClock(EngineTimeSource? time) {
    if (time == null) return;
    final stats = session.stats;
    void follow() {
      final ntp = stats.value.ntp;
      time.update(
        offset: Duration(
          microseconds: (ntp.offsetS * Duration.microsecondsPerSecond).round(),
        ),
        synced: ntp.synced,
      );
    }

    stats.addListener(follow);
    attach(() => stats.removeListener(follow));
  }
}

/// Puts [scope] and its parts above a page: `context.read<EngineSession>()`
/// and the rest are the window's own.
///
/// The parts are provided as they are. A widget that draws one of them listens
/// to the slice it needs (`session.event`, `config.display`,
/// `workspace.slice`), and not to the whole.
List<SingleChildWidget> windowProviders(WindowScope scope) => [
  Provider<WindowScope>.value(value: scope),
  ChangeNotifierProvider<EngineSession>.value(value: scope.session),
  ChangeNotifierProvider<ConfigMirror>.value(value: scope.config),
  ChangeNotifierProvider<WorkspaceController>.value(value: scope.workspace),
  Provider<FrameStore>.value(value: scope.frames),
  Provider<EventActions>.value(value: scope.events),
  if (scope.desk case final desk?)
    ChangeNotifierProvider<ReviewDesk>.value(value: desk),
];
