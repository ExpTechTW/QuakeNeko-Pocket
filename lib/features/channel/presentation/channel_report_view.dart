/// The body of the channel details: a card for each thing there is to know.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/channel_status.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/channel_details.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/features/channel/domain/channel_report.dart';
import 'package:quakeneko_pocket/features/channel/presentation/channel_text.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// From this width on the cards have their columns side by side.
const double _wideFrom = 480;

/// The parts of [report].
class ChannelReportView extends StatelessWidget {
  /// A view of [report], judged as [status].
  const ChannelReportView({
    required this.report,
    required this.status,
    required this.offsetSeconds,
    super.key,
  });

  /// What the engine said.
  final ChannelDetailsReport report;

  /// What it means.
  final ChannelStatus status;

  /// The display zone, seconds east of UTC.
  final int offsetSeconds;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= _wideFrom;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            _status(context, l10n, wide),
            _identity(context, l10n, wide),
            _source(l10n, wide),
            _quality(context, l10n, wide),
            _response(context, l10n, wide),
            _event(context, l10n, wide),
          ],
        );
      },
    );
  }

  Widget _status(BuildContext context, AppLocalizations l10n, bool wide) {
    final text = context.qnText;
    return _Section(
      title: l10n.cdSecStatus,
      badges: [_HealthChip(status.primary)],
      children: [
        if (status.issues.isEmpty)
          Text(l10n.waveStatusDescReady, style: text.sm)
        else
          for (final health in status.issues)
            Wrap(
              spacing: 6,
              runSpacing: 2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _HealthChip(health),
                Text(
                  healthDetail(l10n, health, status, report),
                  style: text.microMuted,
                ),
              ],
            ),
        const _Rule(),
        _Legend(status: status, columns: wide ? 2 : 1),
      ],
    );
  }

  Widget _identity(BuildContext context, AppLocalizations l10n, bool wide) {
    final position = positionText(report.lat, report.lon, 5);
    final name = stationName(report);
    final code = '${report.net}.${report.sta}';
    return _Section(
      title: l10n.cdSecIdentity,
      children: [
        _Columns(
          count: wide ? 2 : 1,
          children: [
            _Item('NSLC', report.nslc),
            _Item(l10n.cdStation, name == null ? code : '$code · $name'),
            _Item(
              l10n.cdCoords,
              position ?? l10n.cdUnknown,
              level: position == null ? StatusLevel.warn : null,
            ),
            _Item(
              l10n.cdElev,
              report.elevM == null ? dash : '${fixed(report.elevM, 1)} m',
            ),
            _Item(l10n.cdSampleRate, hertzText(report.sampleRate)),
            _Item(
              l10n.cdOrientation,
              report.azimuth == null && report.dip == null
                  ? dash
                  : orientationText(report.azimuth, report.dip),
            ),
          ],
        ),
        if (report.siblingChannels.isNotEmpty) ...[
          const _Rule(),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                '${l10n.cdSiblings} (${report.siblingChannels.length}):',
                style: context.qnText.microMuted,
              ),
              for (final sibling in report.siblingChannels)
                QnChip(
                  label: channelCode(sibling),
                  mono: true,
                  color: sibling == report.nslc
                      ? context.qnColors.accent
                      : null,
                ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _source(AppLocalizations l10n, bool wide) {
    final ChannelDetailsReport(:source, :buffer) = report;
    final held = buffer.start != null && buffer.end != null;
    return _Section(
      title: l10n.cdSecSource,
      children: [
        _Columns(
          count: wide ? 2 : 1,
          children: [
            _Item(l10n.cdMode, sourceModeName(l10n, source.mode), words: true),
            _Item(
              l10n.cdSourceName,
              source.name.isEmpty ? dash : source.name,
              words: source.mode != ChannelSourceMode.file,
            ),
            _Item(l10n.cdProtocol, source.protocol.toUpperCase()),
            if (source.endpoint.isNotEmpty)
              _Item(l10n.cdEndpoint, source.endpoint),
            if (source.latencyS case final latency?)
              _Item(l10n.cdLatency, '${fixed(latency, 1)} s'),
            _Item(
              l10n.cdBufferSpan,
              held
                  ? '${localStamp(buffer.start, offsetSeconds)} ~ '
                        '${localStamp(buffer.end, offsetSeconds)}'
                  : l10n.cdNoData,
              wholeLine: true,
            ),
            _Item(l10n.cdDuration, lengthText(buffer.durationS)),
            _Item(
              l10n.cdSamplesGaps,
              samplesText(l10n, buffer),
              level: buffer.gaps > 0 ? StatusLevel.warn : null,
            ),
          ],
        ),
      ],
    );
  }

  Widget _quality(BuildContext context, AppLocalizations l10n, bool wide) {
    final verdict = QcVerdict.of(report);
    final stationIssue = report.stationQcIssue;
    return _Section(
      title: l10n.cdSecQc,
      badges: [
        QnChip(
          level: verdict.level,
          label: switch (verdict) {
            QcVerdict.fault ||
            QcVerdict.teleseismic => qcReasonName(l10n, report.qcStatus),
            QcVerdict.stationExcluded => l10n.cdQcStationExcluded,
            QcVerdict.pass => l10n.cdQcPass,
            QcVerdict.noData => l10n.cdNoData,
          },
        ),
      ],
      children: [
        if (stationIssue != null &&
            isQcFault(stationIssue) &&
            verdict != QcVerdict.fault)
          _Banner(
            l10n.cdStationQcBanner(reason: qcReasonName(l10n, stationIssue)),
          ),
        if (report.qc case final qc?)
          _Columns(count: wide ? 3 : 2, children: _measurements(l10n, qc))
        else
          Text(l10n.cdQcNoSamples, style: context.qnText.microMuted),
      ],
    );
  }

  List<_Item> _measurements(AppLocalizations l10n, QcMetrics qc) {
    final bad = badFigures(report);
    StatusLevel? level(QcFigure figure) =>
        bad.contains(figure) ? StatusLevel.danger : null;
    String drift(double? size, double? ratio) =>
        size == null ? dash : '${measureText(size)} (${fixed(ratio, 2)}×)';
    return [
      _Item(
        l10n.cdQcWindow,
        '${lengthText(qc.durationS)} (${countText(qc.finiteCount)})',
      ),
      _Item(
        l10n.cdQcEncoding,
        qc.allInteger ? l10n.cdQcInteger : l10n.cdQcFloat,
        words: true,
      ),
      _Item(
        l10n.cdQcP2p,
        measureText(qc.peakToPeak),
        level: level(QcFigure.peakToPeak),
      ),
      _Item(l10n.cdQcMinMax, '${measureText(qc.min)} / ${measureText(qc.max)}'),
      _Item(l10n.cdQcMean, measureText(qc.mean)),
      _Item('RMS', measureText(qc.rms)),
      _Item(
        l10n.cdQcSamePct,
        '${fixed(qc.sameConsecutivePct, 1)}%',
        level: level(QcFigure.sameSamples),
      ),
      _Item(
        l10n.cdQcClippedPct,
        '${fixed(qc.clippedPct, 1)}%',
        level: level(QcFigure.clipped),
      ),
      _Item(
        l10n.cdQcLocalAc,
        measureText(qc.localAc2s),
        level: level(QcFigure.localAc),
      ),
      _Item(
        l10n.cdQcDriftIqr,
        drift(qc.baselineIqr2s, qc.driftIqrRatio),
        level: level(QcFigure.driftIqr),
      ),
      _Item(
        l10n.cdQcDriftP95,
        drift(qc.baselineP95Over2s, qc.driftP95Ratio),
        level: level(QcFigure.driftP95),
      ),
      _Item(
        l10n.cdQcDrift10s,
        drift(qc.baselineP95Over10s, qc.drift10sRatio),
        level: level(QcFigure.drift10s),
      ),
    ];
  }

  Widget _response(BuildContext context, AppLocalizations l10n, bool wide) {
    final text = context.qnText;
    final response = report.response;
    final matched = responseMatched(response.status);
    final outside =
        response.status == ResponseMatchStatus.outOfRange &&
        response.availableEpochs.isNotEmpty;
    return _Section(
      title: l10n.cdSecResponse,
      badges: [
        QnChip(
          level: matched ? StatusLevel.ok : StatusLevel.warn,
          label: responseStatusName(l10n, response.status),
        ),
        if (matched && response.temporary)
          QnChip(
            level: StatusLevel.warn,
            label: l10n.responsesTemporaryResponse,
          ),
      ],
      children: [
        if (matched)
          _Columns(count: wide ? 2 : 1, children: _applied(l10n, response))
        else if (outside) ...[
          Text(l10n.cdRespOutOfRangeHint, style: text.micro),
          for (final epoch in response.availableEpochs)
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 8,
              children: [
                Text(
                  epochText(l10n, epoch.start, epoch.end, offsetSeconds),
                  style: text.monoMicro,
                ),
                Text(
                  formatAndFile(epoch.format, epoch.sourceFile),
                  style: text.monoMicroMuted,
                ),
              ],
            ),
        ] else
          Text(l10n.cdRespMissingHint, style: text.microMuted),
      ],
    );
  }

  List<_Item> _applied(AppLocalizations l10n, ChannelResponseDetails response) {
    final format = formatAndFile(response.format, response.sourceFile);
    final frequency = response.sensitivityFreq ?? 0;
    return [
      _Item(l10n.cdRespFormat, format.isEmpty ? dash : format, wholeLine: true),
      _Item(
        l10n.cdRespSensitivity,
        '${measureText(response.sensitivity)}'
        '${response.sensitivity == null || frequency == 0 ? '' : ' @ ${hertzText(frequency)}'}',
      ),
      _Item(
        l10n.cdRespUnits,
        response.inputUnits.isEmpty ? dash : response.inputUnits,
      ),
      _Item(
        l10n.cdRespEpoch,
        response.epochStart == null
            ? dash
            : epochText(
                l10n,
                response.epochStart,
                response.epochEnd,
                offsetSeconds,
              ),
        wholeLine: true,
      ),
      _Item(l10n.cdRespStages, '${response.stageCount}'),
      _Item(
        'PAZ',
        response.hasPaz
            ? '${response.zerosCount} Z / ${response.polesCount} P'
                  '${response.normalizationA0 == null ? '' : ' · A0=${measureText(response.normalizationA0)}'}'
            : l10n.cdRespScalarOnly,
        words: !response.hasPaz,
      ),
    ];
  }

  Widget _event(BuildContext context, AppLocalizations l10n, bool wide) {
    final event = report.event;
    return _Section(
      title: l10n.cdSecEvent,
      children: event.hasOrigin
          ? [
              _Columns(
                count: wide ? 2 : 1,
                children: [
                  _Item(
                    l10n.cdEvDistAz,
                    '${fixed(event.distKm, 1)} km · '
                    '${fixed(event.azimuthDeg, 1)}°',
                  ),
                  _Item(
                    l10n.cdEvLocate,
                    event.usedInLocate ? l10n.cdEvUsed : l10n.cdEvNotUsed,
                    words: true,
                  ),
                  _Item(
                    l10n.cdEvMagnitudes,
                    event.usedInMagnitudes.isEmpty
                        ? l10n.cdEvNone
                        : event.usedInMagnitudes.join(', '),
                    wholeLine: true,
                  ),
                ],
              ),
              if (event.picks.isNotEmpty) const _Rule(),
              for (final pick in event.picks)
                _PickLine(pick: pick, offsetSeconds: offsetSeconds),
            ]
          : [Text(l10n.cdEvNoOrigin, style: context.qnText.microMuted)],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.children,
    this.badges = const [],
  });

  final String title;
  final List<Widget> badges;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => QnCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 4,
          children: [
            Semantics(
              header: true,
              child: Text(
                title,
                style: context.qnText.sm.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            if (badges.isNotEmpty)
              Wrap(spacing: 4, runSpacing: 4, children: badges),
          ],
        ),
        ...children,
      ],
    ),
  );
}

