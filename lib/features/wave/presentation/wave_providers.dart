/// Waveform providers. Placed after [coreProviders] on [QnpApp].
library;

import 'dart:async';

import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:quakeneko_pocket/core/engine/engine_client.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_feed.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_controller.dart';

/// The waveform [ChangeNotifier], started once.
///
/// [openRepository] is supplied by the app shell. This file cannot construct
/// the data repository: presentation must not import data.
List<SingleChildWidget> waveProviders({
  required WaveFeed Function(EngineClient client) openRepository,
}) => [
  ChangeNotifierProvider<WaveController>(
    create: (context) {
      final controller = WaveController(
        openRepository(context.read<EngineClient>()),
        context.read<EngineTimeSource>(),
      );
      unawaited(controller.start());
      return controller;
    },
  ),
];
