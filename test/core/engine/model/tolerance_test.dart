import 'dart:collection';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/analysis.dart';
import 'package:quakeneko_pocket/core/engine/model/backup.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/channel_details.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/discord.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/intensity.dart';
import 'package:quakeneko_pocket/core/engine/model/magnitude.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/moment_tensor.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/spectro.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';

import '../notices.dart';

/// Every parser of the wire models. A reader that throws would take the whole
/// notice stream down for one bad field.
final Map<String, Object? Function(Object? json)> _parsers = {
  'ArrivalCircleItem': ArrivalCircleItem.fromJson,
  'ArrivalView': ArrivalView.fromJson,
  'AutoEventItem': AutoEventItem.fromJson,
  'AutoOrigin': AutoOrigin.fromJson,
  'AvailableServerStation': AvailableServerStation.fromJson,
  'AxisPeaks': AxisPeaks.fromJson,
  'BackupAppliedSection': BackupAppliedSection.fromJson,
  'BackupDiff': BackupDiff.fromJson,
  'BackupFile': BackupFile.fromJson,
  'BackupProblem': BackupProblem.fromJson,
  'BackupReply': BackupReply.fromJson,
  'BackupSectionInfo': BackupSectionInfo.tryParse,
  'BackupSectionPreview': BackupSectionPreview.fromJson,
  'BackupSummary': BackupSummary.fromJson,
  'CatalogItem': CatalogItem.fromJson,
  'CatalogView': CatalogView.fromJson,
  'ChannelAnalysisReport': ChannelAnalysisReport.fromJson,
  'ChannelBufferInfo': ChannelBufferInfo.fromJson,
  'ChannelDetailsReport': ChannelDetailsReport.fromJson,
  'ChannelEventInfo': ChannelEventInfo.fromJson,
  'ChannelEventPickInfo': ChannelEventPickInfo.fromJson,
  'ChannelLatency': ChannelLatency.fromJson,
  'ChannelPrefs': ChannelPrefs.fromJson,
  'ChannelQcIssue': ChannelQcIssue.fromJson,
  'ChannelResponseDetails': ChannelResponseDetails.fromJson,
  'ChannelSourceInfo': ChannelSourceInfo.fromJson,
  'CmtFitView': CmtFitView.fromJson,
  'CmtView': CmtView.fromJson,
  'ComponentCalibrationInfo': ComponentCalibrationInfo.fromJson,
  'ConfigLimits': ConfigLimits.fromJson,
  'ConfigView': ConfigView.fromJson,
  'CsisAnalysis': CsisAnalysis.fromJson,
  'CwaAnalysis': CwaAnalysis.fromJson,
  'CwaOldAnalysis': CwaOldAnalysis.fromJson,
  'DataSourceConfig': DataSourceConfig.fromJson,
  'DepthPhasesSummary': DepthPhasesSummary.fromJson,
  'DiscordLimits': DiscordLimits.fromJson,
  'DiscordSettings': DiscordSettings.fromJson,
  'DisplaySettings': DisplaySettings.fromJson,
  'DownloadedInfo': DownloadedInfo.fromJson,
  'DroppedPaths': DroppedPaths.fromJson,
  'EngineeringMetrics': EngineeringMetrics.fromJson,
  'EventReference': EventReference.fromJson,
  'EventScope': EventScope.fromJson,
  'EventView': EventView.fromJson,
  'FocalPlaneView': FocalPlaneView.fromJson,
  'FourierData': FourierData.fromJson,
  'GeneralSettings': GeneralSettings.fromJson,
  'GlobalStationEntry': GlobalStationEntry.fromJson,
  'GlobalStationsView': GlobalStationsView.fromJson,
  'GroundMotionAnalysis': GroundMotionAnalysis.fromJson,
  'HeadlineMagnitude': HeadlineMagnitude.fromJson,
  'HistoryAttemptView': HistoryAttemptView.fromJson,
  'HistoryProgressView': HistoryProgressView.fromJson,
  'HistoryReportView': HistoryReportView.fromJson,
  'HistorySourceCatalog': HistorySourceCatalog.fromJson,
  'HistorySourceOption': HistorySourceOption.fromJson,
  'HistoryStationReportView': HistoryStationReportView.fromJson,
  'HistoryView': HistoryView.fromJson,
  'ImportCounts': ImportCounts.fromJson,
  'IntensityMapView': IntensityMapView.fromJson,
  'JmaAnalysis': JmaAnalysis.fromJson,
  'KeyCombo': KeyCombo.fromJson,
  'LinkPhase': LinkPhase.parse,
  'LocateSettings': LocateSettings.fromJson,
  'LpgmAnalysis': LpgmAnalysis.fromJson,
  'MagnitudeDiagnosticView': MagnitudeDiagnosticView.fromJson,
  'MagnitudeView': MagnitudeView.fromJson,
  'MapSettings': MapSettings.fromJson,
  'MessageView': MessageView.fromJson,
  'MmiAnalysis': MmiAnalysis.fromJson,
  'MonitorCirclesView': MonitorCirclesView.fromJson,
  'MonitorLimits': MonitorLimits.fromJson,
  'MonitorPickItem': MonitorPickItem.fromJson,
  'MonitorReplay': MonitorReplay.fromJson,
  'MonitorScanView': MonitorScanView.fromJson,
  'MonitorSettings': MonitorSettings.fromJson,
  'MonitorView': MonitorView.fromJson,
  'MseedLoadedView': MseedLoadedView.fromJson,
  'NiedAnalysis': NiedAnalysis.fromJson,
  'Nslc': Nslc.fromJson,
  'NtpStatus': NtpStatus.fromJson,
  'OriginView': OriginView.fromJson,
  'PickItem': PickItem.fromJson,
  'PlotSeries': PlotSeries.fromJson,
  'Polarity': Polarity.parse,
  'PrerequisitesView': PrerequisitesView.fromJson,
  'ProgressRow': ProgressRow.fromJson,
  'ProgressView': ProgressView.fromJson,
  'QcMetrics': QcMetrics.fromJson,
  'ResponseEpochEntry': ResponseEpochEntry.fromJson,
  'ResponseEpochSpan': ResponseEpochSpan.fromJson,
  'ResponseImportStats': ResponseImportStats.fromJson,
  'ResponseInventorySummary': ResponseInventorySummary.fromJson,
  'ResponseSpectraData': ResponseSpectraData.fromJson,
  'ReviewRef': ReviewRef.tryParse,
  'SavedEvent': SavedEvent.fromJson,
  'SavedEventsView': SavedEventsView.fromJson,
  'SavedSource': SavedSource.fromJson,
  'ScalarSeries': ScalarSeries.fromJson,
  'ScaleReading': ScaleReading.fromJson,
  'SourceStatusView': SourceStatusView.fromJson,
  'SourceTestResult': SourceTestResult.fromJson,
  'SpectroDbRange': SpectroDbRange.fromJson,
  'Station': Station.fromJson,
  'StationChannel': StationChannel.fromJson,
  'StationIntensity': StationIntensity.fromJson,
  'StationQcIssue': StationQcIssue.fromJson,
  'StationScales': StationScales.fromJson,
  'StationsSettings': StationsSettings.fromJson,
  'SubscriptionsSettings': SubscriptionsSettings.fromJson,
  'TablesView': TablesView.fromJson,
  'TeleseismItem': TeleseismItem.fromJson,
  'TierDuration': TierDuration.fromJson,
  'TimeWindow': TimeWindow.tryParse,
  'VelocityModelView': VelocityModelView.fromJson,
  'WaveFilter': WaveFilter.fromJson,
  'WebhookConfig': WebhookConfig.fromJson,
  'WorkspaceEvent': WorkspaceEvent.fromJson,
};

