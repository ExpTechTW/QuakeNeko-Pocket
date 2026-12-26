/// Response files that come in with other files, and the ones in use only until
/// the app ends. Port of the desktop's `responseDrops.ts`.
///
/// On the desktop the files are dropped on a window. Here they come from the
/// system's file picker, and the rules for them are the same: the engine tells
/// waveforms from responses by what a file holds, waveforms load at once, and
/// for responses the user is asked how to use them.
library;

import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';

/// How long the app keeps response files the user chose.
enum ResponseUse {
  /// Until the app ends. Nothing is written.
  temporary,

  /// In the response library, from now on.
  saved,
}

/// Sorts the files chosen on the review desk.
///
/// The waveforms among [paths] load at once, with the rule [append]; a failure
/// goes to [report]. The response files go to [askResponses]. When the engine
/// cannot sort them, every file is loaded as a waveform, and its error says
/// what is wrong with it.
///
/// [owned] is true while something else takes the files, such as the open
/// settings page. Nothing happens then.
Future<void> routeWindowDrop(
  List<String> paths, {
  required EngineWindow engine,
  required bool append,
  required void Function(List<String> paths) askResponses,
  required void Function(Object error) report,
  bool owned = false,
}) async {
  final clean = _notBlank(paths);
  if (owned || clean.isEmpty) return;
  DroppedPaths split;
  try {
    split = await _classify(engine, clean);
  } on Object {
    split = DroppedPaths(responses: const [], others: clean);
  }
  if (split.responses.isNotEmpty) askResponses(split.responses);
  if (split.others.isEmpty) return;
  try {
    await engine.importMseedPaths(split.others, append: append);
  } on Object catch (error) {
    report(error);
  }
}

/// Sorts the files chosen on an analysis page.
///
/// It shows one channel and loads no waveforms, so only the response files
/// count. They go to [askResponses]; without any, or when the engine cannot
/// sort them, [noResponses] says so.
Future<void> routeAnalysisDrop(
  List<String> paths, {
  required EngineWindow engine,
  required void Function(List<String> paths) askResponses,
  required void Function() noResponses,
  bool owned = false,
}) async {
  final clean = _notBlank(paths);
  if (owned || clean.isEmpty) return;
  List<String> responses;
  try {
    responses = (await _classify(engine, clean)).responses;
  } on Object {
    responses = const [];
  }
  responses.isEmpty ? noResponses() : askResponses(responses);
}

List<String> _notBlank(List<String> paths) => [
  for (final path in paths)
    if (path.trim().isNotEmpty) path,
];

Future<DroppedPaths> _classify(EngineWindow engine, List<String> paths) async =>
    DroppedPaths.fromJson(await engine.classifyDroppedPaths(paths));

/// Imports response files as [use] says, and gives back that import's counts:
/// files read, epochs added and replaced, errors.
Future<ResponseImportStats?> importDroppedResponses(
  EngineWindow engine,
  List<String> paths,
  ResponseUse use,
) async => switch (use) {
  ResponseUse.temporary => ResponseInventorySummary.fromJson(
    await engine.importTemporaryResponseFiles(paths),
  ).temporaryLastImport,
  ResponseUse.saved => ResponseInventorySummary.fromJson(
    await engine.importResponseFiles(paths),
  ).lastImport,
};

/// The last part of a path, `/` or `\` separated.
String fileName(String path) =>
    path.split(RegExp(r'[\\/]')).where((part) => part.isNotEmpty).lastOrNull ??
    path;

/// The most file names a question about response files lists.
const int listedFiles = 3;

/// How many files, and the first names among them, for that question. `…`
/// stands for the rest.
({String count, String names}) droppedFilesLabel(
  List<String> paths,
  String separator,
) => (
  count: '${paths.length}',
  names: [
    ...paths.take(listedFiles).map(fileName),
    if (paths.length > listedFiles) '…',
  ].join(separator),
);

/// What can be done with the epochs in use only until the app ends. Each
/// answers the new summary.
extension TemporaryResponseActions on EngineWindow {
  /// Moves [row] into the response library.
  Future<ResponseInventorySummary> saveTemporary(ResponseEpochEntry row) =>
      _summary(
        saveTemporaryResponseEpoch(
          row.net,
          row.sta,
          row.loc,
          row.cha,
          row.startMs,
        ),
      );

  /// Removes [row]. Nothing saved is touched.
  Future<ResponseInventorySummary> removeTemporary(ResponseEpochEntry row) =>
      _summary(
        deleteTemporaryResponseEpoch(
          row.net,
          row.sta,
          row.loc,
          row.cha,
          row.startMs,
        ),
      );

  /// Moves every one into the response library.
  Future<ResponseInventorySummary> saveAllTemporary() =>
      _summary(saveTemporaryResponses());

  /// Removes every one.
  Future<ResponseInventorySummary> removeAllTemporary() =>
      _summary(clearTemporaryResponses());

  Future<ResponseInventorySummary> _summary(Future<Object?> answer) async =>
      ResponseInventorySummary.fromJson(await answer);
}
