/// What a page says about an event: its state, its picks and arrivals, the
/// velocity models, why a magnitude is missing or doubtful, the engine's
/// messages, and why a command cannot run now.
///
/// Every number is the engine's. Nothing here opens or folds a section: only
/// the user does that.
library;

import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/shown_path.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/magnitude.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart'
    show EventSection, WaveRow;
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';

const String _busy = 'event.busy';

// ----------------------------------------------------------- velocity models

/// Appended to a model's name when station terms were applied.
const String termsSuffix = ' + station terms';

/// A region of the travel-time catalogue in the page's language, or the
/// catalogue's word for one the page does not know.
String regionLabel(AppLocalizations l10n, String region) => switch (region) {
  'taiwan' => l10n.eventRegionTaiwan,
  'japan' => l10n.eventRegionJapan,
  'usa' => l10n.eventRegionUsa,
  'italy' => l10n.eventRegionItaly,
  'india' => l10n.eventRegionIndia,
  'global' => l10n.eventRegionGlobal,
  'generic' => l10n.eventRegionGeneric,
  _ => region,
};

/// A model's name in the page's language, or the catalogue's when the page has
/// none for it.
String modelName(AppLocalizations l10n, VelocityModelView model) =>
    desktopText(l10n, 'velocity.model.${model.id}') ?? model.name;

/// One region of the model menu: its name, and its models by id.
typedef ModelGroup = ({String region, List<({String id, String name})> models});

/// The model menu: the models a location can be asked for, by region, both in
/// catalogue order. The global tables are not in it; the engine tries them
/// beside every choice.
List<ModelGroup> modelGroups(
  AppLocalizations l10n,
  List<VelocityModelView> models,
) {
  final groups = <String, ModelGroup>{};
  for (final model in models) {
    if (!model.locatable) continue;
    groups
        .putIfAbsent(
          model.region,
          () => (region: regionLabel(l10n, model.region), models: []),
        )
        .models
        .add((id: model.id, name: modelName(l10n, model)));
  }
  return [...groups.values];
}

/// The model of the catalogue with [id].
VelocityModelView? velocityModel(List<VelocityModelView> models, String id) {
  for (final model in models) {
    if (model.id == id) return model;
  }
  return null;
}

/// Whether the model [id] is a 3-D one, whose travel-time tables are built in
/// the background.
bool buildsTables(List<VelocityModelView> models, String id) =>
    velocityModel(models, id)?.kind == VelocityModelKind.grid3d;

/// Whether the model [id] has station terms to add.
bool hasStationTerms(List<VelocityModelView> models, String id) =>
    velocityModel(models, id)?.stationTerms ?? false;

/// The model an origin names: by its name, with or without [termsSuffix], or
/// by its id.
VelocityModelView? originModel(List<VelocityModelView> models, String name) {
  final bare = name.endsWith(termsSuffix)
      ? name.substring(0, name.length - termsSuffix.length)
      : name;
  for (final model in models) {
    if (model.name == bare || model.id == bare) return model;
  }
  return null;
}

/// The model an origin or a note names, in the page's language, with station
/// terms when the name has them. A name the catalogue does not know stays.
String localModelName(
  AppLocalizations l10n,
  List<VelocityModelView> models,
  String name,
) {
  final known = originModel(models, name);
  if (known == null) return name;
  final local = modelName(l10n, known);
  return name.endsWith(termsSuffix)
      ? l10n.eventModelWithTerms(model: local)
      : local;
}

/// An origin's model as the details show it, with its region
/// (`JMA2001 (Japan)`).
String modelLabel(
  AppLocalizations l10n,
  List<VelocityModelView> models,
  String name,
) {
  final known = originModel(models, name);
  if (known == null) return name;
  return l10n.eventModelInRegion(
    model: localModelName(l10n, models, name),
    region: regionLabel(l10n, known.region),
  );
}

// --------------------------------------------------------------------- state

/// The section whose job is running, null when none of them runs one. Only
/// `EventView.pending` decides.
EventSection? runningSection(String? pending) => switch (pending) {
  'loading' ||
  'picking' ||
  'far_picking' ||
  'far_repicking' => EventSection.picks,
  'locating' || 'depth_phases' => EventSection.locate,
  _ => null,
};

/// How an event stands against its file.
enum ChipState {
  /// No picks and no file.
  empty,

  /// Edits that are not saved.
  dirty,

