/// What a touched mark is, in a box beside it.
library;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/display/station_health.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';
import 'package:quakeneko_pocket/features/map/domain/map_marks.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Holds [child] beside the place [at] while the map moves under it, inside
/// the map: to the left of the place, or above it, where there is no room.
class MapTipFrame extends StatelessWidget {
  /// The box at [at] on the map of [controller].
  const MapTipFrame({
    required this.controller,
    required this.at,
    required this.child,
    super.key,
  });

  /// The map's.
  final QnMapController controller;

  /// The place it is about.
  final LatLon at;

  /// What it says.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    return IgnorePointer(
      child: CustomSingleChildLayout(
        delegate: _Beside(controller.camera, at),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 260),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: colors.panel,
            borderRadius: QnRadius.all,
            border: Border.all(color: colors.border),
            boxShadow: qnFloatingShadow,
          ),
          child: child,
        ),
      ),
    );
  }
}

class _Beside extends SingleChildLayoutDelegate {
  _Beside(this.camera, this.at) : super(relayout: camera);

  final ValueListenable<MapCamera> camera;
  final LatLon at;

  static const double _gap = 12;
  static const double _edge = 4;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.loosen().deflate(const EdgeInsets.all(_edge));

  @override
  Offset getPositionForChild(Size size, Size child) {
    final point = MapProjection(camera.value, size).offsetOf(at);
    double place(double at, double room, double length) {
      final after = at + _gap;
      final before = at - _gap - length;
      final start = after + length <= room - _edge ? after : before;
      final last = room - _edge - length;
      return start.clamp(_edge, last < _edge ? _edge : last);
    }

    return Offset(
      place(point.dx, size.width, child.width),
      place(point.dy, size.height, child.height),
    );
  }

  @override
  bool shouldRelayout(_Beside old) => old.camera != camera || old.at != at;
}

/// The lines of a tip.
class _TipLines extends StatelessWidget {
  const _TipLines(this.lines);

  final List<Widget> lines;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 2,
    children: lines,
  );
}

/// A station: its name, what the event made of it, how it is, its channels.
class StationTip extends StatelessWidget {
  /// The tip of [station].
  const StationTip({
    required this.station,
    required this.qc,
    required this.use,
    required this.hasEvent,
    this.health,
    super.key,
  });

  /// The station.
  final Station station;

  /// Its quality reason.
  final String? qc;

  /// What the event on the map made of it.
  final StationUse use;

  /// Whether there is an event on the map.
  final bool hasEvent;

  /// Its health.
  final StationHealth? health;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final qc = this.qc;
    final health = this.health;
    final channels = channelSummary(station);
    final name = station.name;
    TextStyle strong(Color color) =>
        text.sm.copyWith(color: color, fontWeight: FontWeight.w500);
    String reason(String code) => desktopText(l10n, 'qc.reason_$code') ?? code;
    return _TipLines([
      Text.rich(
        TextSpan(
          text: station.code,
          style: text.mono,
          children: [
            // Some networks have no name for a station but its code.
            if (name.isNotEmpty && name != station.sta)
              TextSpan(
                text: ' $name',
                style: text.ui.copyWith(color: colors.mutedForeground),
              ),
          ],
        ),
      ),
      if (qc != null && qc.isNotEmpty)
        isQcFault(qc)
            ? Text(
                '${l10n.mapStationAnomaly} · ${reason(qc)}',
                style: strong(colors.danger),
              )
            // The waves of a distant earthquake: a healthy station, still used.
            : Text(
                '${l10n.waveStatusTeleseismic} · ${reason(qc)}',
                style: strong(colors.warn),
              ),
      if (hasEvent && use != StationUse.excluded)
        Text(
          switch (use) {
            StationUse.magnitude => l10n.mapStationMagUsed,
            StationUse.used => l10n.mapStationLocateUsed,
            _ => l10n.mapStationUnused,
          },
          style: use == StationUse.unused
              ? text.smMuted
              : strong(colors.foreground),
        ),
      if (health != null)
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 4,
          children: [
            StatusIcon(health.level),
            Flexible(
              child: Text(
                health.status == ChannelHealth.ready ||
                        health.status == ChannelHealth.noData
                    ? _word(l10n, health.level)
                    : '${_word(l10n, health.level)} · '
                          '${desktopText(l10n, 'wave.status_${health.status.wire}') ?? health.status.wire}',
                style: text.sm,
              ),
            ),
          ],
        ),
      Text(
        channels.isEmpty ? l10n.mapNoChannels : channels,
        style: text.monoSmMuted,
      ),
      Text(l10n.mapStationHint, style: text.smMuted),
    ]);
  }

  static String _word(AppLocalizations l10n, StatusLevel level) =>
      desktopText(l10n, 'live.health.${level.name}') ?? level.name;
}

