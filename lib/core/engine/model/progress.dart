/// Progress of a running job, and the per-station state under it.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'progress.freezed.dart';

/// The stages of an event job. Each has its label `job.<stage>`.
enum JobStage implements WireEnum {
  /// Waiting for waveforms.
  loading('loading'),

  /// Loading the picking model.
  model('model'),

  /// Picking.
  picking('picking'),

  /// Associating picks to events.
  associating('associating'),

  /// Locating.
  locating('locating'),

  /// Measuring magnitudes.
  magnitudes('magnitudes'),

  /// Asking the station service for global stations.
  globalQuery('global_query'),

  /// Adding global stations to the scope.
  globalAdding('global_adding'),

  /// Picking distant stations.
  farPicking('far_picking'),

  /// Picking distant stations again around the new origin.
  farRepicking('far_repicking'),

  /// Measuring pP and sP.
  depthPhases('depth_phases'),

  /// Fetching the W phase's Green's functions.
  greens('greens'),

  /// The W phase's centroid-depth search.
  centroid('centroid'),

  /// A stage this build has no label for: the bar shows, without a name.
  unknown('');

  const JobStage(this.wire);

  @override
  final String wire;
}

/// One station's state in a running job.
enum RowState implements WireEnum {
  /// Not started.
  waiting('waiting'),

  /// Being read.
  running('running'),

  /// Finished.
  done('done'),

  /// Failed; the row carries the text.
  failed('failed');

  const RowState(this.wire);

  @override
  final String wire;
}

/// One station of a running job.
@wireModel
abstract class ProgressRow with _$ProgressRow {
  /// [station] is `NET.STA`. [t] is how far the engine has really read it: the
  /// end of the last picker window it finished, null when the stage has no
  /// time position or nothing is finished yet.
  const factory ProgressRow({
    required String station,
    required RowState state,
    required double? t,
    required String? error,
  }) = _ProgressRow;

  /// Reads one row.
  factory ProgressRow.fromJson(Object? json) {
    final wire = Wire(json);
    return ProgressRow(
      station: wire.text('station'),
      state: wire.choice('state', RowState.values, RowState.waiting),
      t: wire.numberOrNull('t'),
      error: wire.textOrNull('error'),
    );
  }
}

/// Progress of the job that locks edits, or of the magnitude run.
@wireModel
abstract class ProgressView with _$ProgressView {
  /// [stage] is the engine's text; [stageId] its known value. [total] 0 means
  /// the bar is indeterminate. [rows] is empty when the stage has no
  /// per-station work.
  const factory ProgressView({
    required String stage,
    required int done,
    required int total,
    @Default(<ProgressRow>[]) List<ProgressRow> rows,
  }) = _ProgressView;

  const ProgressView._();

  /// Reads one progress snapshot.
  factory ProgressView.fromJson(Object? json) {
    final wire = Wire(json);
    return ProgressView(
      stage: wire.text('stage'),
      done: wire.integer('done'),
      total: wire.integer('total'),
      rows: wire.objects('rows', ProgressRow.fromJson),
    );
  }

  /// [stage] as a value, [JobStage.unknown] when this build has no label.
  JobStage get stageId => wireEnum(JobStage.values, stage, JobStage.unknown);
}