  /// As in its file.
  saved,

  /// Picks that were never saved, and no edit since.
  clean,
}

/// The state chip of an event, and the name of its file when it has one.
({ChipState state, String? name}) headerChip(EventView? event) {
  if (event == null) return (state: ChipState.empty, name: null);
  final path = event.path;
  if (event.dirty) return (state: ChipState.dirty, name: path);
  if (path != null && path.isNotEmpty) {
    return (state: ChipState.saved, name: path);
  }
  return (
    state: event.picks.isEmpty ? ChipState.empty : ChipState.clean,
    name: null,
  );
}

/// How many stations [picks] are on.
int stationCount(List<PickItem> picks) =>
    {for (final pick in picks) stationKey(pick.nslc)}.length;

/// `14 筆 · 8 站`.
String pickSummary(AppLocalizations l10n, List<PickItem> picks) => l10n
    .inspectorResultPicks(picks: picks.length, stations: stationCount(picks));

/// Which results are out of date. Only a result that is there can be.
({bool origin, bool magnitudes}) staleBanners(EventView event) => (
  origin: event.origin != null && event.originStale,
  magnitudes: event.magnitudes.isNotEmpty && event.magnitudesStale,
);

// ---------------------------------------------------------------- magnitudes

/// Glued in front of a value that is only a lower bound.
const String _atLeast = '\u2265';

/// A value of the magnitude table, two decimals: `6.58`, `≥6.58` for a lower
/// bound.
String magnitudeValueText(MagnitudeView mag) {
  final text = fixed(mag.value, 2);
  return mag.lowerBound && text != dash ? '$_atLeast$text' : text;
}

/// Whether the epicentre is outside the region the scale was calibrated on. The
/// scales of one region are ML and ML* (Taiwan) and Mj (Japan).
bool magnitudeOutOfRegion(MagnitudeView mag) =>
    mag.outOfRegion && const {'ML', 'ML*', 'Mj'}.contains(mag.magType);

/// Whether an Mj has a focus deeper than its formula covers.
bool magnitudeDeepSource(MagnitudeView mag) =>
    mag.deepSource && mag.magType == 'Mj';

/// What to know about a value, a line for each: why it is a lower bound, that
/// it is outside its region, that the focus is too deep. Null when nothing.
String? magnitudeValueTip(AppLocalizations l10n, MagnitudeView mag) {
  final lines = [
    if (mag.lowerBound) _boundReason(l10n, mag.boundReason),
    if (magnitudeOutOfRegion(mag))
      mag.magType == 'Mj'
          ? l10n.eventMagOutOfRegionMj
          : l10n.eventMagOutOfRegion,
    if (magnitudeDeepSource(mag)) l10n.eventMagDeepSource,
  ];
  return lines.isEmpty ? null : lines.join('\n');
}

String _boundReason(AppLocalizations l10n, MagnitudeBoundReason? reason) =>
    switch (reason) {
      MagnitudeBoundReason.spectralSaturation =>
        l10n.eventMagBoundSpectralSaturation,
      MagnitudeBoundReason.cornerBelowBand => l10n.eventMagBoundCornerBelowBand,
      MagnitudeBoundReason.stressDropImplausible =>
        l10n.eventMagBoundStressDropImplausible,
      MagnitudeBoundReason.plateauBelowBand =>
        l10n.eventMagBoundPlateauBelowBand,
      MagnitudeBoundReason.pdSaturation => l10n.eventMagBoundPdSaturation,
      MagnitudeBoundReason.mlSaturation => l10n.eventMagBoundMlSaturation,
      MagnitudeBoundReason.mjSaturation => l10n.eventMagBoundMjSaturation,
      MagnitudeBoundReason.mbSaturation => l10n.eventMagBoundMbSaturation,
      MagnitudeBoundReason.mbBbSaturation => l10n.eventMagBoundMbBbSaturation,
      MagnitudeBoundReason.ms20Saturation => l10n.eventMagBoundMs20Saturation,
      MagnitudeBoundReason.msBbSaturation => l10n.eventMagBoundMsBbSaturation,
      MagnitudeBoundReason.mwpSaturation => l10n.eventMagBoundMwpSaturation,
      MagnitudeBoundReason.unknown || null => l10n.eventMagLowerBound,
    };

