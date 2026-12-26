/// The waves of a window, joined to the rest of the app.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/keys/key_rules.dart';
import 'package:quakeneko_pocket/app/router/window_nav.dart';
import 'package:quakeneko_pocket/app/window/app_windows.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/channel/presentation/channel_settings_dialog.dart';
import 'package:quakeneko_pocket/features/events/presentation/alert_banner.dart';
import 'package:quakeneko_pocket/features/review/data/system_wave_files.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_desk_controller.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_menus.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_pane.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_pane_controller.dart';

/// The wave pane of one page, its keys, and what it reads for the status bar.
final class WindowWaves {
  /// The waves of [_scope], on a page that goes elsewhere with [_nav].
  WindowWaves(this._scope, this._nav, this._windows);

  final WindowScope _scope;
  final WindowNav _nav;
  final AppWindows _windows;
  final ValueNotifier<String?> _readout = ValueNotifier(null);
  late final WavePaneController _pane = WavePaneController(_scope);

  /// What stands under the crosshair on a spectrum or a spectrogram.
  ValueListenable<String?> get readout => _readout;

  /// Leaves what a finger is doing to the waves. False when it does nothing.
  bool escape() => _pane.cancelTouch();

  /// Carries out [key]. False when the waves have no use for it now.
  bool onKey(WaveKey key) {
    switch (key) {
      case PanKey(:final fraction):
        _pane.pan(fraction);
      case ZoomKey(:final factor):
        _pane.zoom(factor);
      case SelectKey(:final step):
        step < 0 ? _pane.selectPrevious() : _pane.selectNext();
      case ViewKey(:final kind):
        return _pane.view(kind);
      case PlaceKey(:final phase):
        return _pane.placePick(phase);
      case PolarityKey(:final polarity):
        return _pane.setPolarity(polarity);
      case WeightKey(:final weight):
        return _pane.setWeight(weight);
      case NudgeKey(:final seconds):
        return _pane.nudgePick(seconds);
      case CommandKey(:final command):
        return _command(command);
    }
    return true;
  }

  bool _command(WaveKeyCommand command) {
    switch (command) {
      case WaveKeyCommand.back:
        _pane.back();
      case WaveKeyCommand.live:
        _pane.goLive();
      case WaveKeyCommand.filter:
        _pane.toggleFilter();
      case WaveKeyCommand.selectAll:
        _pane.selectAll();
      case WaveKeyCommand.delete:
        return _pane.deletePick();
      case WaveKeyCommand.associate:
        return _pane.associatePick();
      case WaveKeyCommand.unassociate:
        return _pane.unassociatePick();
    }
    return true;
  }

  /// The pane, on the page of [context].
  Widget build(BuildContext context) => WavePane(
    controller: _pane,
    onReadout: (detail) => _readout.value = detail,
    banner: AlertBanner(
      alerts: _windows.alerts,
      onReview: _windows.reviewAlert,
    ),
    links: WaveLinks(
      onOpenHelicorder: _nav.helicorder,
      onOpenAnalysis: _nav.analysis,
      onAnalyzeWindow: _windows.handoff.openRange,
      onOpenChannel: (nslc) => unawaited(
        showChannelSettings(context, nslc, onOpenHelicorder: _nav.helicorder),
      ),
    ),
    onImport: () => unawaited(
      ReviewDeskController.attach(_scope).files
          .run(pickWaveFiles, append: false),
    ),
  );

  /// Releases the readout.
  void dispose() => _readout.dispose();
}
