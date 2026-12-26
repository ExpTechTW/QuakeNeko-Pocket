/// The system's file picker, for waveform files.
library;

import 'package:file_selector/file_selector.dart';

/// Asks for any files. No type is named: the engine reads formats the system
/// has no type for, and a picker with a filter greys those files out. The
/// engine says which ones it cannot read.
Future<List<String>> pickWaveFiles() async => [
  for (final file in await openFiles()) file.path,
];