/// Why a value may be inaccurate; none for a value that is not shown. A
/// `HeadlineMagnitude` always has a value: read its own `warnings`.
List<MessageView> magnitudeWarnings(MagnitudeView? mag) =>
    mag == null || mag.value == null ? const [] : mag.warnings;

/// [warnings] in words, a line for each. A reason the page has no words for
/// reads as the general line, once.
List<String> magnitudeWarningLines(
  AppLocalizations l10n,
  List<MessageView> warnings,
) => [
  ...{
    for (final MessageView(:key, :args) in warnings)
      (key.startsWith('event.mag_warning.')
              ? desktopText(l10n, key, args)
              : null) ??
          l10n.eventMagWarningUnknown,
  },
];

/// What the warning mark says aloud: that the value may be inaccurate, and
/// every reason, so that its colour is not the only sign. Null without one.
String? magnitudeWarningLabel(AppLocalizations l10n, List<String> lines) =>
    lines.isEmpty
    ? null
    : l10n.eventMagWarningLabel(reasons: lines.join(l10n.eventMagWarningSep));

/// The notes under the magnitude table, each only when a value it shows needs
/// it.
typedef MagnitudeNotes = ({
  bool lowerBound,
  bool warning,
  bool outOfRegion,
  bool mjOutOfRegion,
  bool deepSource,
});

/// The notes [magnitudes] need.
MagnitudeNotes magnitudeNotes(List<MagnitudeView> magnitudes) {
  final shown = [
    for (final mag in magnitudes)
      if (mag.value != null) mag,
  ];
  final outside = shown.where(magnitudeOutOfRegion);
  return (
    lowerBound: shown.any((mag) => mag.lowerBound),
    warning: shown.any((mag) => mag.warnings.isNotEmpty),
    outOfRegion: outside.any((mag) => mag.magType != 'Mj'),
    mjOutOfRegion: outside.any((mag) => mag.magType == 'Mj'),
    deepSource: shown.any(magnitudeDeepSource),
  );
}

/// Why a scale has no value, from the engine's diagnostic for it; [diag] is
/// null when there is none. Mww adds the stations it left out. A time is given
/// in the display zone, [offsetSeconds] east of UTC.
String magnitudeDiagnosticText(
  AppLocalizations l10n,
  MagnitudeDiagnosticView? diag, {
  num offsetSeconds = 0,
}) {
  if (diag == null) return l10n.eventMagReasonUnavailable;
  final reason = _diagnosticReason(l10n, diag, offsetSeconds);
  final stations = _mwwSkipped(l10n, diag);
  return stations == null
      ? reason
      : l10n.eventMagReasonWithStations(reason: reason, stations: stations);
}

