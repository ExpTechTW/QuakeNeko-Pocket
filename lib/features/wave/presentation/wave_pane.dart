/// The wave pane of the monitor wall and of the review desk.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/wave/presentation/desk_empty.dart';
import 'package:quakeneko_pocket/features/wave/presentation/job_bar.dart';
import 'package:quakeneko_pocket/features/wave/presentation/multi_event_strip.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_menus.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/wave_stage.dart';
import 'package:quakeneko_pocket/features/wave/presentation/toolbar/wave_toolbar.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_pane_controller.dart';

/// Toolbar, alerts, the running job, the events of the desk, and the waves.
///
/// One window has one: it asks the engine for the rows it draws.
class WavePane extends StatefulWidget {
  /// The pane of the window around it.
  const WavePane({
    required this.links,
    required this.onImport,
    this.banner,
    this.compact = false,
    this.controller,
    this.onReadout,
    super.key,
  });

  /// Where the menus and the double tap of a row lead.
  final WaveLinks links;

  /// Lets the user choose files, from a desk without records.
  final VoidCallback onImport;

  /// The alerts of the monitor, under the toolbar. The desk shows none.
  final Widget? banner;

  /// Whether only the waves show, for a pane that is a part of another page.
  final bool compact;

  /// The pane's actions, for the keys of the page.
  final WavePaneController? controller;

  /// Told what stands under the crosshair on a spectrum or a spectrogram, for
  /// the status bar.
  final ValueChanged<String?>? onReadout;

  @override
  State<WavePane> createState() => _WavePaneState();
}

class _WavePaneState extends State<WavePane> {
  late final WindowScope _scope = context.read<WindowScope>();
  final GlobalKey<WaveStageState> _stage = GlobalKey();
  late final Listenable _data = Listenable.merge([
    _scope.session.mseed,
    _scope.session.history,
  ]);

  @override
  void initState() {
    super.initState();
    _attach(widget.controller);
  }

  @override
  void didUpdateWidget(WavePane oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller == widget.controller) return;
    _detach(oldWidget.controller);
    _attach(widget.controller);
  }

  void _attach(WavePaneController? controller) => controller
    ?..cancelStageTouch = _cancelTouch
    ..pointedPick = _pointedPick;

  @override
  void dispose() {
    _detach(widget.controller);
    super.dispose();
  }

  void _detach(WavePaneController? controller) {
    // The pane that replaced this one may have it already.
    if (controller?.cancelStageTouch == _cancelTouch) {
      controller
        ?..cancelStageTouch = null
        ..pointedPick = null;
    }
  }

  String? _pointedPick() => _stage.currentState?.pointedPick;

  bool _cancelTouch() => _stage.currentState?.cancelTouch() ?? false;

  @override
  Widget build(BuildContext context) {
    final live = _scope.mode == WindowMode.live;
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!widget.compact)
            WaveToolbar(rowPx: () => _stage.currentState?.rowPx),
          if (live) ?widget.banner,
          if (!widget.compact) ...const [JobBar(), MultiEventStrip()],
          Expanded(
            child: ListenableBuilder(
              listenable: _data,
              builder: (context, _) =>
                  !live &&
                      _scope.session.mseed.value == null &&
                      _scope.session.history.value?.state != HistoryState.ready
                  ? DeskEmpty(onImport: widget.onImport)
                  : WaveStage(
                      key: _stage,
                      links: widget.links,
                      onReadout: widget.onReadout,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