/// `BH ZNE · 00 HH ZNE`: the instruments of [station] with their components.
String channelSummary(Station station) => [
  for (final instrument in instrumentsOf(station))
    '${instrument.label} '
        '${instrument.components.map((item) => item.code).join()}',
].join(' · ');

/// An event of the workspace.
class WorkspaceTip extends StatelessWidget {
  /// The tip of [event]. [busy]: a job runs, and no other event can be chosen.
  const WorkspaceTip({
    required this.event,
    required this.current,
    required this.busy,
    required this.offsetSeconds,
    super.key,
  });

  /// The event.
  final WorkspaceEvent event;

  /// Whether it is the current one.
  final bool current;

  /// Whether a job runs.
  final bool busy;

  /// The display time zone.
  final int offsetSeconds;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final depth = depthText(
      l10n,
      event.depthKm,
      depthFixed: event.depthFixed,
      source: event.depthSource,
      digits: 1,
    );
    return _TipLines([
      Text(
        [
          '#${event.number}',
          localStamp(event.time, offsetSeconds),
          magnitudeBadge(event.magnitude),
          l10n.eventpanelDepth(depth: depth),
        ].join(' · '),
        style: text.mono,
      ),
      if (current)
        Text(
          l10n.mapWorkspaceCurrent,
          style: text.sm.copyWith(color: colors.accent),
        )
      else if (busy)
        Text(l10n.eventsBusy, style: text.sm.copyWith(color: colors.danger))
      else
        Text(l10n.mapWorkspaceHint, style: text.smMuted),
    ]);
  }
}

/// An automatic event.
class AutoTip extends StatelessWidget {
  /// The tip of [event].
  const AutoTip({required this.event, required this.offsetSeconds, super.key});

  /// The event.
  final AutoEventItem event;

  /// The display time zone.
  final int offsetSeconds;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    return _TipLines([
      Text(
        '${magnitudeBadge(event.magnitude)} · '
        '${localStamp(event.origin.time, offsetSeconds)}',
        style: text.mono,
      ),
      Text(
        '${placeText(event)} · ${autoStatusText(l10n, event)}',
        style: text.ui.copyWith(color: context.qnColors.mutedForeground),
      ),
      Text(l10n.mapAutoHint, style: text.smMuted),
    ]);
  }
}

/// A catalogue earthquake.
class CatalogTip extends StatelessWidget {
  /// The tip of [quake].
  const CatalogTip({
    required this.quake,
    required this.offsetSeconds,
    super.key,
  });

  /// The earthquake.
  final CatalogItem quake;

  /// The display time zone.
  final int offsetSeconds;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    return _TipLines([
      Text(
        '${magnitudeLabel(quake.magnitude, quake.magType)} · '
        '${localStamp(quake.time, offsetSeconds)}',
        style: text.mono,
      ),
      Text(
        quake.place,
        style: text.ui.copyWith(color: context.qnColors.mutedForeground),
      ),
      Text(AppLocalizations.of(context).mapCatalogHint, style: text.smMuted),
    ]);
  }
}