String _diagnosticReason(
  AppLocalizations l10n,
  MagnitudeDiagnosticView diag,
  num offsetSeconds,
) {
  // An empty detail says no more than a missing one.
  final detail = (diag.detail ?? '').isEmpty ? null : diag.detail;
  final number = detail == null ? null : double.tryParse(detail.trim());
  return switch (diag.reason) {
    'no_origin' => l10n.eventCmtReasonNoOrigin,
    'no_response' => l10n.eventMagReasonNoResponse,
    'missing_horizontal' => l10n.eventMagReasonMissingHorizontal,
    'missing_broadband_3c' ||
    'no_broadband' => l10n.eventMagReasonMissingBroadband3c,
    'no_p_picks' => l10n.eventMagReasonNoPPicks,
    'insufficient_waveform' ||
    'insufficient_window' => l10n.eventMagReasonInsufficientWaveform,
    'record_starts_late' =>
      detail == null
          ? l10n.eventMagReasonRecordStartsLate
          : l10n.eventMagReasonRecordStartsLateDetail(need: detail),
    // What the end cut off: the coda for Md, the peak for Mj.
    'record_ends_early' => switch (detail) {
      'coda' => l10n.eventMagReasonRecordEndsEarlyCoda,
      'peak' => l10n.eventMagReasonRecordEndsEarlyPeak,
      _ => l10n.eventMagReasonRecordEndsEarly,
    },
    // The range of the formula, but for Mw* of the Green's function store.
    'out_of_range' when diag.magType == 'Mw*' =>
      detail == null
          ? l10n.eventCmtReasonOutOfRange
          : l10n.eventCmtReasonOutOfRangeDetail(range: detail),
    'out_of_range' =>
      detail == null
          ? l10n.eventMagReasonOutOfRange
          : l10n.eventMagReasonOutOfRangeDetail(range: detail),
    'saturated' => switch (detail) {
      'above_limit' => l10n.eventMagReasonSaturatedAboveLimit,
      'record_limited' => l10n.eventMagReasonSaturatedRecordLimited,
      _ => l10n.eventMagReasonSaturated,
    },
    'clipped' => l10n.eventMagReasonClipped,
    'low_snr' =>
      detail == null
          ? l10n.eventMagReasonLowSnr
          : l10n.eventCmtReasonLowSnrDetail(
              band: detail,
              n: diag.nValid,
              min: diag.minStations,
            ),
    'no_gf' => l10n.eventMagReasonNoGf,
    'quality_failed' || 'inversion_failed' => l10n.eventMagReasonQualityFailed,
    'mag_disagreement' =>
      detail == null
          ? l10n.eventCmtReasonMagDisagreement
          : l10n.eventCmtReasonMagDisagreementDetail(detail: detail),
    'too_deep' =>
      detail == null
          ? l10n.eventMagReasonTooDeep
          : l10n.eventMagReasonTooDeepDetail(limit: detail),
    'wrong_band' => l10n.eventMagReasonWrongBand,
    'period_out_of_range' =>
      detail == null
          ? l10n.eventMagReasonPeriodOutOfRange
          : l10n.eventMagReasonPeriodOutOfRangeDetail(range: detail),
    // Seconds after the origin the records must reach, as whole minutes.
    'no_data_in_window' =>
      number != null && number.isFinite && number > 0
          ? l10n.eventMagReasonNoDataInWindowDetail(
              minutes: (number / 60).ceil(),
            )
          : l10n.eventMagReasonNoDataInWindow,
    // The instant from which there is enough data.
    'record_too_short' =>
      number != null && number.isFinite
          ? l10n.eventMagReasonRecordTooShort(
              time: localStamp(number, offsetSeconds).split(' ').last,
            )
          : l10n.eventMagReasonInsufficientWaveform,
    'greens_failed' => l10n.eventMagReasonGreensFailed,
    'poor_fit' =>
      detail == null
          ? l10n.eventMagReasonQualityFailed
          : l10n.eventMagReasonPoorFit(misfit: detail),
    'no_waveforms' => l10n.eventMagReasonNoWaveforms,
    'too_few_stations' => l10n.eventMagReasonTooFewStations(
      n: diag.nValid,
      min: diag.minStations,
    ),
    _ => l10n.eventMagReasonUnavailable,
  };
}

/// The stations Mww left out by why, from a detail such as
/// `gaps=4;no_response=1`, the most first. Codes the page does not know are
/// left out; null when it knows none.
String? _mwwSkipped(AppLocalizations l10n, MagnitudeDiagnosticView diag) {
  final counted =
      diag.magType == 'Mww' &&
      (diag.reason == MagnitudeReasons.noResponse ||
          diag.reason == MagnitudeReasons.tooFewStations);
  if (!counted) return null;
  final parts = [
    for (final item in (diag.detail ?? '').split(';'))
      if (item.split('=') case [final code, final count])
        if (int.tryParse(count) case final n? when n > 0)
          ?_mwwSkip(l10n, code, n),
  ];
  return parts.isEmpty ? null : parts.join(l10n.eventMwwSkipSeparator);
}

String? _mwwSkip(AppLocalizations l10n, String code, int n) => switch (code) {
  'no_response' => l10n.eventMwwSkipNoResponse(n: n),
  'no_poles_zeros' => l10n.eventMwwSkipNoPolesZeros(n: n),
  'wrong_band' => l10n.eventMwwSkipWrongBand(n: n),
  'record_too_short' => l10n.eventMwwSkipRecordTooShort(n: n),
  'record_starts_late' => l10n.eventMwwSkipRecordStartsLate(n: n),
  'gaps' => l10n.eventMwwSkipGaps(n: n),
  'clipped' => l10n.eventMwwSkipClipped(n: n),
  'greens_failed' => l10n.eventMwwSkipGreensFailed(n: n),
  'median_screen' => l10n.eventMwwSkipMedianScreen(n: n),
  'misfit_screen' => l10n.eventMwwSkipMisfitScreen(n: n),
  'no_p_time' => l10n.eventMwwSkipNoPTime(n: n),
  'out_of_range' => l10n.eventMwwSkipOutOfRange(n: n),
  _ => null,
};