class _Rule extends StatelessWidget {
  const _Rule();

  @override
  Widget build(BuildContext context) =>
      SizedBox(height: 1, child: ColoredBox(color: context.qnColors.border));
}

class _HealthChip extends StatelessWidget {
  const _HealthChip(this.health);

  final ChannelHealth health;

  @override
  Widget build(BuildContext context) => QnChip(
    level: health.level,
    label: healthName(AppLocalizations.of(context), health),
  );
}

/// What the bar beside a wave row's label means in each colour.
///
/// Folded at first on a phone, where it is longer than the screen and the
/// same for every channel.
class _Legend extends StatefulWidget {
  const _Legend({required this.status, required this.columns});

  final ChannelStatus status;
  final int columns;

  @override
  State<_Legend> createState() => _LegendState();
}

class _LegendState extends State<_Legend> {
  bool? _open;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final status = widget.status;
    final open = _open ??= MediaQuery.sizeOf(context).shortestSide >= 600;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        QnPressable(
          expanded: open,
          fill: true,
          onPressed: () => setState(() => _open = !open),
          builder: (context, state) => ColoredBox(
            color: state.lit ? context.qnColors.raised : Colors.transparent,
            child: Row(
              spacing: 4,
              children: [
                Icon(
                  open ? Icons.expand_more : Icons.chevron_right,
                  size: context.qnDensity.icon,
                  color: context.qnColors.mutedForeground,
                ),
                Expanded(
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    spacing: 8,
                    children: [
                      Text(l10n.cdColorLegendTitle, style: text.microMuted),
                      if (open)
                        Text(
                          l10n.cdColorLegendPriority,
                          style: text.microMuted,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (open)
          _Columns(
            count: widget.columns,
            children: [
              for (final health in ChannelHealth.values)
                _LegendEntry(
                  health: health,
                  active: health == ChannelHealth.ready
                      ? status.issues.isEmpty
                      : status.issues.contains(health),
                ),
            ],
          ),
      ],
    );
  }
}

/// One colour of the legend.
class _LegendEntry extends StatelessWidget {
  const _LegendEntry({required this.health, required this.active});

  final ChannelHealth health;

  /// Whether the channel has it.
  final bool active;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    return Semantics(
      selected: active,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          color: active ? colors.raised : null,
          borderRadius: QnRadius.allSmall,
          border: Border.all(
            color: active ? colors.border : Colors.transparent,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Container(
              width: 3,
              height: 14,
              margin: const EdgeInsets.only(top: 2),
              color: health.level.colorOf(colors),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '${health.index + 1}. ',
                          style: text.monoMicroMuted,
                        ),
                        TextSpan(text: healthName(l10n, health)),
                      ],
                    ),
                    style: text.micro,
                  ),
                  Text(healthMeaning(l10n, health), style: text.microMuted),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    final danger = context.qnColors.danger;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: danger.withValues(alpha: 0.1),
        borderRadius: QnRadius.allSmall,
        border: Border.all(color: danger.withValues(alpha: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6,
        children: [
          const StatusIcon(StatusLevel.danger),
          Expanded(child: Text(message, style: context.qnText.micro)),
        ],
      ),
    );
  }
}

/// Cells side by side in [count] columns; an [_Item.wholeLine] has a line of
/// its own.
class _Columns extends StatelessWidget {
  const _Columns({required this.count, required this.children});

  final int count;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final lines = <List<Widget>>[];
    var open = false;
    for (final child in children) {
      final whole = child is _Item && child.wholeLine;
      if (whole || !open || lines.last.length == count) lines.add([]);
      lines.last.add(child);
      open = !whole;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        for (final line in lines)
          if (line case [_Item(wholeLine: true)])
            line.single
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                for (var i = 0; i < count; i++)
                  Expanded(child: i < line.length ? line[i] : const SizedBox()),
              ],
            ),
      ],
    );
  }
}

