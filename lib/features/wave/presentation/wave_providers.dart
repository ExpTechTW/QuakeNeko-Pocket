/// Waveform providers. Placed after [coreProviders] on [QnpApp].
library;

import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_feed.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_controller.dart';

/// The waveform [ChangeNotifier], on the live window.
///
/// [openRepository] is supplied by the app shell. This file cannot construct
/// the data repository: presentation must not import data.
List<SingleChildWidget> waveProviders({
  required WaveFeed Function(EngineWindow window) openRepository,
}) => [
  ChangeNotifierProvider<WaveController>(
    create: (context) => WaveController(
      openRepository(context.read<EngineHub>().live),
      context.read<EngineTimeSource>(),
    ),
  ),
];
