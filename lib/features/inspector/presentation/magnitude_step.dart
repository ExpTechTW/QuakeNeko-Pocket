import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/job.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/global_stations_button.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/magnitude_card.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/mechanism_card.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/parts.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/waveform_fit_card.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Step 2: the magnitudes, the focal mechanism and the waveform fit.
///
/// Nothing here starts a measurement: the engine measures again by itself
/// whenever the location, the picks or the records change. While it does, this
/// says so and stays usable.
class MagnitudeStep extends StatelessWidget {
  /// The step for [event].
  const MagnitudeStep(this.event, {super.key});

  /// The current event.
  final EventView event;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: GlobalStationsButton(event: event),
        ),
        if (event.measuring case final measuring?)
          RunningLine(switch (jobText(measuring, l10n)) {
            (:final stage, :final figures) => [stage, ?figures.count].join(' '),
          }),
        if (event.origin == null && event.magnitudes.isEmpty)
          Text(l10n.eventLocateFirst, style: context.qnText.smMuted),
        MagnitudeCard(event),
        FocalMechanismCard(event),
        WaveformFitCard(event),
      ],
    );
  }
}
