/// Waveform files the user picks on the device.
library;

/// Asks the user for files and answers their paths, none when the user
/// cancelled. Throws when the system's picker cannot be shown.
typedef WaveFilePicker = Future<List<String>> Function();

/// The name of the file at [path], as the engine calls it.
String fileName(String path) =>
    path.substring(path.lastIndexOf(RegExp(r'[/\\]')) + 1);

/// Whether the engine's problem [message] is about one of the files called
/// [names]: it starts with the name.
bool aboutFile(String message, Iterable<String> names) =>
    names.any((name) => message.startsWith('$name: '));
