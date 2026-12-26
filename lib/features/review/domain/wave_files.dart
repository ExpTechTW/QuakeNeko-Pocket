/// Waveform files the user picks on the device, or drops on the desk.
library;

import 'dart:io';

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

/// The names of the files the engine reads for [paths]. Of a folder it reads
/// the files themselves, not the hidden ones and not those in its folders.
List<String> waveFileNames(List<String> paths) {
  final names = <String>[];
  for (final path in paths) {
    final folder = Directory(path);
    if (!folder.existsSync()) {
      names.add(fileName(path));
      continue;
    }
    for (final entry in folder.listSync()) {
      final name = fileName(entry.path);
      if (entry is File && !name.startsWith('.')) names.add(name);
    }
  }
  return names;
}