/// A name with its value under it. A long value takes a second line: there is
/// no pointer to hover it with.
class _Item extends StatelessWidget {
  const _Item(
    this.label,
    this.value, {
    this.level,
    this.words = false,
    this.wholeLine = false,
  });

  final String label;
  final String value;

  /// Set when the value is a problem.
  final StatusLevel? level;

  /// Whether the value is words, not a figure or a code.
  final bool words;

  final bool wholeLine;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    final level = this.level;
    final style = words ? text.sm : text.monoSm;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: text.microMuted),
          Row(
            spacing: 4,
            children: [
              if (level != null) StatusIcon(level),
              Flexible(
                child: Text(
                  value,
                  style: level == null
                      ? style
                      : style.copyWith(
                          color: level.colorOf(context.qnColors),
                          fontWeight: FontWeight.w600,
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PickLine extends StatelessWidget {
  const _PickLine({required this.pick, required this.offsetSeconds});

  final ChannelEventPickInfo pick;
  final int offsetSeconds;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final text = context.qnText;
    final residual = pick.residual;
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      spacing: 8,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: pick.phase,
                style: TextStyle(
                  color: pick.phase == 'P' ? colors.phaseP : colors.phaseS,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextSpan(text: ' ${clockMs(pick.time, offsetSeconds)} '),
              TextSpan(
                text: '(${pick.nslc.split('.').last})',
                style: TextStyle(color: colors.mutedForeground),
              ),
            ],
          ),
          style: text.monoMicro,
        ),
        Text(
          '${formatPickMethod(AppLocalizations.of(context), pick.method)}'
          ' · W${pick.weight}'
          '${residual == null ? '' : ' · ${signed(residual, 2)}s'}',
          style: text.monoMicroMuted,
        ),
      ],
    );
  }
}