/// An object that answers every key, so each field is read with this value
/// whatever its name is.
final class _Everything extends UnmodifiableMapBase<String, Object?> {
  _Everything(this.value);

  final Object? value;

  @override
  Iterable<String> get keys => const ['x'];

  @override
  Object? operator [](Object? key) => value;

  @override
  bool containsKey(Object? key) => true;
}

/// Values no field expects.
final List<Object?> _hostile = [
  null,
  true,
  -1,
  1.5,
  double.nan,
  double.infinity,
  '',
  'x',
  const <Object?>[],
  const <Object?>[null, 1, 'x', <Object?>[], <String, Object?>{}],
  const <String, Object?>{},
  const <Object?, Object?>{1: 2},
];

void main() {
  for (final MapEntry(key: name, value: parse) in _parsers.entries) {
    test('$name reads anything without throwing', () {
      for (final value in _hostile) {
        expect(() => parse(value), returnsNormally, reason: '$value');
        // The same value in every field, then one level further down.
        final object = _Everything(value);
        expect(() => parse(object), returnsNormally, reason: 'fields: $value');
        expect(
          () => parse(_Everything(object)),
          returnsNormally,
          reason: 'objects of: $value',
        );
        expect(
          () => parse(_Everything([object, object])),
          returnsNormally,
          reason: 'lists of: $value',
        );
      }
    });
  }

  test('every notice survives missing and mistyped fields', () {
    for (final type in [
      'status',
      'sources',
      'stations',
      'data_changed',
      'coverage_changed',
      'stats',
      'problem',
      'event',
      'catalog',
      'saved_events',
      'monitor',
      'auto_events',
      'monitor_alert',
      'monitor_scan',
      'monitor_picks',
      'monitor_circles',
      'mseed_loaded',
      'history',
      'station_qc',
      'intensity_progress',
      'config',
      'responses',
      'review',
    ]) {
      expect(Notice.parse(notice(type)), isNot(isA<UnknownNotice>()));
      for (final value in _hostile) {
        expect(
          () => Notice.parse(notice(type, _Everything(value))),
          returnsNormally,
          reason: '$type: $value',
        );
      }
    }
  });

  test('a place that is missing is unknown and not off Africa', () {
    expect(CatalogItem.fromJson(const {'id': 'a', 'lat': null}).lat, isNaN);
    expect(EventReference.fromJson(const {'catalog_id': 'a'}).lon, isNaN);
    expect(AutoOrigin.fromJson(const {'time': 1}).lat, isNaN);
    expect(ArrivalCircleItem.fromJson(const {'station': 'a'}).lat, isNaN);
    expect(MonitorCirclesView.fromJson(const {'event_id': 'a'}).lon, isNaN);
  });

  test('one bad field costs that field and not the view', () {
    final view = EventView.fromJson(
      eventView({
        'revision': 'three',
        'picks': [
          pick('p1'),
          'not a pick',
          {...pick('p2'), 'time': 'soon', 'weight': null},
        ],
        'origin': {'lat': 23.9, 'lon': '121.6', 'depth_source': 'guess'},
        'pending': 7,
      }),
    );
    expect(view.revision, 0);
    expect(view.picks.map((pick) => (pick.id, pick.time, pick.weight)), [
      ('p1', 30.0, 0),
      ('p2', 0.0, 0),
    ]);
    expect(view.origin!.located, isFalse);
    expect(view.origin!.depthSource, DepthSource.free);
    expect(view.pending, isNull);
    expect(view.dirty, isTrue);
  });
}
