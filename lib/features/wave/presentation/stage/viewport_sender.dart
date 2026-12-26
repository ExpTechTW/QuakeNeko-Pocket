/// Asks the engine for what the wave pane shows.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';

/// The viewport of the wave pane.
const String waveViewport = 'main';

/// Keeps the engine's viewport the one the page shows: its rows, window,
/// filter, zone and width.
///
/// A change waits a moment for the next one, so a choice that changes several
/// things is one request. While a finger moves the plot there is always a next
/// one, so a request goes out in between all the same: the trace fills in while
/// it is dragged and not only when the finger rests.
final class ViewportSender {
  /// The sender for [scope]'s wave pane.
  ViewportSender(WindowScope scope)
    : _window = scope.window,
      _workspace = scope.workspace,
      _config = scope.config {
    _changes = Listenable.merge([
      _workspace.slice((state) => state.rows),
      _workspace.slice((state) => state.window),
      _workspace.slice((state) => state.filter),
      _config.display,
      _config.channelOverrides,
      _config.general,
    ])..addListener(_changed);
  }

  static const Duration _wait = Duration(milliseconds: 40);
  static const Duration _longest = Duration(milliseconds: 120);

  final EngineWindow _window;
  final WorkspaceController _workspace;
  final ConfigMirror _config;
  late final Listenable _changes;
  ({double device, double logical}) _width = (device: 0, logical: 0);
  ViewportSpec? _sent;
  Timer? _soon;
  Timer? _latest;
  bool _disposed = false;

  /// The plot's width in device pixels and in logical ones.
  void resize({required double device, required double logical}) {
    final next = (device: device, logical: logical);
    if (next == _width) return;
    _width = next;
    _changed();
  }

  void _changed() {
    if (_disposed) return;
    _soon?.cancel();
    _soon = Timer(_wait, _send);
    _latest ??= Timer(_longest, _send);
  }

  void _send() {
    _soon?.cancel();
    _latest?.cancel();
    _soon = null;
    _latest = null;
    if (!(_width.device > 0)) return;
    final spec = _spec();
    if (spec == _sent) return;
    _sent = spec;
    unawaited(
      _window.setViewport(spec.toJson()).catchError((
        Object error,
        StackTrace stackTrace,
      ) {
        // The next change is sent whatever it is.
        _sent = null;
        Log.handle(error, stackTrace, 'the wave viewport was refused');
      }),
    );
  }

  ViewportSpec _spec() {
    final state = _workspace.state;
    final display = _config.display.value;
    final own = _config.channelOverrides.value.spectroWindowS;
    return ViewportSpec(
      id: waveViewport,
      rows: [
        for (final row in state.rows)
          if (Nslc.tryParse(row.nslc) case final nslc?)
            RowSpec(
              nslc: nslc,
              kind: row.kind,
              spectroWindowS: row.kind == RowKind.spectrogram
                  ? own[row.nslc] ?? display.spectroWindowS
                  : null,
            ),
      ],
      window: state.window,
      pxWidth: _width.device,
      display: DisplayOptions(
        utcOffsetSecs: _config.general.value.timezone.offsetSeconds,
        filter: state.filter,
        axisPxWidth: _width.logical,
      ),
    );
  }

  /// Takes the viewport away from the engine.
  void dispose() {
    _disposed = true;
    _changes.removeListener(_changed);
    _soon?.cancel();
    _latest?.cancel();
    unawaited(
      _window.removeViewport(waveViewport).catchError((
        Object error,
        StackTrace stackTrace,
      ) {
        // A desk closes before its page goes, and took the viewport with it.
        if (error is WindowClosedException) return;
        Log.handle(error, stackTrace, 'the wave viewport was not removed');
      }),
    );
  }
}
