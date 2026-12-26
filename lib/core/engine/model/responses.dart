/// Instrument responses the engine holds.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'responses.freezed.dart';

/// Counts of one import.
@wireModel
abstract class ResponseImportStats with _$ResponseImportStats {
  /// [errors] are the engine's texts, one per file that failed.
  const factory ResponseImportStats({
    required int filesScanned,
    required int added,
    required int replaced,
    required List<String> errors,
  }) = _ResponseImportStats;

  /// Reads one count.
  factory ResponseImportStats.fromJson(Object? json) {
    final wire = Wire(json);
    return ResponseImportStats(
      filesScanned: wire.integer('files_scanned'),
      added: wire.integer('added'),
      replaced: wire.integer('replaced'),
      errors: wire.texts('errors'),
    );
  }
}

/// Summary of the saved response epochs. The temporary ones are kept until the
/// app quits and never written to disk.
@wireModel
abstract class ResponseInventorySummary with _$ResponseInventorySummary {
  /// [lastImport] and [temporaryLastImport] are null before any.
  const factory ResponseInventorySummary({
    @Default('') String dbPath,
    @Default(0) int stationCount,
    @Default(0) int channelCount,
    @Default(0) int epochCount,
    @Default(<String>[]) List<String> formats,
    ResponseImportStats? lastImport,
    @Default(0) int temporaryStationCount,
    @Default(0) int temporaryChannelCount,
    @Default(0) int temporaryEpochCount,
    ResponseImportStats? temporaryLastImport,
  }) = _ResponseInventorySummary;

  /// Reads one summary.
  factory ResponseInventorySummary.fromJson(Object? json) {
    final wire = Wire(json);
    return ResponseInventorySummary(
      dbPath: wire.text('db_path'),
      stationCount: wire.integer('station_count'),
      channelCount: wire.integer('channel_count'),
      epochCount: wire.integer('epoch_count'),
      formats: wire.texts('formats'),
      lastImport: wire.object('last_import', ResponseImportStats.fromJson),
      temporaryStationCount: wire.integer('temporary_station_count'),
      temporaryChannelCount: wire.integer('temporary_channel_count'),
      temporaryEpochCount: wire.integer('temporary_epoch_count'),
      temporaryLastImport: wire.object(
        'temporary_last_import',
        ResponseImportStats.fromJson,
      ),
    );
  }
}

/// Files split by what they hold (`classify_dropped_paths`).
@wireModel
abstract class DroppedPaths with _$DroppedPaths {
  /// [responses] also has the ones found in folders; [others] is everything
  /// else, for the waveform import.
  const factory DroppedPaths({
    required List<String> responses,
    required List<String> others,
  }) = _DroppedPaths;

  /// Reads one split.
  factory DroppedPaths.fromJson(Object? json) {
    final wire = Wire(json);
    return DroppedPaths(
      responses: wire.texts('responses'),
      others: wire.texts('others'),
    );
  }
}

/// One stored response epoch.
@wireModel
abstract class ResponseEpochEntry with _$ResponseEpochEntry {
  /// [startMs] with the four codes names the epoch in the delete and save
  /// commands. [end] is null while it is current.
  const factory ResponseEpochEntry({
    required String net,
    required String sta,
    required String loc,
    required String cha,
    required int startMs,
    required double start,
    required double? end,
    required String format,
    required String sourceFile,
    required int stageCount,
    required double? sensitivity,
    required String inputUnits,
    required bool temporary,
  }) = _ResponseEpochEntry;

  /// Reads one epoch.
  factory ResponseEpochEntry.fromJson(Object? json) {
    final wire = Wire(json);
    return ResponseEpochEntry(
      net: wire.text('net'),
      sta: wire.text('sta'),
      loc: wire.text('loc'),
      cha: wire.text('cha'),
      startMs: wire.integer('start_ms'),
      start: wire.number('start'),
      end: wire.numberOrNull('end'),
      format: wire.text('format'),
      sourceFile: wire.text('source_file'),
      stageCount: wire.integer('stage_count'),
      sensitivity: wire.numberOrNull('sensitivity'),
      inputUnits: wire.text('input_units'),
      temporary: wire.flag('temporary'),
    );
  }
}

/// The span of one response epoch.
@wireModel
abstract class ResponseEpochSpan with _$ResponseEpochSpan {
  /// [end] is null while it is current.
  const factory ResponseEpochSpan({
    required double start,
    required double? end,
    required String sourceFile,
    required String format,
  }) = _ResponseEpochSpan;

  /// Reads one span.
  factory ResponseEpochSpan.fromJson(Object? json) {
    final wire = Wire(json);
    return ResponseEpochSpan(
      start: wire.number('start'),
      end: wire.numberOrNull('end'),
      sourceFile: wire.text('source_file'),
      format: wire.text('format'),
    );
  }
}