// ------------------------------------------------------------------ messages

const Set<String> _failures = {
  'event.error',
  'event.no_such_event',
  'event.no_such_pick',
  'event.save_failed',
  'event.open_failed',
  'event.export_failed',
  'event.no_events_dir',
  'event.unknown_catalog_id',
  'event.unknown_model',
  'event.picker_model',
  'event.picker_not_built',
  'event.no_data',
  'event.no_channels',
  'event.no_station_coordinates',
  'event.no_stations_for_tables',
  'event.no_magnitude',
  'event.global_stations_failed',
  'event.global_stations_fetch_failed',
  'event.global_stations_none',
  'event.global_stations_no_data',
};

/// Whether a message reports a failure, which is drawn in the danger colour.
bool isFailure(String key) => _failures.contains(key);

/// The notes that name the models a location used and passed over.
const Set<String> _modelNotes = {
  'event.located_far',
  'event.far_picks_relocated',
  'event.far_picks_relocated_again',
  'event.global_stations_relocated',
  'event.global_stations_relocated_missing',
  'event.global_stations_relocated_again',
  'event.global_stations_relocated_missing_again',
  'event.global_model',
  'event.global_model_only',
  'event.global_model_outside',
  'event.other_model',
  'event.other_model_only',
  'event.other_model_outside',
};

/// Their arguments that carry a catalogue name.
const Set<String> _modelArgs = {
  'model',
  'chosen_model',
  'regional',
  'far_model',
};

/// A message in words; null when there is none. A key the page has no words for
/// is shown as it is.
///
/// With the engine's catalogue [models], a note about a location names the
/// models in the page's language. When the arrivals beyond 1000 km were timed
/// in a global table (`far_model`), its `model` names both.
String? messageText(
  AppLocalizations l10n,
  MessageView? message, {
  List<VelocityModelView> models = const [],
}) {
  if (message == null) return null;
  final MessageView(:key) = message;
  var args = message.args;
  if (_modelNotes.contains(key)) {
    args = {
      for (final entry in args.entries)
        entry.key: _modelArgs.contains(entry.key)
            ? localModelName(l10n, models, entry.value)
            : entry.value,
    };
    if (args['far_model'] case final far?) {
      args['model'] = l10n.eventModelWithFar(
        model: args['model'] ?? '',
        farModel: far,
      );
    }
  }
  if (args['path'] case final path?) {
    args = {...args, 'path': shownPath(path)};
  }
  final text = desktopText(l10n, key, args) ?? key;
  return text.isEmpty ? null : text;
}

/// Why the action of [section] is disabled, null when it is not.
///
/// While a job runs, every section but the running one says to wait; that one
/// shows its spinner instead. Otherwise it is the engine's [prerequisite], else
/// the page's own [local] reason.
String? disabledReason(
  AppLocalizations l10n,
  EventSection section, {
  required String? pending,
  required MessageView? prerequisite,
  String? local,
}) {
  if (pending != null) {
    return runningSection(pending) == section ? null : l10n.eventBusy;
  }
  // The engine's own "busy" outlives the job by a notice.
  if (prerequisite != null && prerequisite.key != _busy) {
    return messageText(l10n, prerequisite);
  }
  return local;
}

/// How the button that adds global stations is drawn.
///
/// [reason] says why it is refused, null when it is not. While it runs it is
/// disabled without a reason. [suggested]: the location section offers it,
/// because the origin was located in a global table and some station listed is
/// not in the scope yet.
typedef GlobalStationsAction = ({
  bool enabled,
  bool running,
  String? reason,
  bool suggested,
});

/// The state of that button for [event].
GlobalStationsAction globalStationsAction(
  AppLocalizations l10n,
  EventView event,
) {
  final GlobalStationsView(:block, :suggested) = event.globalStations;
  final running = event.pending == 'global_stations';
  final reason = running
      ? null
      : event.pending != null
      ? l10n.eventBusy
      : messageText(l10n, block);
  return (
    enabled: !running && reason == null,
    running: running,
    reason: reason,
    suggested: suggested && block?.key != 'event.global_stations_all_in_scope',
  );
}

// --------------------------------------------------------------------- picks

/// How a pick was made; the engine's own word for a method the page does not
/// know.
String formatPickMethod(AppLocalizations l10n, String method) =>
    switch (method.trim().toLowerCase()) {
      'auto' => l10n.eventMethodAi,
      'manual' => l10n.eventMethodManual,
      _ => method,
    };

