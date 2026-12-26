/// The open event in the status bar: `ML 4.6 · 23.95N 121.60E 14.6 km · B`.
library;

import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// The line in parts, since the mark of a doubtful magnitude stands between
/// the two.
///
/// `magnitude` is null without one, and `warnings` say why it may be
/// inaccurate. `rest` is the origin and its quality, empty without an origin.
/// `text` is the whole line, a dash without either.
typedef StatusSummary = ({
  String? magnitude,
  List<MessageView> warnings,
  String rest,
  String text,
});

/// The summary of [event].
StatusSummary statusSummary(AppLocalizations l10n, EventView? event) {
  const separator = ' · ';
  final origin = event?.origin;
  final preferred = preferredMagnitude(event?.magnitudes ?? const []);
  final magnitude = preferred == null
      ? null
      : magnitudeLabel(
          preferred.value,
          preferred.magType,
          lowerBound: preferred.lowerBound,
        );
  final rest = [
    if (origin != null) ...[
      l10n.statusOrigin(
        lat: fixed(origin.lat, 2),
        lon: fixed(origin.lon, 2),
        depth: depthText(
          l10n,
          origin.depthKm,
          depthFixed: origin.depthFixed,
          source: origin.depthSource,
          digits: 1,
        ),
      ),
      if (origin.quality.isNotEmpty) origin.quality,
    ],
  ];
  final parts = [?magnitude, ...rest];
  return (
    magnitude: magnitude,
    warnings: magnitudeWarnings(preferred),
    rest: rest.join(separator),
    text: parts.isEmpty ? dash : parts.join(separator),
  );
}
