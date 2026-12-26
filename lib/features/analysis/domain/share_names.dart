/// The file names of the shared pictures.
library;

import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/intensity.dart';
import 'package:quakeneko_pocket/features/analysis/domain/analysis_panels.dart';

/// The name of the location report of [event]: its origin time in the display
/// zone and its headline magnitude, each left out while it is not known.
String reportFileName(EventView? event, ReportTheme theme, num offsetSeconds) {
  final stamp = RegExp(r'^(\d{4})-(\d\d)-(\d\d) (\d\d):(\d\d):(\d\d)')
      .firstMatch(originTime(event?.origin?.time, offsetSeconds));
  final magnitude = event == null ? null : preferredMagnitude(event.magnitudes);
  final day = stamp?.groups([1, 2, 3]).join();
  final time = stamp?.groups([4, 5, 6]).join();
  return [
    'QuakeNeko',
    if (stamp != null) '${day}_$time',
    if (magnitude != null)
      '${magnitude.magType.replaceAll(RegExp('[^A-Za-z0-9]'), '')}'
          '${fixed(magnitude.value, 1)}',
    '${theme.wire}.png',
  ].join('_');
}

/// The name of the picture of an analysis.
String analysisFileName(AnalysisView view, ReportTheme theme) =>
    '${view.header.fileStem}_${theme.wire}.png';