/// The weight after [current] when it is tapped: 0 → 1 → 2 → 3 → 4 → 0.
int nextWeight(int current) => current < 0 || current >= 4 ? 0 : current + 1;

/// A row of the picks table.
///
/// [residual] is the origin's for this station and phase, null without one.
typedef PickRow = ({
  PickItem pick,
  String code,
  String component,
  double? residual,
});

/// The picks table: stations in the order of their first pick, P before S
/// within a station.
List<PickRow> pickRows(EventView event) {
  final residuals = {
    for (final arrival in event.origin?.arrivals ?? const <ArrivalView>[])
      if (arrival.phase case final phase?)
        (stationKey(arrival.nslc), phase): arrival.residual,
  };
  final first = <String, double>{};
  for (final pick in event.picks) {
    first.update(
      stationKey(pick.nslc),
      (time) => pick.time < time ? pick.time : time,
      ifAbsent: () => pick.time,
    );
  }
  int rank(String phase) => switch (phase) {
    'P' => 0,
    'S' => 1,
    _ => 2,
  };
  // The index last, because List.sort does not keep the order of equals.
  final order = [for (var i = 0; i < event.picks.length; i++) i]
    ..sort((a, b) {
      final pickA = event.picks[a];
      final pickB = event.picks[b];
      final stationA = stationKey(pickA.nslc);
      final stationB = stationKey(pickB.nslc);
      for (final result in [
        first[stationA]!.compareTo(first[stationB]!),
        stationA.compareTo(stationB),
        rank(pickA.phase).compareTo(rank(pickB.phase)),
      ]) {
        if (result != 0) return result;
      }
      return a.compareTo(b);
    });
  return [
    for (final pick in order.map((index) => event.picks[index]))
      (
        pick: pick,
        code: stationCode(pick.nslc),
        component: componentLetter(pick.nslc),
        residual: residuals[(stationKey(pick.nslc), pick.phase)],
      ),
  ];
}

/// The wave row that shows a pick on [nslc]: its own channel, else the first
/// row of its station, else null.
String? rowForPick(Iterable<String> rows, String nslc) {
  if (rows.contains(nslc)) return nslc;
  final station = stationKey(nslc);
  for (final row in rows) {
    if (stationKey(row) == station) return row;
  }
  return null;
}

/// A row of the arrivals table.
///
/// [time] is the pick's of this station and phase, null when there is none.
typedef ArrivalRow = ({
  ArrivalView arrival,
  String code,
  String component,
  double? time,
});

/// The origin's arrivals, the nearest first.
List<ArrivalRow> arrivalRows(EventView event) {
  final times = {
    for (final pick in event.picks)
      (stationKey(pick.nslc), pick.phase): pick.time,
  };
  final arrivals = event.origin?.arrivals ?? const <ArrivalView>[];
  double far(int index) => arrivals[index].distanceKm ?? double.infinity;
  final order = [for (var i = 0; i < arrivals.length; i++) i]
    ..sort((a, b) {
      final byDistance = far(a).compareTo(far(b));
      return byDistance != 0 ? byDistance : a.compareTo(b);
    });
  return [
    for (final arrival in order.map((index) => arrivals[index]))
      (
        arrival: arrival,
        code: stationCode(arrival.nslc),
        component: componentLetter(arrival.nslc),
        time: times[(stationKey(arrival.nslc), arrival.phase)],
      ),
  ];
}

/// What an automatic pick over the wave rows on screen would send, or why it
/// cannot be asked for.
///
/// It takes the channels of [rows] in the window shown. A live window ends at
/// the engine's clock [now], null until there is one.
({EventCommand? command, String? reason}) autoPickCommand(
  AppLocalizations l10n, {
  required List<WaveRow> rows,
  required TimeWindow window,
  required double? now,
}) {
  final channels = [for (final row in rows) ?Nslc.tryParse(row.nslc)];
  if (channels.isEmpty) {
    return (command: null, reason: l10n.eventAutopickNoRows);
  }
  if (window is LiveWindow && (now == null || !now.isFinite)) {
    return (command: null, reason: l10n.eventAutopickNoClock);
  }
  final (:t0, :t1) = window.edges(now ?? 0);
  return (
    command: EventCommand.autoPick(channels: channels, t0: t0, t1: t1),
    reason: null,
  );
}
