// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get a11yBack => 'Back';

  @override
  String get a11yClearSearch => 'Clear search';

  @override
  String a11yCrosshair({required Object time}) {
    return 'Crosshair at $time';
  }

  @override
  String a11yEventMarker({required Object magnitude, required Object time}) {
    return 'Earthquake $magnitude, $time';
  }

  @override
  String get a11yMapZoomIn => 'Zoom the map in';

  @override
  String get a11yMapZoomOut => 'Zoom the map out';

  @override
  String get a11yMore => 'More options';

  @override
  String get a11yPanelTabs => 'Panel tabs';

  @override
  String a11yPickMarker({
    required Object phase,
    required Object station,
    required Object time,
  }) {
    return '$phase pick at $station, $time';
  }

  @override
  String a11yPlot({required Object channel, required Object kind}) {
    return '$channel: $kind';
  }

  @override
  String a11yRowLabel({required Object channel, required Object status}) {
    return '$channel, $status';
  }

  @override
  String a11yStationMarker({required Object station, required Object status}) {
    return 'Station $station, $status';
  }

  @override
  String a11yUnread({required Object n}) {
    return '$n unread';
  }

  @override
  String get aboutVersion => 'Version';

  @override
  String get actionClose => 'Close';

  @override
  String get actionConnect => 'Connect';

  @override
  String get actionDisconnect => 'Disconnect';

  @override
  String get actionDone => 'Done';

  @override
  String get actionNext => 'Next';

  @override
  String get actionQuit => 'Quit';

  @override
  String get actionRestart => 'Restart';

  @override
  String get actionSettings => 'Settings';

  @override
  String get analysisAcc => 'Acceleration';

  @override
  String get analysisAriasIntensity => 'Arias Intensity (Iₐ)';

  @override
  String get analysisAvailableEpochs => 'Available epochs in DB';

  @override
  String get analysisAxisAriasPercent => 'Arias intensity (%)';

  @override
  String get analysisAxisFourierAmplitude => 'Fourier amplitude';

  @override
  String get analysisAxisJmaIntensity => 'JMA intensity';

  @override
  String get analysisBadge1comp => '1-Component';

  @override
  String get analysisBadge3comp => '3-Component';

  @override
  String get analysisBracketedDuration => 'Bracketed Duration';

  @override
  String get analysisCalAuto => 'Auto Deconvolution (DB / FDSN)';

  @override
  String get analysisCalGdms => 'GDMS Pre-calibrated (10⁴ counts/gal)';

  @override
  String get analysisCalibrationMode => 'Calibration mode';

  @override
  String get analysisColStandard => 'Standard / Metric';

  @override
  String get analysisColVector => '3D Vector';

  @override
  String get analysisComputing =>
      'Removing instrument response & computing intensities…';

  @override
  String analysisDeconvParams({
    required Object preFilt,
    required Object waterLevel,
  }) {
    return 'pre_filt = [$preFilt] Hz · water_level = $waterLevel dB';
  }

  @override
  String get analysisDisp => 'Displacement';

  @override
  String get analysisDominantFreq => 'Dominant Frequency';

  @override
  String get analysisDropNoResponse =>
      'None of these files is an instrument response file (SEED RESP, SeisComP XML, StationXML)';

  @override
  String get analysisDropRelease =>
      'Release to add the response files, then choose to use them for now or save them';

  @override
  String get analysisDurationTableTitle =>
      'Intensity Tier Durations (CWA / JMA)';

  @override
  String get analysisEngTableTitle => 'Engineering Ground-Motion Metrics';

  @override
  String get analysisFourierTitle => 'Fourier Amplitude Spectrum';

  @override
  String get analysisGmTableTitle => 'Ground-Motion Maxima Comparison';

  @override
  String get analysisHorizontal => 'Horizontal';

  @override
  String get analysisHusidTitle => 'Husid Normalized Energy (Arias)';

  @override
  String get analysisHvsrNeed3comp => 'Requires 3 components for H/V';

  @override
  String get analysisHvsrTitle => 'H/V Spectral Ratio (HVSR)';

  @override
  String get analysisJmaRtTitle => 'JMA Realtime Intensity (reference)';

  @override
  String analysisLpgmClass({required Object n}) {
    return 'Class $n';
  }

  @override
  String analysisMetaDamping({required Object h}) {
    return 'Damping h = $h';
  }

  @override
  String analysisMetaWindow({
    required Object dur,
    required Object end,
    required Object start,
  }) {
    return 'Window $start–$end ($dur s)';
  }

  @override
  String get analysisMissingRespDesc =>
      'No valid instrument response covers this channel at the waveform timestamp. Analysis was skipped to avoid invalid intensities and physical units.';

  @override
  String get analysisMissingRespDropHint =>
      'Drag response files onto this page, or import SEED RESP, SeisComP XML or StationXML files or folders in Instrument responses; the analysis runs again after the import.';

  @override
  String get analysisMissingRespGdmsHint =>
      'If this waveform is already GDMS pre-calibrated (10⁴ counts/gal), switch to GDMS mode in the toolbar.';

  @override
  String get analysisMissingRespTitle => 'Instrument response required';

  @override
  String get analysisOutOfRangeTitle =>
      'Instrument response epoch out of range';

  @override
  String get analysisParzenSmoothing => '0.4 Hz Parzen smoothing';

  @override
  String get analysisPgaSeriesTitle => 'PGA (3D vector) · CWA PGA tiers';

  @override
  String analysisPgaSingleAxis({required Object pga}) {
    return 'Single-axis PGA $pga gal';
  }

  @override
  String get analysisPgvNoteUnder80 => 'PGA < 80 gal: CWA tier uses PGA';

  @override
  String get analysisPgvSeriesTitle =>
      'PGV (3D vector) · CWA PGV tiers (PGA ≥ 80 gal)';

  @override
  String get analysisRateTooLow => 'Rate too low';

  @override
  String get analysisRespColAxis => 'Axis';

  @override
  String get analysisRespColEpoch => 'Valid Epoch Range';

  @override
  String get analysisRespColFile => 'Response File';

  @override
  String get analysisRespColSensitivity => 'Sensitivity';

  @override
  String get analysisRespColStatus => 'Status';

  @override
  String get analysisRespColUnits => 'Units';

  @override
  String analysisRespFileStages({
    required Object file,
    required Object format,
    required Object n,
  }) {
    return '$file ($format, $n stages)';
  }

  @override
  String get analysisRespTableTitle =>
      'Instrument Response Deconvolution Audit';

  @override
  String get analysisResponseSpectraHeading => 'Response Spectra (0.05–20 s)';

  @override
  String get analysisRmsAcc => 'RMS Acceleration (D₅₋₉₅)';

  @override
  String get analysisSaTitle => 'Pseudo-Acceleration Response Spectrum (Sa)';

  @override
  String analysisSampleCount({required Object n}) {
    return '$n samples';
  }

  @override
  String get analysisScaleCsis => 'China CSIS';

  @override
  String get analysisScaleCwa => 'Taiwan CWA 2020';

  @override
  String get analysisScaleCwaOld => 'CWA pre-2020';

  @override
  String get analysisScaleJma => 'Japan JMA';

  @override
  String get analysisScaleLpgm => 'Japan LPGM';

  @override
  String get analysisScaleMmi => 'USGS MMI';

  @override
  String get analysisShareBtn => 'Share Image';

  @override
  String get analysisShareCopied =>
      'Copied 2400×1760 detailed analysis PNG to clipboard.';

  @override
  String get analysisShareTitle => 'Detailed Ground-Motion & Intensity Report';

  @override
  String get analysisShareWatermark =>
      'QuakeNeko Ground-Motion & Intensity Report';

  @override
  String get analysisStatusCalibrated => 'Instrument response removed';

  @override
  String get analysisStatusUncalibrated =>
      'No valid response epoch applied (import RESP / SeisComP XML / StationXML)';

  @override
  String get analysisSvTitle => 'Relative Velocity Response Spectrum (Sv)';

  @override
  String get analysisTabHusid => 'Arias / Husid';

  @override
  String get analysisTabHvsr => 'HVSR';

  @override
  String get analysisTabLpgm => 'LPGM';

  @override
  String get analysisVel => 'Velocity';

  @override
  String get analysisWaveformTime => 'Waveform span';

  @override
  String get analysisWindowFull => 'Full buffer';

  @override
  String get analysisWindowTitle => 'Ground-Motion Analysis';

  @override
  String get analysisWindowViewport => 'Current view';

  @override
  String get appName => 'QuakeNeko Pocket';

  @override
  String armCancel({required Object phase}) {
    return 'Cancel placing $phase';
  }

  @override
  String armHint({required Object phase}) {
    return 'Tap a trace to place $phase; hold to read the time first, release to place it';
  }

  @override
  String armRelease({required Object phase}) {
    return 'Release to place $phase';
  }

  @override
  String get axisEastCounts => 'East (counts)';

  @override
  String get axisFrequencyHz => 'Frequency (Hz)';

  @override
  String get axisH1Counts => 'Horizontal 1 (counts)';

  @override
  String get axisH2Counts => 'Horizontal 2 (counts)';

  @override
  String get axisNorthCounts => 'North (counts)';

  @override
  String get axisPeriodS => 'Period (s)';

  @override
  String get axisPsdAcceleration => 'PSD (dB re 1 (m/s²)²/Hz)';

  @override
  String get axisPsdCounts => 'PSD (dB re 1 count²/Hz)';

  @override
  String get backgroundBlocked =>
      'Notifications are turned off for QuakeNeko or for background monitoring, so the monitor stops once you leave the app. Allow them here, or in the system settings.';

  @override
  String get backgroundChannel => 'Background monitoring';

  @override
  String get backgroundDenied =>
      'Background monitoring has to show a notification, and the system did not allow it, so it is still off. Allow notifications here, or in the system settings if you turned them down before.';

  @override
  String get backgroundIosNote =>
      'iOS does not let an app keep monitoring in the background: the auto monitor stops, and sends no alerts, once you leave the app or lock the screen.';

  @override
  String get backgroundKeep => 'Keep monitoring in the background';

  @override
  String get backgroundKeepTip =>
      'Goes on receiving data and locating earthquakes after you leave the app or lock the screen. It uses more battery and mobile data, and a notification stays visible while the monitor runs; you can stop it from there.';

  @override
  String get backgroundMonitorNote =>
      'The auto monitor runs only while the app is open. It stops, and sends no alerts, in the background or with the screen locked.';

  @override
  String get backgroundMonitorNoteKept =>
      'The auto monitor goes on in the background and with the screen locked. Swiping the app out of the recent apps ends it.';

  @override
  String get backgroundNoticeError => 'The auto monitor has an error';

  @override
  String get backgroundNoticeErrorBody => 'Open the app to see the log.';

  @override
  String get backgroundNoticeNoData =>
      'Too few stations to locate an earthquake';

  @override
  String get backgroundNoticeOffline => 'No connection to the stations';

  @override
  String get backgroundNoticeOfflineBody =>
      'No earthquake can be detected until the data comes in again.';

  @override
  String get backgroundNoticeRunning => 'Auto monitor is running';

  @override
  String get backgroundRefused =>
      'The system refused to let QuakeNeko run in the background, so the monitor stops once you leave the app.';

  @override
  String get backgroundRestricted =>
      'The system restricts the battery use of QuakeNeko, so the monitor stops once you leave the app. Change it in the system settings, under Battery of this app.';

  @override
  String backgroundStations({required Object live, required Object total}) {
    return '$live of $total stations send live data';
  }

  @override
  String get backgroundStop => 'Stop monitoring';

  @override
  String backupApplied({required Object n}) {
    return 'Sections imported: $n';
  }

  @override
  String backupAppliedCounts({
    required Object added,
    required Object changed,
    required Object removed,
    required Object section,
  }) {
    return '$section: +$added ~$changed −$removed';
  }

  @override
  String backupApply({required Object n}) {
    return 'Apply ($n)';
  }

  @override
  String get backupCancel => 'Cancel';

  @override
  String backupChangesFor({required Object mode}) {
    return 'Changes shown for $mode';
  }

  @override
  String get backupExpired => 'The preview has expired. Import the file again.';

  @override
  String get backupExport => 'Export…';

  @override
  String get backupExportHint =>
      'Saves the ticked sections to a .json.gz file. Window positions and instrument responses are left out unless you tick them.';

  @override
  String get backupExportTitle => 'Export settings';

  @override
  String backupExported({required Object path, required Object size}) {
    return 'Saved to $path ($size)';
  }

  @override
  String backupFailed({required Object detail}) {
    return 'Backup failed: $detail';
  }

  @override
  String backupFileMeta({required Object created, required Object version}) {
    return 'Saved by QuakeNeko $version · $created';
  }

  @override
  String get backupImport => 'Import…';

  @override
  String get backupImportHint =>
      'Opens a settings file and shows what it would change. Nothing changes until you apply.';

  @override
  String get backupImportTitle => 'Import settings';

  @override
  String get backupIncludeDownloaded => 'Include downloaded responses';

  @override
  String backupIncludeDownloadedCount({
    required Object items,
    required Object size,
  }) {
    return '$items epochs · $size';
  }

  @override
  String get backupLoading => 'Reading the settings…';

  @override
  String get backupMode => 'Import mode';

  @override
  String get backupModeMerge => 'Merge';

  @override
  String get backupModeOverwrite => 'Overwrite';

  @override
  String get backupModeSkip => 'Skip';

  @override
  String get backupNoChange => 'No change';

  @override
  String get backupProblemAppliesOnRestart => 'Takes effect after a restart';

  @override
  String get backupProblemCorruptGzip => 'The compressed file is damaged';

  @override
  String get backupProblemDroppedReference => 'A reference will be dropped';

  @override
  String get backupProblemDuplicateKey => 'Duplicate entry';

  @override
  String get backupProblemInvalidJson => 'The file is not valid JSON';

  @override
  String get backupProblemInvalidSection => 'The section is malformed';

  @override
  String get backupProblemInvalidValue => 'Invalid value';

  @override
  String get backupProblemMissingField => 'A required field is missing';

  @override
  String get backupProblemNewerSchema => 'Saved by a newer QuakeNeko';

  @override
  String get backupProblemNotAnArchive => 'Not a QuakeNeko settings file';

  @override
  String get backupProblemNotGzipOrJson => 'Not a gzip or JSON file';

  @override
  String get backupProblemTooLarge => 'The file is too large';

  @override
  String get backupProblemUnknownSection => 'Not known to this version';

  @override
  String get backupProblemUnsupportedVersion =>
      'Saved in a format this version cannot read';

  @override
  String get backupReadOnly =>
      'Saved by a newer QuakeNeko; it cannot be exported';

  @override
  String backupRedacted({required Object ids}) {
    return 'Sign-in details were removed from the URLs of: $ids';
  }

  @override
  String get backupRestartNeeded =>
      'Some imported settings take effect after a restart.';

  @override
  String get backupSectionChannelPrefs => 'Per-channel display';

  @override
  String get backupSectionDisplay => 'Display';

  @override
  String get backupSectionGeneral => 'General';

  @override
  String get backupSectionKeybindings => 'Keyboard shortcuts';

  @override
  String get backupSectionLocate => 'Picking & location';

  @override
  String get backupSectionMap => 'Map';

  @override
  String get backupSectionMonitor => 'Auto monitor';

  @override
  String get backupSectionResponses => 'Instrument responses';

  @override
  String get backupSectionSources => 'Data sources';

  @override
  String get backupSectionStations => 'Station choices';

  @override
  String get backupSectionSubscriptions => 'Subscribed channels';

  @override
  String get backupSectionTime => 'Time server';

  @override
  String get backupSectionWindow => 'Window positions';

  @override
  String get backupSectionWorkspace => 'Main window layout';

  @override
  String backupSummaryChannelPrefsOne({required Object count}) {
    return '$count channel';
  }

  @override
  String backupSummaryChannelPrefsOther({required Object count}) {
    return '$count channels';
  }

  @override
  String backupSummaryDisplay({
    required Object density,
    required Object palette,
    required Object picks,
    required Object window,
  }) {
    return '$density density, picks: $picks, $palette palette, $window s spectrogram window';
  }

  @override
  String get backupSummaryEmpty => '—';

  @override
  String backupSummaryGeneral({
    required Object locale,
    required Object theme,
    required Object timezone,
  }) {
    return '$locale, $timezone, $theme theme';
  }

  @override
  String backupSummaryKeybindingsOne({required Object count}) {
    return '$count shortcut changed';
  }

  @override
  String backupSummaryKeybindingsOther({required Object count}) {
    return '$count shortcuts changed';
  }

  @override
  String backupSummaryLocate({required Object model, required Object terms}) {
    return '$model, $terms';
  }

  @override
  String backupSummaryMap({required Object base_}) {
    return '$base_ base map';
  }

  @override
  String backupSummaryMonitor({
    required Object magnitude,
    required Object step,
    required Object window,
  }) {
    return 'Every $step s over $window s, alert at M$magnitude';
  }

  @override
  String backupSummaryNewerSchema({required Object schema}) {
    return 'Saved by a newer QuakeNeko (schema $schema)';
  }

  @override
  String get backupSummaryNtpBuiltIn => 'Built-in NTP server';

  @override
  String backupSummaryNtpServer({required Object host}) {
    return 'NTP server $host';
  }

  @override
  String backupSummaryResponsesOne({
    required Object count,
    required Object downloaded,
    required Object imported,
    required Object stations,
  }) {
    return '$count response epoch ($imported imported, $downloaded downloaded), stations: $stations';
  }

  @override
  String backupSummaryResponsesOther({
    required Object count,
    required Object downloaded,
    required Object imported,
    required Object stations,
  }) {
    return '$count response epochs ($imported imported, $downloaded downloaded), stations: $stations';
  }

  @override
  String get backupSummarySeparator => ', ';

  @override
  String backupSummarySourcesOne({
    required Object count,
    required Object names,
  }) {
    return '$count source: $names';
  }

  @override
  String backupSummarySourcesOther({
    required Object count,
    required Object names,
  }) {
    return '$count sources: $names';
  }

  @override
  String get backupSummaryStationTermsOff => 'station terms off';

  @override
  String get backupSummaryStationTermsOn => 'station terms on';

  @override
  String backupSummaryStationsOne({
    required Object count,
    required Object picker,
  }) {
    return '$count history station, $picker picker';
  }

  @override
  String backupSummaryStationsOther({
    required Object count,
    required Object picker,
  }) {
    return '$count history stations, $picker picker';
  }

  @override
  String backupSummarySubscriptions({
    required Object pinned,
    required Object unpinned,
  }) {
    return 'Channels: $pinned pinned, $unpinned unpinned';
  }

  @override
  String backupSummaryWindowOne({required Object count}) {
    return '$count window';
  }

  @override
  String backupSummaryWindowOther({required Object count}) {
    return '$count windows';
  }

  @override
  String backupSummaryWorkspaceOne({required Object count}) {
    return '$count channel row';
  }

  @override
  String backupSummaryWorkspaceOther({required Object count}) {
    return '$count channel rows';
  }

  @override
  String backupWhyError({required Object reason}) {
    return 'Cannot be imported: $reason';
  }

  @override
  String get backupWhyUnknown =>
      'Not known to this version; it will be ignored';

  @override
  String catalogDepth({required Object km}) {
    return 'Depth $km km';
  }

  @override
  String catalogFetchFailed({required Object text}) {
    return 'Could not update the catalogue: $text';
  }

  @override
  String get catalogLoading => 'Loading the catalogue…';

  @override
  String get catalogNone => 'No M3+ earthquakes in the last 7 days';

  @override
  String get catalogRefresh => 'Refresh';

  @override
  String get catalogRetry => 'Retry';

  @override
  String get catalogSource => 'USGS · Taiwan region · 7 days · M≥3';

  @override
  String catalogUpdatedAt({required Object time}) {
    return 'Updated $time';
  }

  @override
  String get cdBufferSpan => 'Buffered span';

  @override
  String get cdColorLegendPriority => 'Highest to lowest priority';

  @override
  String get cdColorLegendTitle => 'Status Bar Color Legend';

  @override
  String get cdCoords => 'Coordinates (Lat / Lon)';

  @override
  String get cdCopyAll => 'Copy details';

  @override
  String get cdDuration => 'Buffered duration';

  @override
  String get cdElev => 'Elevation';

  @override
  String get cdEndpoint => 'Endpoint';

  @override
  String get cdEvDistAz => 'Distance / Azimuth';

  @override
  String get cdEvLocate => 'Location';

  @override
  String get cdEvMagnitudes => 'Magnitudes';

  @override
  String get cdEvNoOrigin => 'Current event is not located yet';

  @override
  String get cdEvNone => 'None';

  @override
  String get cdEvNotUsed => 'Not used';

  @override
  String get cdEvUsed => 'Used';

  @override
  String get cdEvent => 'Current event';

  @override
  String get cdLatency => 'Live latency';

  @override
  String get cdLoading => 'Inspecting channel details…';

  @override
  String get cdMode => 'Mode';

  @override
  String get cdModeFile => 'Local file';

  @override
  String get cdModeHistory => 'History fetch';

  @override
  String get cdModeLive => 'Live stream';

  @override
  String get cdNoData => 'No data';

  @override
  String get cdOrientation => 'Azimuth / Dip';

  @override
  String get cdProtocol => 'Protocol';

  @override
  String get cdQcClippedPct => 'Rail clipped';

  @override
  String get cdQcDrift10s => '10s baseline drift (90%)';

  @override
  String get cdQcDriftIqr => '2s baseline drift (IQR)';

  @override
  String get cdQcDriftP95 => '2s baseline drift (90%)';

  @override
  String get cdQcEncoding => 'Sample type';

  @override
  String get cdQcFloat => 'Floating point';

  @override
  String get cdQcInteger => 'Integer ADC';

  @override
  String get cdQcLocalAc => '2s background AC';

  @override
  String get cdQcMean => 'Mean (DC offset)';

  @override
  String get cdQcMinMax => 'Min / Max';

  @override
  String get cdQcNoSamples =>
      'No waveform samples available in the inspected window.';

  @override
  String get cdQcP2p => 'Peak-to-peak';

  @override
  String get cdQcPass => 'Passed';

  @override
  String get cdQcSamePct => 'Identical consecutive';

  @override
  String get cdQcStationExcluded => 'Channel OK · Station excluded';

  @override
  String get cdQcStatus => 'QC status';

  @override
  String get cdQcWindow => 'QC window';

  @override
  String get cdRefresh => 'Refresh';

  @override
  String get cdRespEpoch => 'Validity epoch';

  @override
  String get cdRespFormat => 'Format & source';

  @override
  String get cdRespMatchedDb => 'Matched from library';

  @override
  String get cdRespMatchedMetadata => 'Matched from metadata';

  @override
  String get cdRespMissing => 'Missing response';

  @override
  String get cdRespMissingHint =>
      'No instrument response found for this channel. Import SEED RESP, SeisComP XML, or StationXML in Settings.';

  @override
  String get cdRespOpenEnd => 'present';

  @override
  String get cdRespOutOfRange => 'Epoch out of range';

  @override
  String get cdRespOutOfRangeHint =>
      'Stored responses exist for this channel, but none cover the waveform timestamp:';

  @override
  String get cdRespScalarOnly => 'Scalar sensitivity only (no PAZ)';

  @override
  String get cdRespSensitivity => 'Overall sensitivity';

  @override
  String get cdRespStages => 'Stages';

  @override
  String get cdRespUnits => 'Input units';

  @override
  String get cdResponse => 'Response';

  @override
  String get cdSampleRate => 'Sample rate';

  @override
  String get cdSamplesGaps => 'Samples / Segments / Gaps';

  @override
  String cdSamplesGapsFmt({
    required Object gaps,
    required Object samples,
    required Object segments,
  }) {
    return '$samples · $segments seg · $gaps gaps';
  }

  @override
  String get cdSecEvent => 'Current Event';

  @override
  String get cdSecIdentity => 'Station & Channel';

  @override
  String get cdSecQc => 'Waveform QC';

  @override
  String get cdSecResponse => 'Instrument Response';

  @override
  String get cdSecSource => 'Source & Buffer';

  @override
  String get cdSecStatus => 'Channel Status';

  @override
  String get cdSiblings => 'Station channels';

  @override
  String get cdSource => 'Source';

  @override
  String get cdSourceName => 'Source name';

  @override
  String get cdStation => 'Station';

  @override
  String cdStationQcBanner({required Object reason}) {
    return 'Note: all vertical channels on this station failed QC ($reason); the station is excluded from auto-picking and magnitudes.';
  }

  @override
  String cdStatusDetailGaps({required Object n}) {
    return '$n waveform gap(s) in buffer';
  }

  @override
  String cdStatusDetailLowRate({required Object hz}) {
    return 'Sample rate $hz Hz (below 20 Hz; AI picker unavailable)';
  }

  @override
  String get cdStatusDetailRespOutOfRange =>
      'Response epochs do not cover this waveform window; check imported response dates';

  @override
  String get cdTitle => 'Channel Details';

  @override
  String get cdUnknown => 'Unknown';

  @override
  String channelsStationCount({required Object n}) {
    return '$n stations';
  }

  @override
  String get clockLocal => 'Local';

  @override
  String get clockNtp => 'NTP';

  @override
  String get clockUtc => 'UTC';

  @override
  String confirmAutopickBody({required Object n}) {
    return 'There are $n manual pick(s). Running auto-pick will clear all manual picks and re-pick from scratch. Continue?';
  }

  @override
  String get confirmAutopickConfirm => 'Clear & Auto-pick';

  @override
  String get confirmAutopickTitle => 'Clear Manual Picks';

  @override
  String get confirmCancel => 'Cancel';

  @override
  String get confirmDiscard => 'Discard';

  @override
  String get confirmSaveContinue => 'Save and continue';

  @override
  String get confirmSeparator => ', ';

  @override
  String get confirmTitle => 'Unsaved changes';

  @override
  String confirmUnsavedMany({required Object events}) {
    return 'Events $events have unsaved changes.';
  }

  @override
  String confirmUnsavedOne({required Object events}) {
    return 'Event $events has unsaved changes.';
  }

  @override
  String get crashReload => 'Reload';

  @override
  String get crashTitle => 'The QuakeNeko interface ran into an error';

  @override
  String desksFull({required Object n}) {
    return 'Up to $n review desks can be open at once. Choose one to close, then this goes on.';
  }

  @override
  String get desksFullTitle => 'No more review desks';

  @override
  String get desksNew => 'New review desk';

  @override
  String get desksSwitch => 'Switch review desk';

  @override
  String desksUnsavedClose({required Object desk}) {
    return 'Closing “$desk” loses these changes.';
  }

  @override
  String get discordAdd => 'Add webhook';

  @override
  String discordAddMax({required Object max}) {
    return 'At most $max webhooks';
  }

  @override
  String get discordDelete => 'Delete webhook';

  @override
  String get discordEmpty => 'No webhooks yet';

  @override
  String get discordEnabled => 'Enabled';

  @override
  String get discordErrorDuplicate => 'This webhook is already in the list';

  @override
  String discordErrorLabel({required Object max}) {
    return 'Names have at most $max characters';
  }

  @override
  String discordErrorMagnitude({required Object max, required Object min}) {
    return 'The threshold must be between $min and $max';
  }

  @override
  String get discordErrorUrl =>
      'Not a Discord webhook URL (https://discord.com/api/webhooks/…)';

  @override
  String get discordImageTheme => 'Report image theme';

  @override
  String get discordIntro =>
      'Each automatic report goes to every enabled webhook whose threshold its magnitude reaches.';

  @override
  String get discordLabel => 'Name';

  @override
  String get discordLabelPlaceholder => 'Name (optional)';

  @override
  String get discordMinMagnitude => 'Min. magnitude';

  @override
  String get discordMinMagnitudeTip =>
      'Posted here once the magnitude reaches this';

  @override
  String get discordModeEdit => 'Edit one message';

  @override
  String get discordModeEditHint =>
      'One message per earthquake, edited for each later report; at most every 10 s';

  @override
  String get discordModeNew => 'New message per report';

  @override
  String get discordModeNewHint =>
      'Each report is a new message; updates at most every 30 s';

  @override
  String get discordSecretHint =>
      'A webhook URL is a secret: it is stored only on this device and is not included in settings exports.';

  @override
  String get discordTest => 'Test';

  @override
  String get discordTestOk => 'Test message sent; check the Discord channel';

  @override
  String get discordTestTip => 'Post a test message to this webhook';

  @override
  String get discordTestingHint =>
      'Sending a test message; this can take up to 90 s';

  @override
  String get discordUpdateMode => 'Update mode';

  @override
  String get discordUrl => 'Webhook URL';

  @override
  String get discordUrlHide => 'Hide URL';

  @override
  String get discordUrlPlaceholder => 'https://discord.com/api/webhooks/…';

  @override
  String get discordUrlShow => 'Show URL';

  @override
  String get discordWebhooks => 'Webhooks';

  @override
  String engineVersion({required Object version}) {
    return 'Engine $version';
  }

  @override
  String get eventAddGlobalStations => 'Add global stations';

  @override
  String get eventAddGlobalStationsTip =>
      'Ask the FDSN station service for vertical channels of the global broadband networks (IU, II, IC, CU, GT) 2°–100° from the epicentre, add up to 30 spread by azimuth to the scope, then compute the magnitudes. Nothing is picked or relocated.';

  @override
  String eventAutoLocateIn({required Object seconds}) {
    return 'Locating in $seconds s';
  }

  @override
  String get eventAutoLocating => 'Locating…';

  @override
  String eventAutoRelocateIn({required Object seconds}) {
    return 'Relocating in $seconds s';
  }

  @override
  String eventAutoResult({
    required Object associated,
    required Object events,
    required Object unassociated,
  }) {
    return '$events events · $associated associated · $unassociated unassociated';
  }

  @override
  String eventAutoResultMissing({
    required Object associated,
    required Object channels,
    required Object events,
    required Object unassociated,
  }) {
    return '$events events · $associated associated · $unassociated unassociated. No data for: $channels';
  }

  @override
  String eventAutopickHint({required Object rows}) {
    return 'Auto-picks the $rows wave rows and the time window on screen';
  }

  @override
  String get eventAutopickNoClock => 'Waiting for the engine clock…';

  @override
  String get eventAutopickNoRows =>
      'No wave rows: add channels from Stations on the left first';

  @override
  String eventBuildingTables({required Object queued}) {
    return 'Building 3-D travel-time tables ($queued queued)';
  }

  @override
  String get eventBusy => 'Wait until the current step finishes';

  @override
  String get eventCancelled => 'Cancelled. Picks and the origin are unchanged.';

  @override
  String get eventCmtAxesTip =>
      'Trend / plunge of the P (pressure) and T (tension) axes';

  @override
  String get eventCmtComponents => 'comp';

  @override
  String get eventCmtQuality => 'Quality';

  @override
  String eventCmtReasonLowSnrDetail({
    required Object band,
    required Object min,
    required Object n,
  }) {
    return 'Low long-period SNR ($band, $n/$min stations)';
  }

  @override
  String get eventCmtReasonMagDisagreement =>
      'Mw* disagrees with reference magnitude';

  @override
  String eventCmtReasonMagDisagreementDetail({required Object detail}) {
    return 'Magnitude mismatch ($detail)';
  }

  @override
  String get eventCmtReasonNoOrigin =>
      'Locate the event first to invert focal mechanism and waveform fit.';

  @override
  String get eventCmtReasonNotRun =>
      'CMT inversion not yet run (relocate to compute).';

  @override
  String get eventCmtReasonOutOfRange =>
      'Broadband stations outside Green\'s-function distance range';

  @override
  String eventCmtReasonOutOfRangeDetail({required Object range}) {
    return 'No qualifying broadband stations in range ($range)';
  }

  @override
  String get eventColAzimuth => 'Az';

  @override
  String get eventColDistance => 'Dist';

  @override
  String get eventColPhase => 'Ph';

  @override
  String get eventColPolarity => 'Pol';

  @override
  String get eventColResidual => 'Res';

  @override
  String get eventColStation => 'Sta';

  @override
  String get eventColStations => 'Stations';

  @override
  String get eventColTime => 'Time';

  @override
  String get eventColType => 'Type';

  @override
  String get eventColValue => 'Value';

  @override
  String get eventColWeight => 'Wt';

  @override
  String get eventDepthPhasesAmbiguous =>
      'Depth phases: undetermined (several possible depths)';

  @override
  String get eventDepthPhasesNoPeak =>
      'Depth phases: undetermined (no clear peak)';

  @override
  String eventDepthPhasesResolved({
    required Object count,
    required Object depth,
  }) {
    return 'Depth phases: $depth km from $count stations';
  }

  @override
  String eventDepthPhasesTooFew({required Object count, required Object min}) {
    return 'Depth phases: undetermined (too few usable stations, $count/$min)';
  }

  @override
  String get eventDepthPhasesUnavailable =>
      'Depth phases: undetermined (no depth-phase table)';

  @override
  String get eventDepthPhasesUnpaired =>
      'Depth phases: undetermined (pP and sP do not pair)';

  @override
  String get eventDepthPhasesUnstable =>
      'Depth phases: undetermined (unstable result)';

  @override
  String get eventEmptyPicks =>
      'Tap P or S in the toolbar, then the arrival on a trace, or use Auto-pick.';

  @override
  String get eventEmptyPicksManual =>
      'Tap P or S in the toolbar, then the arrival on a trace to mark a pick.';

  @override
  String eventError({required Object text}) {
    return 'Error: $text';
  }

  @override
  String eventExportFailed({required Object format, required Object text}) {
    return 'Couldn\'t export $format: $text';
  }

  @override
  String eventExported({required Object format, required Object path}) {
    return 'Exported $format: $path';
  }

  @override
  String get eventFallback1d =>
      '3-D tables aren\'t ready; this location used the 1-D model';

  @override
  String eventFarPicksRelocated({
    required Object model,
    required Object picked,
  }) {
    return '$picked distant stations read a P; relocated in $model';
  }

  @override
  String eventFarPicksRelocatedAgain({
    required Object again,
    required Object model,
    required Object picked,
  }) {
    return '$picked distant stations read a P, $again of them on a second pass round the new location; relocated in $model';
  }

  @override
  String get eventFocalMechanismTitle => 'Focal Mechanism';

  @override
  String get eventFocalMechanismUnavailable => 'No focal mechanism solution';

  @override
  String eventGlobalModel({
    required Object misfit,
    required Object model,
    required Object regional,
    required Object regionalMisfit,
  }) {
    return 'Located in the global table $model, which fits the picks better: misfit $misfit s ($regional $regionalMisfit s)';
  }

  @override
  String eventGlobalModelOnly({required Object misfit, required Object model}) {
    return 'Located in the global table $model: misfit $misfit s (no regional model found a solution)';
  }

  @override
  String eventGlobalModelOutside({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return 'The stations lie outside the area of $chosenModel and of every other regional model; located in the global table $model (misfit $misfit s)';
  }

  @override
  String eventGlobalStationsAdded({
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object of_,
  }) {
    return 'Added $count global stations ($min°–$max°), azimuth coverage $bins/$of_';
  }

  @override
  String eventGlobalStationsAddedMissing({
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object missing,
    required Object of_,
  }) {
    return 'Added $count global stations ($min°–$max°), azimuth coverage $bins/$of_; $missing had no data';
  }

  @override
  String get eventGlobalStationsAllInScope =>
      'Every global station found is already in the scope';

  @override
  String eventGlobalStationsFailed({required Object text}) {
    return 'Couldn\'t reach any FDSN station service: $text';
  }

  @override
  String eventGlobalStationsFetchFailed({required Object text}) {
    return 'Couldn\'t download the global stations\' waveforms: $text';
  }

  @override
  String get eventGlobalStationsNoData =>
      'None of the chosen global stations has waveforms for this event';

  @override
  String get eventGlobalStationsNoFdsn =>
      'No FDSN station service: fetch history from an FDSN source or enable one in Settings';

  @override
  String eventGlobalStationsNone({required Object services}) {
    return 'No FDSN station service ($services) lists a global broadband station 2°–100° from the epicentre';
  }

  @override
  String eventGlobalStationsRelocated({
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object model,
    required Object of_,
    required Object picked,
  }) {
    return 'Added $count global stations ($min°–$max°), azimuth coverage $bins/$of_; $picked read a P, relocated in $model';
  }

  @override
  String eventGlobalStationsRelocatedAgain({
    required Object again,
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object model,
    required Object of_,
    required Object picked,
  }) {
    return 'Added $count global stations ($min°–$max°), azimuth coverage $bins/$of_; $picked read a P, $again of them on a second pass round the new location; relocated in $model';
  }

  @override
  String eventGlobalStationsRelocatedMissing({
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object missing,
    required Object model,
    required Object of_,
    required Object picked,
  }) {
    return 'Added $count global stations ($min°–$max°), azimuth coverage $bins/$of_; $missing had no data; $picked read a P, relocated in $model';
  }

  @override
  String eventGlobalStationsRelocatedMissingAgain({
    required Object again,
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object missing,
    required Object model,
    required Object of_,
    required Object picked,
  }) {
    return 'Added $count global stations ($min°–$max°), azimuth coverage $bins/$of_; $missing had no data; $picked read a P, $again of them on a second pass round the new location; relocated in $model';
  }

  @override
  String get eventGlobalStationsSuggest =>
      'Located in a global table: global stations give the teleseismic magnitudes azimuth coverage';

  @override
  String get eventLoading => 'Loading this window\'s data…';

  @override
  String get eventLocateFirst => 'Locate the event first';

  @override
  String eventLocatedFar({
    required Object far,
    required Object misfit,
    required Object model,
  }) {
    return 'Located in $model with $far arrivals beyond 1000 km, each weighted by its pick alone (misfit $misfit s)';
  }

  @override
  String get eventMagBoundCornerBelowBand =>
      'Lower bound: the fitted corner frequency is at the low edge of the usable band (at most twice the lowest usable frequency)';

  @override
  String get eventMagBoundMbBbSaturation =>
      'Lower bound: the broadband P-wave velocity saturates at mB_BB 8.0 and above';

  @override
  String get eventMagBoundMbSaturation =>
      'Lower bound: the short-period P-wave amplitude saturates at mb 6.0 and above';

  @override
  String get eventMagBoundMjSaturation =>
      'Lower bound: the 5 s displacement amplitude saturates at Mj 8.0 and above';

  @override
  String get eventMagBoundMlSaturation =>
      'Lower bound: the Wood-Anderson amplitude saturates at 6.5 and above';

  @override
  String get eventMagBoundMs20Saturation =>
      'Lower bound: the 20 s surface-wave amplitude saturates at Ms_20 8.0 and above';

  @override
  String get eventMagBoundMsBbSaturation =>
      'Lower bound: the broadband surface-wave velocity saturates at Ms_BB 8.0 and above';

  @override
  String get eventMagBoundMwpSaturation =>
      'Lower bound: the integrated P-wave displacement saturates at Mwp 7.5 and above';

  @override
  String get eventMagBoundPdSaturation =>
      'Lower bound: the 3 s P-wave peak displacement (Pd) saturates at Mpd 6.0 and above';

  @override
  String get eventMagBoundPlateauBelowBand =>
      'Lower bound: at most stations the lowest fitted frequency sits at the 0.2 Hz floor, and the Brune corner of an event this size lies below twice that floor, so the spectral plateau lies below the band';

  @override
  String get eventMagBoundSpectralSaturation =>
      'Lower bound: the Brune spectral Mw saturates at 6.0 and above';

  @override
  String get eventMagBoundStressDropImplausible =>
      'Lower bound: the stress drop implied by the fitted corner frequency exceeds 100 MPa, so the corner is not the source\'s and the spectral plateau lies below the band';

  @override
  String get eventMagDeepSource =>
      'The focus is deeper than 60 km: the Mj formula is for shallow events, so treat Mj as indicative only.';

  @override
  String get eventMagLowerBound =>
      'Lower bound: this magnitude saturates for large earthquakes, so the true magnitude may be larger';

  @override
  String get eventMagLowerBoundNote =>
      '≥ marks a lower bound: the method saturates, so the true magnitude may be larger.';

  @override
  String get eventMagMbBbNote =>
      'mB_BB is the IASPEI (2013) broadband body-wave magnitude: the peak P-wave ground velocity (0.2–30 s) on a vertical broadband record, for stations 20°–100° away.';

  @override
  String get eventMagMbNote =>
      'mb is the IASPEI (2013) short-period body-wave magnitude: the largest P-wave amplitude, period under 3 s, on a simulated WWSSN short-period vertical seismograph, for stations 20°–100° away; it saturates near 6.';

  @override
  String get eventMagMdNote =>
      'Md is measured from coda duration and does not require instrument response.';

  @override
  String get eventMagMjNote =>
      'Mj is the JMA displacement magnitude (Tsuboi 1954): the peak horizontal amplitude of a simulated 5 s displacement seismograph, calibrated on Japanese data for shallow events up to 2000 km.';

  @override
  String get eventMagMs20Note =>
      'Ms_20 is the IASPEI (2013) 20 s surface-wave magnitude: the Rayleigh-wave amplitude at 18–22 s on a simulated WWSSN long-period vertical seismograph, for stations 20°–160° away and foci down to 60 km.';

  @override
  String get eventMagMsBbNote =>
      'Ms_BB is the IASPEI (2013) broadband surface-wave magnitude: the peak Rayleigh-wave ground velocity (3–60 s) on a vertical broadband record, for stations 2°–160° away and foci down to 60 km.';

  @override
  String get eventMagMwpNote =>
      'Mwp is the P-wave moment magnitude (Tsuboi et al. 1995), measured as INGV\'s Early-est does: the peak of the integrated vertical P-wave displacement on broadband records within 120 s of P (before S), for stations 5°–105° away, with Bernardi et al. (2015)\'s distance correction; the median of at least 4 stations. It underestimates above about 7.5.';

  @override
  String get eventMagMwpdNote =>
      'Mwpd is the duration-amplitude moment magnitude (Lomax & Michelini 2009), measured as INGV\'s Early-est does: each station\'s source duration T0 comes from the 1–5 Hz envelope of its P waves, and the larger of the positive and negative areas of the vertical P-wave displacement up to T0 (before S) gives its moment, for stations 5°–90° away, with Bernardi et al. (2015)\'s distance correction, a depth correction, and a larger-event correction once the median T0 passes 90 s; the median of at least 4 stations. Early-est uses it only when both Mwp and Mwpd reach about 7.0, and prefers it from 7.2.';

  @override
  String get eventMagMwwNote =>
      'Mww is the W-phase moment magnitude (Kanamori & Rivera 2008), measured as the USGS and Duputel et al. (2012) do: the W phase, from P to P + 15 s/° × distance, on the vertical broadband records of stations 5°–90° away is inverted with IRIS Syngine (PREM) Green\'s functions for a deviatoric moment tensor, which gives the focal mechanism too; at least 5 stations. The long-period W phase hardly saturates, and the USGS reports Mww for most earthquakes from about 6.';

  @override
  String get eventMagOutOfRegion =>
      'The epicentre is outside Taiwan, where the ML formulas are calibrated: treat ML / ML* as indicative only.';

  @override
  String get eventMagOutOfRegionMj =>
      'The epicentre is outside Japan, where the Mj formula (Tsuboi) is calibrated: treat Mj as indicative only.';

  @override
  String get eventMagReasonClipped => 'Waveform clipped';

  @override
  String get eventMagReasonGreensFailed =>
      'Green\'s functions unavailable (IRIS Syngine)';

  @override
  String get eventMagReasonInsufficientWaveform => 'Insufficient waveform';

  @override
  String get eventMagReasonLowSnr => 'Low SNR';

  @override
  String get eventMagReasonMissingBroadband3c => 'No broadband 3C';

  @override
  String get eventMagReasonMissingHorizontal => 'Missing horizontals';

  @override
  String get eventMagReasonNoDataInWindow =>
      'Records end before the measurement window';

  @override
  String eventMagReasonNoDataInWindowDetail({required Object minutes}) {
    return 'Records end before the measurement window: they must reach $minutes min after the origin time';
  }

  @override
  String get eventMagReasonNoGf => 'No Green\'s functions';

  @override
  String get eventMagReasonNoPPicks => 'No P picks';

  @override
  String get eventMagReasonNoResponse => 'No response';

  @override
  String get eventMagReasonNoWaveforms => 'No waveforms';

  @override
  String get eventMagReasonOutOfRange =>
      'Stations beyond the formula\'s distance range';

  @override
  String eventMagReasonOutOfRangeDetail({required Object range}) {
    return 'Stations beyond the formula\'s distance range (needs $range)';
  }

  @override
  String get eventMagReasonPeriodOutOfRange =>
      'Period outside the scale\'s range';

  @override
  String eventMagReasonPeriodOutOfRangeDetail({required Object range}) {
    return 'Period outside the scale\'s range ($range)';
  }

  @override
  String eventMagReasonPoorFit({required Object misfit}) {
    return 'Poor W-phase fit (misfit $misfit)';
  }

  @override
  String get eventMagReasonQualityFailed => 'Fit below threshold';

  @override
  String get eventMagReasonRecordEndsEarly =>
      'Records end before the signal does';

  @override
  String get eventMagReasonRecordEndsEarlyCoda =>
      'Records end before the coda does';

  @override
  String get eventMagReasonRecordEndsEarlyPeak =>
      'Records end before the amplitude peaks';

  @override
  String get eventMagReasonRecordStartsLate =>
      'Records start too late (triggered records)';

  @override
  String eventMagReasonRecordStartsLateDetail({required Object need}) {
    return 'Records start too late (triggered records): need $need before P';
  }

  @override
  String eventMagReasonRecordTooShort({required Object time}) {
    return 'Enough data at $time';
  }

  @override
  String get eventMagReasonSaturated => 'Saturated or limited by record length';

  @override
  String get eventMagReasonSaturatedAboveLimit =>
      'Saturated (Md above 4.5, not used)';

  @override
  String get eventMagReasonSaturatedRecordLimited =>
      'Limited by record length (the coda outlasts the records, not used)';

  @override
  String get eventMagReasonTooDeep =>
      'Focus too deep for surface-wave magnitudes';

  @override
  String eventMagReasonTooDeepDetail({required Object limit}) {
    return 'Focus too deep for surface-wave magnitudes (needs $limit)';
  }

  @override
  String eventMagReasonTooFewStations({
    required Object min,
    required Object n,
  }) {
    return 'Too few stations ($n/$min)';
  }

  @override
  String get eventMagReasonUnavailable => 'Not computed';

  @override
  String eventMagReasonWithStations({
    required Object reason,
    required Object stations,
  }) {
    return '$reason: $stations';
  }

  @override
  String get eventMagReasonWrongBand =>
      'No usable vertical seismometer (wrong band or instrument)';

  @override
  String eventMagWarningBelowLowerBound({
    required Object bound,
    required Object diff,
    required Object scale,
  }) {
    return '$diff below the $scale lower bound of $bound';
  }

  @override
  String eventMagWarningFewStations({required Object n}) {
    return 'Few stations: $n';
  }

  @override
  String eventMagWarningMomentMismatch({
    required Object count,
    required Object diff,
    required Object median,
  }) {
    return 'Differs by $diff from the median $median of $count other moment magnitudes';
  }

  @override
  String eventMagWarningNearRupture({
    required Object length,
    required Object magnitude,
    required Object n,
    required Object near,
  }) {
    return '$near of $n stations lie within one rupture length of the epicentre ($length km for magnitude $magnitude)';
  }

  @override
  String eventMagWarningScatter({required Object n, required Object sigma}) {
    return 'Large station scatter: σ $sigma from $n stations';
  }

  @override
  String eventMagWarningShortWindow({
    required Object duration,
    required Object n,
    required Object short,
  }) {
    return 'Near-field Mw: the S window is shorter than the source duration ($duration s) at $short of $n stations';
  }

  @override
  String get eventMagWarningUnknown => 'This value may be inaccurate';

  @override
  String eventMagWarningLabel({required Object reasons}) {
    return 'May be inaccurate: $reasons';
  }

  @override
  String get eventMagWarningNote => 'May be inaccurate: tap for the reasons';

  @override
  String get eventMagWarningSep => '; ';

  @override
  String get eventMagWarningTitle => 'May be inaccurate';

  @override
  String get eventMagnitudesStale =>
      'The origin or picks changed; the magnitudes may be out of date';

  @override
  String get eventMethodAi => 'AI Picker';

  @override
  String get eventMethodManual => 'Manual';

  @override
  String eventModelInRegion({required Object model, required Object region}) {
    return '$model ($region)';
  }

  @override
  String eventModelWithFar({required Object farModel, required Object model}) {
    return '$model (beyond 1000 km: $farModel)';
  }

  @override
  String eventModelWithTerms({required Object model}) {
    return '$model + station terms';
  }

  @override
  String eventMwwSkipClipped({required Object n}) {
    return '$n stations clipped';
  }

  @override
  String eventMwwSkipGaps({required Object n}) {
    return '$n stations with gaps';
  }

  @override
  String eventMwwSkipGreensFailed({required Object n}) {
    return '$n stations without Green\'s functions';
  }

  @override
  String eventMwwSkipMedianScreen({required Object n}) {
    return '$n stations with amplitudes far from the median';
  }

  @override
  String eventMwwSkipMisfitScreen({required Object n}) {
    return '$n stations fitting poorly';
  }

  @override
  String eventMwwSkipNoPTime({required Object n}) {
    return '$n stations without a P time';
  }

  @override
  String eventMwwSkipNoPolesZeros({required Object n}) {
    return '$n stations with no poles and zeros (sensitivity only)';
  }

  @override
  String eventMwwSkipNoResponse({required Object n}) {
    return '$n stations without a response';
  }

  @override
  String eventMwwSkipOutOfRange({required Object n}) {
    return '$n stations beyond 5°–90°';
  }

  @override
  String eventMwwSkipRecordStartsLate({required Object n}) {
    return '$n stations with records starting too late';
  }

  @override
  String eventMwwSkipRecordTooShort({required Object n}) {
    return '$n stations with records too short';
  }

  @override
  String get eventMwwSkipSeparator => '; ';

  @override
  String eventMwwSkipWrongBand({required Object n}) {
    return '$n stations not broadband seismometers';
  }

  @override
  String eventNeedPicks({required Object picks, required Object stations}) {
    return 'Locating needs at least 4 picks on 3 stations (now $picks picks on $stations)';
  }

  @override
  String get eventNoChannels => 'This event has no channels';

  @override
  String eventNoData({required Object channels}) {
    return 'No data for: $channels';
  }

  @override
  String eventNoEarthquake({required Object rejected}) {
    return 'No earthquake detected in this window ($rejected picks left unassociated)';
  }

  @override
  String eventNoEarthquakeMissing({
    required Object channels,
    required Object rejected,
  }) {
    return 'No earthquake detected in this window ($rejected picks left unassociated). No data for: $channels';
  }

  @override
  String get eventNoEventsDir =>
      'No event folder is set, so events can\'t be saved or opened';

  @override
  String get eventNoMagnitude =>
      'No magnitude: station responses or amplitudes are missing';

  @override
  String get eventNoStationCoordinates =>
      'Station coordinates are missing, so the event can\'t be located';

  @override
  String get eventNoStationsForTables =>
      'No stations to build travel-time tables for';

  @override
  String eventNoSuchEvent({required Object id}) {
    return 'No such event: $id';
  }

  @override
  String get eventNoSuchPick => 'That pick no longer exists';

  @override
  String get eventNothingToRedo => 'Nothing to redo';

  @override
  String get eventNothingToUndo => 'Nothing to undo';

  @override
  String get eventOpenAnalyzeWindow => 'Open an analysis window first';

  @override
  String eventOpenFailed({required Object name, required Object text}) {
    return 'Couldn\'t open $name: $text';
  }

  @override
  String eventOpened({required Object name}) {
    return 'Opened $name';
  }

  @override
  String get eventOriginStale => 'Picks changed; the result may be out of date';

  @override
  String eventOtherModel({
    required Object chosenMisfit,
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return 'Located in $model, another region\'s model, which fits the picks better: misfit $misfit s ($chosenModel $chosenMisfit s)';
  }

  @override
  String eventOtherModelOnly({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return 'Located in $model, another region\'s model: misfit $misfit s ($chosenModel found no solution)';
  }

  @override
  String eventOtherModelOutside({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return 'The stations lie outside the area of $chosenModel; located in $model, the model of their region (misfit $misfit s)';
  }

  @override
  String eventPickerModel({required Object path, required Object text}) {
    return 'Couldn\'t load the picker model ($path): $text';
  }

  @override
  String get eventPickerNotBuilt => 'The picker isn\'t ready yet';

  @override
  String eventPolarityCycle({required Object value}) {
    return 'Polarity $value; tap to cycle ▲ ▼ ?';
  }

  @override
  String get eventRegionGeneric => 'Generic';

  @override
  String get eventRegionGlobal => 'Global';

  @override
  String get eventRegionIndia => 'India';

  @override
  String get eventRegionItaly => 'Italy';

  @override
  String get eventRegionJapan => 'Japan';

  @override
  String get eventRegionTaiwan => 'Taiwan';

  @override
  String get eventRegionUsa => 'USA';

  @override
  String get eventRelocate => 'Relocate';

  @override
  String eventSaveFailed({required Object text}) {
    return 'Couldn\'t save: $text';
  }

  @override
  String eventSaved({required Object path}) {
    return 'Saved: $path';
  }

  @override
  String get eventTablesBuild => 'Build';

  @override
  String eventUnknownCatalogId({required Object id}) {
    return 'This event is not in the catalogue ($id)';
  }

  @override
  String eventUnknownModel({required Object name}) {
    return 'Unknown velocity model: $name';
  }

  @override
  String get eventWaveformFitCcTip =>
      'Correlation of observed and synthetic (CC): ✓ from 0.6, ⚠ from 0.3, ✕ below 0.3';

  @override
  String eventWaveformFitMeta({required Object hi, required Object lo}) {
    return 'Displacement, amplitude normalised per station · $lo–$hi Hz';
  }

  @override
  String get eventWaveformFitNotSaved =>
      'Waveform fits were not saved with this event; relocate to generate.';

  @override
  String get eventWaveformFitObs => 'Observed';

  @override
  String eventWaveformFitRowTip({
    required Object az,
    required Object dist,
    required Object shift,
    required Object station,
  }) {
    return '$station: distance $dist km, azimuth $az°, time shift $shift s';
  }

  @override
  String get eventWaveformFitSyn => 'Synthetic';

  @override
  String get eventWaveformFitTitle => 'Waveform Fitting';

  @override
  String get eventWaveformFitUnavailable => 'No waveform fits';

  @override
  String eventWeightCycle({required Object value}) {
    return 'Weight $value; tap to cycle 0–4';
  }

  @override
  String eventWphaseCentroidDepth({required Object depth}) {
    return 'centroid depth $depth km';
  }

  @override
  String get eventWphaseLabel => 'W phase';

  @override
  String get eventWphaseMisfit => 'misfit';

  @override
  String eventpanelBeachballLabel({
    required Object dip,
    required Object rake,
    required Object strike,
  }) {
    return 'Focal mechanism NP1 $strike/$dip/$rake';
  }

  @override
  String get eventpanelCollapse => 'Collapse the event panel';

  @override
  String eventpanelCopyPhases({
    required Object n,
    required Object p,
    required Object s,
  }) {
    return '${p}P/${s}S ($n sta)';
  }

  @override
  String eventpanelDepth({required Object depth}) {
    return 'depth $depth';
  }

  @override
  String eventpanelDepthFixed({required Object depth}) {
    return '$depth (fixed)';
  }

  @override
  String get eventpanelDepthFixedHint =>
      'The stations are too far from the epicentre to resolve the depth, so it was held fixed';

  @override
  String get eventpanelDepthFixedShort => 'fixed';

  @override
  String eventpanelDepthPhases({required Object depth}) {
    return '$depth (depth phases)';
  }

  @override
  String get eventpanelDepthPhasesHint =>
      'The depth was measured from the pP and sP depth phases at distant stations';

  @override
  String eventpanelDepthPhasesMeasuredHint({
    required Object count,
    required Object error,
  }) {
    return 'Measured from the pP and sP depth phases at $count distant stations, ±$error km';
  }

  @override
  String get eventpanelDepthPhasesShort => 'depth phases';

  @override
  String eventpanelDepthPrior({required Object depth}) {
    return '$depth (regional seismicity)';
  }

  @override
  String get eventpanelDepthPriorHint =>
      'The stations are too far from the epicentre for the arrival times to resolve the depth; it is held at the median depth of past earthquakes here (ISC default-depth method)';

  @override
  String get eventpanelDepthPriorShort => 'regional seismicity';

  @override
  String eventpanelDepthUser({required Object depth}) {
    return '$depth (fixed manually)';
  }

  @override
  String get eventpanelDepthUserHint => 'The depth was fixed manually';

  @override
  String get eventpanelDepthUserShort => 'fixed manually';

  @override
  String get eventpanelDetails => 'Parameters';

  @override
  String get eventpanelEmpty => 'Empty';

  @override
  String get eventpanelExit => 'Exit event';

  @override
  String get eventpanelExitTip =>
      'Exit the current event and restore your previous channels';

  @override
  String get eventpanelExpand => 'Expand the event panel';

  @override
  String get eventpanelExport => 'Export';

  @override
  String get eventpanelMenu => 'Event menu';

  @override
  String get eventpanelNew => 'New event';

  @override
  String get eventpanelNoMagnitudeYet => 'No magnitude';

  @override
  String get eventpanelOpenSaved => 'Open saved…';

  @override
  String get eventpanelReference => 'Catalogue reference';

  @override
  String get eventpanelSave => 'Save';

  @override
  String get eventpanelSaved => 'Saved';

  @override
  String get eventpanelSettings => 'Solver';

  @override
  String get eventpanelTabArrivals => 'Arrivals';

  @override
  String get eventpanelTabOverview => 'Overview';

  @override
  String get eventpanelTabPicks => 'Picks';

  @override
  String get eventpanelTitle => 'Event';

  @override
  String get eventpanelUnsaved => 'Unsaved';

  @override
  String get eventsAssociateAll => 'Associate all';

  @override
  String get eventsAuto => 'Automatic';

  @override
  String get eventsBusy => 'A job is running';

  @override
  String get eventsCatalog => 'Catalogue';

  @override
  String get eventsChipStale => 'Stale';

  @override
  String get eventsChipUnlocated => 'Not located';

  @override
  String get eventsClear => 'Clear workspace';

  @override
  String get eventsColMethod => 'Method';

  @override
  String get eventsColProbability => 'Prob.';

  @override
  String get eventsDeleteUnassociated => 'Delete all unassociated picks';

  @override
  String get eventsDetected => 'Detected';

  @override
  String get eventsDetectedNone =>
      'No earthquakes detected yet — fetch or import waveforms and tap Auto-pick.';

  @override
  String get eventsFitAll => 'Full span';

  @override
  String get eventsFocusWave => 'Zoom waveform to this event';

  @override
  String get eventsList => 'Events';

  @override
  String eventsListSummary({required Object events}) {
    return '$events events';
  }

  @override
  String get eventsMenu => 'Event list menu';

  @override
  String eventsMultiCount({required Object n}) {
    return '$n events';
  }

  @override
  String get eventsNextEvent => 'Next event';

  @override
  String eventsPicksTip({required Object picks, required Object stations}) {
    return '$picks picks · $stations stations';
  }

  @override
  String get eventsPrevEvent => 'Previous event';

  @override
  String get eventsRemoveAll => 'Remove event and its picks';

  @override
  String get eventsRemoveKeep => 'Remove event (its picks become unassociated)';

  @override
  String get eventsRowMenu => 'Event menu';

  @override
  String get eventsSaved => 'Saved';

  @override
  String get eventsSavedLoading => 'Reading the event folder…';

  @override
  String get eventsSavedNone => 'No saved events yet.';

  @override
  String eventsSavedPicks({required Object n}) {
    return '$n picks';
  }

  @override
  String get eventsSavedRefresh => 'Reload the event folder';

  @override
  String eventsUnassociated({required Object count}) {
    return '$count unassociated picks';
  }

  @override
  String get eventsUnassociatedNone => 'No unassociated picks';

  @override
  String get fileAppend => 'Add files';

  @override
  String get fileAppendTip =>
      'Import additional waveform files (MiniSEED, SAC, SEG-Y, SU, JMA CSV, NIED CSV, TXT, CSV) and merge them into the loaded data';

  @override
  String get fileEmptyHint =>
      'Supports MiniSEED (.mseed/.seed), SAC (binary & alpha), SEG-Y / SU, JMA strong-motion CSV (UTF-8 / Shift-JIS), NIED K-NET/KiK-net CSV, ObsPy ASCII, CWA / GDMS TXT, and CSV. You can choose several files at once, or drag them in from another app.';

  @override
  String get fileFitRange => 'Full span';

  @override
  String get fileFitRangeTip =>
      'Zoom back to the full imported waveform time span';

  @override
  String get fileImport => 'Import waveforms';

  @override
  String get fileImportTip =>
      'Open local seismic files (MiniSEED, SAC, SEG-Y, SU, JMA CSV, NIED CSV, TXT, CSV) to inspect, pick, locate, and analyze';

  @override
  String fileLoadedSummary({required Object channels, required Object files}) {
    return '$files files · $channels channels';
  }

  @override
  String get fileReplace => 'Replace';

  @override
  String get fileReplaceTip =>
      'Clear current waveforms and open new local seismic files';

  @override
  String get filesChoose => 'Choose files…';

  @override
  String filesPickerFailed({required Object error}) {
    return 'Could not open the file picker: $error';
  }

  @override
  String filesReadFailed({required Object error, required Object name}) {
    return 'Could not read $name: $error';
  }

  @override
  String get filesReading => 'Reading files…';

  @override
  String get filesSaveToDevice => 'Save to device…';

  @override
  String filesSaved({required Object name}) {
    return 'Saved $name';
  }

  @override
  String get filesShare => 'Share file…';

  @override
  String filesShareFailed({required Object error}) {
    return 'Could not share: $error';
  }

  @override
  String get filesShareImage => 'Share image…';

  @override
  String get filesShareLog => 'Share log file…';

  @override
  String filterBandpassHz({required Object high, required Object low}) {
    return 'Band-pass $low–$high Hz';
  }

  @override
  String get filterCausalShort => '1-way';

  @override
  String filterHighpassHz({required Object low}) {
    return 'High-pass $low Hz';
  }

  @override
  String filterLowpassHz({required Object high}) {
    return 'Low-pass $high Hz';
  }

  @override
  String get filterNone => 'No filter';

  @override
  String filterOrderShort({required Object n}) {
    return 'O$n';
  }

  @override
  String get filterZeroPhaseShort => '2-way';

  @override
  String get gestureArm => 'Tap P or S, then a trace';

  @override
  String get gestureArmDoes => 'Place a pick';

  @override
  String get gestureBox => 'Long-press, then drag';

  @override
  String get gestureBoxDoes => 'Zoom into the time you drag over';

  @override
  String get gestureDoubleTapLabel => 'Double-tap a row label';

  @override
  String get gestureDoubleTapLabelDoes => 'Show it in the helicorder';

  @override
  String get gestureDragPick => 'Drag the selected pick marker';

  @override
  String get gestureDragPickDoes => 'Move the arrival';

  @override
  String get gestureHold => 'Hold with one finger';

  @override
  String get gestureHoldDoes => 'Crosshair and readout follow your finger';

  @override
  String get gestureLongPress => 'Long-press without moving';

  @override
  String get gestureLongPressDoes => 'Open the menu of a row, pick or station';

  @override
  String get gesturePan => 'Drag sideways with one finger';

  @override
  String get gesturePanDoes => 'Move through time';

  @override
  String get gesturePinch => 'Pinch with two fingers';

  @override
  String get gesturePinchDoes => 'Zoom the time around your fingers';

  @override
  String get gestureScroll => 'Drag up or down with one finger';

  @override
  String get gestureScrollDoes => 'Scroll the rows';

  @override
  String get gestureTapLabel => 'Tap a row label';

  @override
  String get gestureTapLabelDoes => 'Select or deselect the row';

  @override
  String get gestureTapPick => 'Tap a pick marker';

  @override
  String get gestureTapPickDoes => 'Select the pick and show its actions';

  @override
  String get gestureTapPlot => 'Tap a trace';

  @override
  String get gestureTapPlotDoes =>
      'Select only that row and leave the crosshair there';

  @override
  String get gestureTitle => 'Gestures';

  @override
  String heliAnalyzeSelection({required Object time}) {
    return 'Analyze $time in Manual';
  }

  @override
  String get heliAtNow => 'Already at the latest time';

  @override
  String get heliAxisMinutes => 'min';

  @override
  String get heliBack => 'Earlier by a quarter of the span';

  @override
  String get heliChannel => 'Channel';

  @override
  String get heliChannelNone => 'Choose channel';

  @override
  String get heliClickHint =>
      'Tap to mark time · Double-tap to analyze in Manual mode';

  @override
  String get heliFilter => 'Helicorder filter (separate from the wave pane)';

  @override
  String get heliFollow => 'Follow selected row';

  @override
  String get heliFollowTip =>
      'When on, the channel follows the first selected wave row';

  @override
  String get heliForward => 'Later by a quarter of the span';

  @override
  String heliHeaderAmplitude({
    required Object clip,
    required Object half,
    required Object unit,
  }) {
    return 'Amplitude ±$half $unit per line, clipped at ±$clip';
  }

  @override
  String heliHeaderLine({required Object n}) {
    return '$n min per line';
  }

  @override
  String heliHours({required Object n}) {
    return '$n h';
  }

  @override
  String get heliLineLength => 'Line length';

  @override
  String heliMinutes({required Object n}) {
    return '$n min';
  }

  @override
  String heliNoData({required Object channel}) {
    return 'No data for $channel in this span';
  }

  @override
  String get heliNow => 'Now';

  @override
  String get heliNowTip => 'Back to now';

  @override
  String get heliSpan => 'Total span';

  @override
  String get heliWaiting => 'Choose a channel.';

  @override
  String get historyAgo12h => '12h ago';

  @override
  String get historyAgo15m => '15m ago';

  @override
  String get historyAgo1h => '1h ago';

  @override
  String get historyAgo24h => '24h ago';

  @override
  String get historyAgo30m => '30m ago';

  @override
  String get historyAgo3h => '3h ago';

  @override
  String get historyDuration => 'Duration';

  @override
  String get historyEtaEstimating => 'Estimating remaining time…';

  @override
  String historyEtaMinutes({required Object m, required Object s}) {
    return '~${m}m ${s}s remaining';
  }

  @override
  String historyEtaSeconds({required Object s}) {
    return '~${s}s remaining';
  }

  @override
  String get historyEtaSoon => 'Almost done';

  @override
  String get historyFetch => 'Fetch';

  @override
  String get historyFitRangeTip =>
      'Zoom back to the full fetched historical time span';

  @override
  String historyLoadedSummary({required Object channels}) {
    return 'History · $channels channels';
  }

  @override
  String get historyLoading => 'Fetching historical waveforms from FDSN…';

  @override
  String get historyLoadingShort => 'Fetching…';

  @override
  String get historyMapBoxSelect => 'Box';

  @override
  String get historyMapBoxTip =>
      'Drag a rectangle on the map to select multiple stations';

  @override
  String get historyMapHintBox =>
      'Drag a box to select stations inside; tap Box again to pan';

  @override
  String get historyMapHintClick =>
      'Tap stations to toggle selection, or tap Box and drag';

  @override
  String get historyMapLegendSelected => 'Selected';

  @override
  String historyMapLegendVerified({required Object n}) {
    return 'Available ($n)';
  }

  @override
  String get historyMapResetView => 'Taiwan';

  @override
  String get historyMapScanNone =>
      'No waveforms available in this area & window';

  @override
  String get historyMapScanning => 'Scanning…';

  @override
  String historyMapSelectAvailable({required Object n}) {
    return 'Select available ($n)';
  }

  @override
  String get historyMapViewJapan => 'Japan';

  @override
  String get historyMapZoomInHint =>
      'Zoom in to a region (e.g. Taiwan, Japan) to show stations with waveforms';

  @override
  String get historyNoneLoaded => 'No historical data fetched';

  @override
  String get historyPickerList => 'List';

  @override
  String get historyPickerMap => 'Map';

  @override
  String get historyPickerMode => 'Selection mode';

  @override
  String get historyReasonEmpty => 'No samples in the window';

  @override
  String get historyReasonError => 'Error';

  @override
  String historyReasonHttp({required Object status}) {
    return 'HTTP $status';
  }

  @override
  String get historyReasonNoChannels =>
      'No usable channels in the station service';

  @override
  String get historyReasonNoData => 'No data';

  @override
  String historyReasonNoDataStatus({required Object status}) {
    return 'No data (HTTP $status)';
  }

  @override
  String get historyReasonOk => 'Data';

  @override
  String get historyReasonTimeout => 'Timed out';

  @override
  String get historyReasonTransport => 'Connection failed';

  @override
  String historyReportFallback({required Object n}) {
    return '$n stations from another source';
  }

  @override
  String historyReportMissing({required Object n}) {
    return '$n stations without data';
  }

  @override
  String get historyReportNone => 'No data';

  @override
  String get historyReportTip =>
      'Sources tried per station, and why they gave nothing';

  @override
  String historyReportTitle({
    required Object loaded,
    required Object requested,
  }) {
    return 'Fetch result · $loaded/$requested stations with data';
  }

  @override
  String historyReportVia({required Object source}) {
    return 'Loaded from $source instead';
  }

  @override
  String get historySpan10m => '10 min';

  @override
  String get historySpan1h => '1 hour';

  @override
  String get historySpan2h => '2 hours';

  @override
  String get historySpan30m => '30 min';

  @override
  String get historySpan5m => '5 min';

  @override
  String get historySpan6h => '6 hr';

  @override
  String get historyStageDiscovering => 'Querying station & channel list…';

  @override
  String get historyStageFallback =>
      'Trying other sources for stations without data…';

  @override
  String get historyStageResponses => 'Fetching instrument responses…';

  @override
  String get historyStartTime => 'History start time';

  @override
  String historyStationsBtn({required Object n}) {
    return 'Stations · $n';
  }

  @override
  String get historyStationsClear => 'Clear';

  @override
  String get historyStationsEmpty => 'No matching stations';

  @override
  String get historyStationsNone => 'Select stations';

  @override
  String get historyStationsRefresh => 'Reload station list';

  @override
  String get historyStationsSearch => 'Search source, station, name…';

  @override
  String get historyStationsSelectAll => 'Select all';

  @override
  String historyStationsSelectedSummary({
    required Object sources,
    required Object stations,
  }) {
    return '$stations stations selected from $sources sources';
  }

  @override
  String get historyTimeQuick => 'Quick jump';

  @override
  String get historyTimeStepNext => 'Shift window forward';

  @override
  String get historyTimeStepPrev => 'Shift window back';

  @override
  String get inputKeyboardOnly =>
      'Shortcuts are for a hardware keyboard connected to this device.';

  @override
  String get inspectorBuildTables => 'Build 3-D travel-time tables';

  @override
  String get inspectorCopied => 'Copied';

  @override
  String get inspectorCopySummary => 'Copy summary';

  @override
  String get inspectorDepth => 'Depth';

  @override
  String get inspectorDmin => 'DMIN (nearest station)';

  @override
  String get inspectorErh => 'ERH (horizontal error)';

  @override
  String get inspectorErz => 'ERZ (depth error)';

  @override
  String get inspectorGap => 'GAP (azimuthal gap)';

  @override
  String get inspectorModel => 'Velocity model';

  @override
  String get inspectorPhases => 'Phases';

  @override
  String get inspectorPickAuto => 'Auto';

  @override
  String get inspectorPickDelete => 'Delete pick';

  @override
  String get inspectorQuality => 'Quality';

  @override
  String inspectorResultOrigin({
    required Object depth,
    required Object lat,
    required Object lon,
  }) {
    return '$lat N $lon E · depth $depth';
  }

  @override
  String inspectorResultPicks({
    required Object picks,
    required Object stations,
  }) {
    return '$picks picks · $stations stations';
  }

  @override
  String get inspectorRms => 'RMS residual';

  @override
  String get inspectorRunAuto => 'Auto-pick';

  @override
  String get inspectorShowOnMap => 'Show on map';

  @override
  String get inspectorStationTerms => 'Station terms';

  @override
  String get inspectorStations => 'Stations';

  @override
  String get inspectorStepLocate => 'Locate';

  @override
  String get inspectorStepMagnitude => 'Magnitude';

  @override
  String get inspectorStepPick => 'Pick';

  @override
  String inspectorTablesFailed({required Object failed}) {
    return '$failed failed';
  }

  @override
  String get inspectorTablesNeeded =>
      'No tables yet, so Locate will use the 1-D model';

  @override
  String inspectorTablesProgress({
    required Object ready,
    required Object requested,
  }) {
    return 'Travel-time tables: $ready of $requested stations ready';
  }

  @override
  String get inspectorUnreliableErrors =>
      'Unreliable location: errors undetermined';

  @override
  String get inspectorUnreliableRms => 'Unreliable location: RMS too large';

  @override
  String get inspectorVelocityModel => 'Velocity model';

  @override
  String get intakeDeskRelease =>
      'Release to load the waveform files; for response files, then choose to use them for now or save them';

  @override
  String intakeFailed({required Object error}) {
    return 'Could not receive the files: $error';
  }

  @override
  String intakeFolderUnreadable({required Object name}) {
    return 'Could not read the dropped folder $name; drag the files in it instead';
  }

  @override
  String intakeTooMuch({required Object files, required Object megabytes}) {
    return 'Too many or too large files, so none was imported. At most $files files and $megabytes MB at a time.';
  }

  @override
  String get jobAssociating => 'Associating picks';

  @override
  String get jobCancel => 'Cancel';

  @override
  String get jobCentroid => 'Centroid depth search';

  @override
  String jobChannels({required Object done, required Object total}) {
    return '$done / $total channels';
  }

  @override
  String get jobDepthPhases => 'Stacking depth phases';

  @override
  String get jobFarPicking => 'Picking distant stations';

  @override
  String get jobFarRepicking => 'Picking distant stations again';

  @override
  String get jobGlobalAdding => 'Adding global stations';

  @override
  String get jobGlobalQuery => 'Querying global stations';

  @override
  String get jobGreens => 'Green\'s functions';

  @override
  String get jobLoading => 'Loading waveforms';

  @override
  String get jobLocating => 'Locating';

  @override
  String get jobMagnitudes => 'Computing magnitudes';

  @override
  String get jobModel => 'Loading picker model';

  @override
  String get jobPicking => 'Auto-picking';

  @override
  String jobStations({required Object done, required Object total}) {
    return '$done / $total stations';
  }

  @override
  String get keysAssociate => 'Add the highlighted pick to the current event';

  @override
  String get keysBack => 'Back in history';

  @override
  String get keysClickToRecord => 'Click to record a new shortcut';

  @override
  String keysConflict({required Object action, required Object key}) {
    return '\"$key\" is already assigned to \"$action\". Choose another key.';
  }

  @override
  String get keysCustomised => 'Customised';

  @override
  String get keysDelete => 'Delete the highlighted pick';

  @override
  String get keysEscape =>
      'Close menu or dialog → cancel drag → disarm P/S → clear selection';

  @override
  String get keysFilter => 'Filter on / off';

  @override
  String get keysGoto => 'Go to time';

  @override
  String get keysGroupGlobal => 'Global';

  @override
  String get keysGroupHelicorder => 'Helicorder';

  @override
  String get keysGroupWave => 'Wave pane';

  @override
  String get keysHeliNow => 'Back to now';

  @override
  String get keysHeliScrollLeft => 'Scroll back a quarter span';

  @override
  String get keysHeliScrollRight => 'Scroll forward a quarter span';

  @override
  String get keysKindParticle => 'Selected rows: particle motion';

  @override
  String get keysKindSpectra => 'Selected rows: spectra';

  @override
  String get keysKindSpectrogram => 'Selected rows: spectrogram';

  @override
  String get keysKindWave => 'Selected rows: wave';

  @override
  String get keysLive => 'Back to live';

  @override
  String get keysNew => 'New empty event, made current';

  @override
  String get keysPanLeft => 'Pan back 20%';

  @override
  String get keysPanRight => 'Pan forward 20%';

  @override
  String get keysPickP => 'Place P pick at the crosshair';

  @override
  String get keysPickS => 'Place S pick at the crosshair';

  @override
  String get keysPolarityDown => 'Highlighted pick polarity: down ▼';

  @override
  String get keysPolarityUnknown => 'Highlighted pick polarity: unknown ?';

  @override
  String get keysPolarityUp => 'Highlighted pick polarity: up ▲';

  @override
  String get keysRecordHint =>
      'Click a shortcut box to record a new key; press Esc to cancel.';

  @override
  String get keysRecording => 'Press keys…';

  @override
  String get keysRecordingTip =>
      'Press a new key combination, or Esc to cancel';

  @override
  String get keysRedo => 'Redo';

  @override
  String get keysResetAll => 'Reset all defaults';

  @override
  String get keysResetOne => 'Reset to default';

  @override
  String get keysSave => 'Save the event';

  @override
  String get keysSelectAll => 'Select all rows';

  @override
  String get keysSelectDown => 'Select next row';

  @override
  String get keysSelectUp => 'Select previous row';

  @override
  String get keysSettings => 'Settings';

  @override
  String get keysShortcuts => 'Keyboard shortcuts';

  @override
  String get keysUnassociate => 'Take the highlighted pick out of its event';

  @override
  String get keysUndo => 'Undo (picks, origin and magnitudes)';

  @override
  String get keysWeight => 'Weight 0–4 of the highlighted pick';

  @override
  String get keysZoomIn => 'Zoom in ×2 around centre';

  @override
  String get keysZoomOut => 'Zoom out ×2 around centre';

  @override
  String get langEn => 'English';

  @override
  String get langJa => '日本語';

  @override
  String get langKo => '한국어';

  @override
  String get langZhCN => '简体中文';

  @override
  String get langZhTW => '繁體中文';

  @override
  String get liveAlertLabel => 'Earthquake alert';

  @override
  String liveAlertMoreTip({required Object n}) {
    return '$n more alerts; dismiss this one to see the next';
  }

  @override
  String get liveAlertReview => 'Review';

  @override
  String get liveAlertReviewTip => 'Open this event on the review desk';

  @override
  String get liveEventsDetails => 'Details';

  @override
  String get liveEventsFilter => 'Event source';

  @override
  String liveEventsGroupError({required Object group, required Object text}) {
    return '$group: $text';
  }

  @override
  String get liveEventsGroupSaved => 'Saved';

  @override
  String get liveEventsNoneSelected =>
      'Tap an event in the list to see its summary';

  @override
  String get liveEventsReview => 'Review';

  @override
  String get liveEventsReviewTip => 'Open this event on the review desk';

  @override
  String get liveEventsReviewed => 'Reviewed';

  @override
  String get liveEventsReviewedTip =>
      'Reviewed: this automatic event was reviewed and saved';

  @override
  String get liveHealthClearTip => 'Tap again to show every station';

  @override
  String get liveHealthDanger => 'Failing';

  @override
  String liveHealthFilterTip({required Object state}) {
    return 'Show only stations: $state';
  }

  @override
  String get liveHealthLabel => 'Station health';

  @override
  String liveHealthLag({required Object s}) {
    return 'Delayed $s s';
  }

  @override
  String get liveHealthNone => 'No data';

  @override
  String get liveHealthOk => 'OK';

  @override
  String get liveHealthWarn => 'Degraded';

  @override
  String get liveShellOpenReview => 'Open review desk';

  @override
  String get liveShellOpenReviewTip =>
      'Open the review desk to fetch historical waveforms or import files, then pick, locate and compute magnitudes (live monitoring keeps running)';

  @override
  String get liveShellRoleTip =>
      'Live monitoring: streams, the auto monitor and alerts; edit on a review desk';

  @override
  String get logAll => 'All';

  @override
  String get logAutoscroll => 'Auto-scroll';

  @override
  String get logClear => 'Clear';

  @override
  String get logCopied => 'Copied';

  @override
  String get logCopy => 'Copy';

  @override
  String get logEmpty => 'No messages.';

  @override
  String logFailed({required Object error}) {
    return 'The log is not available: $error';
  }

  @override
  String get logHeader => 'Runtime log';

  @override
  String get logHint =>
      'Press and hold a line to copy it. Passwords and tokens are masked.';

  @override
  String get logOpenFolder => 'Open log folder';

  @override
  String get logSearch => 'Filter target or message…';

  @override
  String get logShareNone => 'There is no log file yet';

  @override
  String get mapAutoHint => 'Tap to open this automatic event';

  @override
  String get mapBase => 'Base map';

  @override
  String get mapBaseStandard => 'Standard';

  @override
  String get mapBaseStreets => 'Streets';

  @override
  String get mapBaseTerrain => 'Terrain';

  @override
  String get mapCatalogHint => 'Tap to load this earthquake';

  @override
  String get mapFitEvent => 'Event';

  @override
  String get mapFitEventTip =>
      'Go to the origin, or to the catalogue reference when there is no origin';

  @override
  String get mapFitStations => 'All stations';

  @override
  String get mapFitStationsTip => 'Zoom to every station';

  @override
  String mapIntensityCaption({
    required Object end,
    required Object measured,
    required Object start,
    required Object total,
  }) {
    return '$start–$end · $measured/$total stations measured';
  }

  @override
  String mapIntensityError({required Object error}) {
    return 'Could not read intensities: $error';
  }

  @override
  String mapIntensityProgress({required Object done, required Object total}) {
    return 'Reading stations $done/$total';
  }

  @override
  String get mapIntensityReading => 'Reading intensities…';

  @override
  String get mapIntensityWindowTooLong =>
      'The window is longer than 30 min; zoom in to read intensities';

  @override
  String get mapLegend => 'Legend';

  @override
  String get mapLegendAuto => 'Auto event: final, open';

  @override
  String get mapLegendAutoNewest => 'Newest auto event';

  @override
  String mapLegendBelowScale({required Object step}) {
    return 'Below $step';
  }

  @override
  String get mapLegendCatalog => 'Catalogue';

  @override
  String get mapLegendCircleP => 'P arrival circle';

  @override
  String get mapLegendCircleS => 'S arrival circle';

  @override
  String get mapLegendErh => 'Horizontal error (ERH)';

  @override
  String get mapLegendEvent => 'Current event';

  @override
  String get mapLegendEvents => 'Events';

  @override
  String get mapLegendReference => 'Catalogue location';

  @override
  String get mapLegendSize => 'Magnitude (circle size)';

  @override
  String get mapLegendSource => 'Source of the current event';

  @override
  String get mapLegendStationHidden => 'No wave row';

  @override
  String get mapLegendStationMag => 'Used in magnitude';

  @override
  String get mapLegendStationShown => 'Has a wave row';

  @override
  String get mapLegendStationUsed => 'Used in location';

  @override
  String get mapLegendStations => 'Stations';

  @override
  String get mapLegendWorkspace => 'Other events';

  @override
  String get mapMode => 'Map mode';

  @override
  String get mapModeIntensity => 'Intensity';

  @override
  String get mapModeLocate => 'Locate';

  @override
  String get mapNoChannels => 'No channels';

  @override
  String get mapNoEvent => 'No origin or catalogue reference yet';

  @override
  String get mapNoStations => 'No station positions yet';

  @override
  String get mapScale => 'Intensity scale';

  @override
  String get mapScaleCsis => 'China CSIS';

  @override
  String get mapScaleCwa => 'Taiwan CWA 2020';

  @override
  String get mapScaleCwaOld => 'CWA pre-2020';

  @override
  String get mapScaleJma => 'Japan JMA';

  @override
  String get mapScaleLpgm => 'Japan LPGM';

  @override
  String get mapScaleMmi => 'USGS MMI';

  @override
  String get mapShareCopiedNotice =>
      'Copied 1920×1080 intensity map PNG to clipboard.';

  @override
  String get mapShareHint =>
      'Pure-Rust headless vector render of each station\'s intensity in the window, on the selected scale.';

  @override
  String get mapShareIntensity => 'Share intensity map';

  @override
  String get mapShareIntensityEmpty => 'No station measured in this window';

  @override
  String get mapShareIntensityReading =>
      'Still reading intensities; share once a station is measured';

  @override
  String get mapShareIntensityTip =>
      'Share the shown intensity map as a 1920×1080 image';

  @override
  String get mapShareRendering => 'Rendering high-res intensity map…';

  @override
  String get mapShareSavedNotice => 'Saved intensity map image.';

  @override
  String get mapShareTitle => 'Share Intensity Map Image';

  @override
  String get mapShowCatalog => 'Catalogue';

  @override
  String get mapShowCircles => 'Location circles';

  @override
  String get mapShowLabels => 'Station codes';

  @override
  String get mapStationAnomaly => 'Anomalous (excluded)';

  @override
  String get mapStationHint =>
      'Tap to add or remove the vertical channel; long-press for more';

  @override
  String get mapStationLocateUsed => 'Used in location';

  @override
  String get mapStationMagUsed => 'Used in magnitude';

  @override
  String get mapStationUnused => 'Unused';

  @override
  String mapTipIntensity({
    required Object class_,
    required Object scale,
    required Object value,
  }) {
    return '$scale: $class_ ($value)';
  }

  @override
  String mapTipPeaks({required Object pga, required Object pgv}) {
    return 'PGA $pga gal · PGV $pgv cm/s';
  }

  @override
  String mapTipPeaksSingleAxis({required Object pga, required Object pgv}) {
    return 'Single-axis PGA $pga gal · PGV $pgv cm/s';
  }

  @override
  String mapTipSva({required Object value}) {
    return 'Sva $value cm/s';
  }

  @override
  String get mapWorkspaceCurrent => 'Current event';

  @override
  String get mapWorkspaceHint => 'Tap to make it the current event';

  @override
  String get modeAnalyzeInManual => 'Re-analyze in Manual mode';

  @override
  String get modeAnalyzeWindowManual => 'Analyze this window in Manual mode…';

  @override
  String get modeFile => 'File';

  @override
  String get modeHistory => 'History';

  @override
  String get modeManual => 'Manual';

  @override
  String get modeManualEmptyTitle => 'Manual Analysis';

  @override
  String monitorAlertDepth({required Object km}) {
    return 'depth $km km';
  }

  @override
  String monitorAlertTitle({required Object mag}) {
    return '$mag automatic location';
  }

  @override
  String get monitorControlTip =>
      'Auto monitor: tap for its state, Start or Stop';

  @override
  String get monitorCycleMs => 'Cycle time';

  @override
  String get monitorDelete => 'Delete automatic event';

  @override
  String get monitorDeleteBody =>
      'Delete this automatic event? It will be removed from the list and its QuakeML XML file will be permanently deleted.';

  @override
  String get monitorDeleteConfirm => 'Delete';

  @override
  String get monitorDeleteTitle => 'Delete automatic event';

  @override
  String get monitorDepth => 'Depth';

  @override
  String get monitorEventsToday => 'Events today';

  @override
  String get monitorInvalidInteger => 'Enter a whole number';

  @override
  String get monitorInvalidNumber => 'Enter a number';

  @override
  String monitorInvalidRange({required Object max, required Object min}) {
    return 'Must be between $min and $max';
  }

  @override
  String monitorInvalidStation({required Object code}) {
    return '\"$code\" is not a NET.STA station code';
  }

  @override
  String monitorInvalidWindowStep({required Object min}) {
    return 'Must be at least twice the cycle ($min s)';
  }

  @override
  String get monitorLabel => 'Auto monitor';

  @override
  String get monitorLag => 'Delay';

  @override
  String get monitorLastCycle => 'Last cycle';

  @override
  String get monitorNone => 'No automatic events yet';

  @override
  String get monitorNoneHint =>
      'Press Start under Auto monitor in the top bar to locate earthquakes from the live streams.';

  @override
  String get monitorNotReported =>
      'The engine has not reported the monitor yet';

  @override
  String get monitorOpenFolder => 'Open automatic events folder';

  @override
  String get monitorOpenHint => 'Tap to open as the current event';

  @override
  String get monitorPicks10m => 'Picks, last 10 min';

  @override
  String monitorPicksTip({required Object picks, required Object stations}) {
    return '$picks picks · $stations stations';
  }

  @override
  String get monitorQuality => 'Location quality';

  @override
  String get monitorReplay => 'Replaying';

  @override
  String get monitorReplayWindow => 'Replay window';

  @override
  String get monitorStart => 'Start';

  @override
  String get monitorStateError => 'Error';

  @override
  String get monitorStateNoData => 'Too few stations';

  @override
  String get monitorStateRunning => 'Running';

  @override
  String get monitorStateStopped => 'Stopped';

  @override
  String get monitorStations => 'Monitor stations';

  @override
  String get monitorStatusFinal => 'Final';

  @override
  String monitorStatusOpen({required Object revision}) {
    return 'Open r$revision';
  }

  @override
  String get monitorStatusWithdrawn => 'Withdrawn';

  @override
  String get monitorStop => 'Stop';

  @override
  String get monitorToastClose => 'Dismiss';

  @override
  String get monitorUnread => 'Changed since you last looked';

  @override
  String get notifyGone =>
      'It is no longer among the automatic events. It may have been deleted, or it is too old to be kept.';

  @override
  String get notifyNoAnswer =>
      'The engine did not answer. Try again from the list of automatic events.';

  @override
  String get notifyOpenFailed => 'Could not open this earthquake';

  @override
  String get panelChannels => 'Stations';

  @override
  String panelCloseNamed({required Object name}) {
    return 'Close the $name panel';
  }

  @override
  String get panelCollapse => 'Collapse panel';

  @override
  String get panelExpand => 'Expand panel';

  @override
  String get panelHelicorder => 'Helicorder';

  @override
  String get panelLog => 'Log';

  @override
  String get panelMap => 'Map';

  @override
  String panelOpenNamed({required Object name}) {
    return 'Open the $name panel';
  }

  @override
  String get panelResize => 'Drag to resize the panel';

  @override
  String get panelTapToClose => 'Tap to close the panel';

  @override
  String get pickAssociate => 'Add to current event';

  @override
  String pickEvent({required Object number}) {
    return 'Event #$number';
  }

  @override
  String pickSwitchEvent({required Object number}) {
    return 'Switch to event #$number';
  }

  @override
  String pickTip({
    required Object method,
    required Object owner,
    required Object probability,
  }) {
    return '$owner · $method · probability $probability';
  }

  @override
  String get pickUnassociate => 'Remove from event';

  @override
  String get pickUnassociated => 'Unassociated';

  @override
  String get pickbarDeselect => 'Deselect';

  @override
  String get pickbarDragHint => 'Drag the selected marker to move the arrival';

  @override
  String pickbarEarlier({required Object step}) {
    return 'Earlier by $step s';
  }

  @override
  String pickbarLater({required Object step}) {
    return 'Later by $step s';
  }

  @override
  String get pickbarSelectHint => 'Tap a pick marker on a trace to edit it';

  @override
  String pickbarSelected({
    required Object phase,
    required Object station,
    required Object time,
  }) {
    return '$phase pick at $station selected, $time';
  }

  @override
  String get pickbarTitle => 'Pick actions';

  @override
  String pickbarWeightValue({required Object n}) {
    return 'Weight $n';
  }

  @override
  String get qcReasonBaselineDrift => 'Long-term baseline drift';

  @override
  String get qcReasonClipped => 'Rail clipped';

  @override
  String get qcReasonDeadChannel => 'Dead / flat channel';

  @override
  String get qcReasonTeleseismic =>
      'Distant earthquake\'s long-period waves (instrument OK)';

  @override
  String get responsesClear => 'Clear';

  @override
  String get responsesClearConfirm => 'Confirm clear';

  @override
  String get responsesDeleteEpoch => 'Delete epoch';

  @override
  String get responsesDropHint =>
      'Drop files or folders to import responses (duplicate epochs overwrite)';

  @override
  String get responsesEpochOpen => 'present';

  @override
  String get responsesImport => 'Import files';

  @override
  String get responsesImportFolder => 'Import folder';

  @override
  String responsesImportResult({
    required Object added,
    required Object files,
    required Object replaced,
  }) {
    return 'Imported: $files files · +$added added · $replaced overwritten';
  }

  @override
  String responsesInventoryBadge({
    required Object epochs,
    required Object stations,
  }) {
    return 'Responses: $stations sta · $epochs epochs';
  }

  @override
  String responsesLastImport({
    required Object added,
    required Object files,
    required Object replaced,
  }) {
    return 'Last import: $files files · +$added added · $replaced overwritten';
  }

  @override
  String get responsesSearchEmpty => 'No matching response epochs';

  @override
  String get responsesSearchPlaceholder =>
      'Search network, station, channel, or source…';

  @override
  String get responsesSectionHint =>
      'Imports SEED RESP, SeisComP XML, and StationXML; duplicate (channel, start time) epochs overwrite automatically.';

  @override
  String get responsesSectionTitle => 'Instrument Response Library';

  @override
  String responsesSummaryCounts({
    required Object channels,
    required Object epochs,
    required Object stations,
  }) {
    return '$stations sta · $channels ch · $epochs epochs';
  }

  @override
  String get responsesTemporaryBadge => 'Temporary';

  @override
  String responsesTemporaryCounts({required Object epochs}) {
    return '+$epochs temporary epochs';
  }

  @override
  String get responsesTemporaryRemove => 'Remove';

  @override
  String get responsesTemporaryRemoveAll => 'Remove all';

  @override
  String get responsesTemporaryResponse => 'temporary response';

  @override
  String get responsesTemporarySave => 'Save';

  @override
  String get responsesTemporarySaveAll => 'Save all';

  @override
  String get responsesTemporaryTitle =>
      'In use for now (removed when you quit QuakeNeko)';

  @override
  String responsesUseFiles({required Object count, required Object names}) {
    return '$count response files: $names';
  }

  @override
  String get responsesUseSaved => 'Save to response library';

  @override
  String get responsesUseSavedHint =>
      'Used from now on. Manage it in Settings › Responses.';

  @override
  String get responsesUseTemporary => 'Use for now';

  @override
  String get responsesUseTemporaryHint =>
      'Only until you quit QuakeNeko. Removed automatically, never written to the response library.';

  @override
  String get responsesUseTitle => 'How should these responses be used?';

  @override
  String get reviewInspectorNoOrigin => 'Not located yet';

  @override
  String get reviewInspectorSummary => 'Summary';

  @override
  String get reviewShellByDistance => 'By epicentral distance';

  @override
  String get reviewShellDataTab => 'Data';

  @override
  String get reviewShellEmptyHint =>
      'Fetch historical waveforms under Data on the left, or import or drag in MiniSEED, SAC, SEG-Y, TXT, or CSV files.';

  @override
  String get reviewShellRole => 'Review';

  @override
  String get reviewShellRoleReference =>
      'The catalogue\'s magnitude, for reference; this desk has none of its own yet';

  @override
  String get reviewShellRoleTip =>
      'Review desk: load an event\'s data, pick, locate, compute magnitudes and save';

  @override
  String reviewShellScopeAuto({required Object id}) {
    return 'Auto event $id';
  }

  @override
  String reviewShellScopeCatalog({required Object id}) {
    return 'Catalogue quake $id';
  }

  @override
  String get reviewShellScopeFailed => 'Fetch failed';

  @override
  String reviewShellScopeLoading({
    required Object done,
    required Object percent,
    required Object total,
  }) {
    return 'Fetching $done / $total · $percent%';
  }

  @override
  String get reviewShellScopeNone => 'No data loaded';

  @override
  String get reviewShellScopeQuery => 'History query';

  @override
  String reviewShellScopeSaved({required Object id}) {
    return 'Saved event $id';
  }

  @override
  String get reviewShellScopeTip =>
      'What this review desk loaded; tap to fetch or import on the Data tab';

  @override
  String get reviewDeskClose => 'Close review desk';

  @override
  String reviewDeskFailed({required Object error}) {
    return 'The engine refused: $error';
  }

  @override
  String get reviewDeskFailedTitle => 'Review desk not available';

  @override
  String get reviewDeskMapHint =>
      'Tap a station to select it, tap again to take it back';

  @override
  String get reviewDeskOpening => 'Opening the review desk…';

  @override
  String get reviewDeskProbeFailed =>
      'No archive answered. Check the connection and try again.';

  @override
  String get reviewDeskUnsavedClose =>
      'Closing the review desk loses these changes.';

  @override
  String get reviewDeskWindowAtNow => 'The window already ends now';

  @override
  String get settingsAboutCommit => 'Commit';

  @override
  String get settingsAboutData => 'Data, models and fonts';

  @override
  String get settingsAboutDataHint =>
      'What QuakeNeko is built on, with the terms each comes under. Tap one to open its source.';

  @override
  String get settingsAboutEngine => 'Engine';

  @override
  String get settingsAboutFonts => 'Fonts of the report image';

  @override
  String get settingsAboutLicense =>
      'Free software under the GNU Affero General Public License, version 3 only.';

  @override
  String get settingsAboutLicenseText => 'Licence text';

  @override
  String get settingsAboutLicenseTitle => 'Licence';

  @override
  String settingsAboutLinkFailed({required Object error}) {
    return 'The link could not be opened: $error';
  }

  @override
  String get settingsAboutMaps => 'Maps';

  @override
  String get settingsAboutPackages => 'Package licences';

  @override
  String get settingsAboutPicking => 'Automatic picking and depth';

  @override
  String get settingsAboutSource => 'Source code';

  @override
  String get settingsAboutVelocity => 'Velocity models and travel times';

  @override
  String get settingsBackgroundRun => 'Background running';

  @override
  String get settingsBackgroundRunLabel =>
      'Minimize to tray when closing window';

  @override
  String get settingsBackgroundRunTip =>
      'Keep seismic monitoring running in the background when the main window is closed; reopen or quit from the tray icon.';

  @override
  String get settingsBackupNothingTicked => 'Tick at least one section first';

  @override
  String settingsBackupShared({required Object name, required Object size}) {
    return 'Exported $name ($size)';
  }

  @override
  String get settingsCatAbout => 'About';

  @override
  String get settingsCatBackup => 'Backup';

  @override
  String get settingsCatDiscord => 'Discord notifications';

  @override
  String get settingsCatDisplay => 'Display';

  @override
  String get settingsCatGeneral => 'General';

  @override
  String get settingsCatMonitor => 'Auto monitor';

  @override
  String get settingsCatSources => 'Data Sources';

  @override
  String get settingsCatTime => 'Time & network';

  @override
  String get settingsDensity => 'Density';

  @override
  String get settingsDensityCompact => 'Compact';

  @override
  String get settingsDensitySpacious => 'Spacious';

  @override
  String get settingsDensityStandard => 'Standard';

  @override
  String get settingsDensityTip =>
      'Size of text, buttons, list rows and wave labels. Compact fits the most; Standard is easier to tap; Spacious suits a tablet or a presentation';

  @override
  String get settingsEventFolder => 'Event folder';

  @override
  String get settingsHardwareAcceleration => 'Hardware acceleration';

  @override
  String get settingsHardwareAccelerationLabel =>
      'Enable GPU hardware acceleration';

  @override
  String get settingsHardwareAccelerationRestart =>
      'Restart required to fully apply this change';

  @override
  String get settingsHardwareAccelerationTip =>
      'Use the GPU for waveforms, spectrograms, and map rendering (on by default). Disable if you hit driver glitches or blank capture.';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'Follow system';

  @override
  String get settingsLogFolder => 'Log folder';

  @override
  String get settingsLogRotationHint =>
      'A new file every day or at 10 MB, kept for 7 days (up to 30 files)';

  @override
  String get settingsMonitor => 'Auto monitor';

  @override
  String get settingsMonitorAdvanced => 'Advanced';

  @override
  String get settingsMonitorAutostart => 'Start when the app starts';

  @override
  String get settingsMonitorExclude => 'Excluded stations';

  @override
  String get settingsMonitorExcludeHint =>
      'NET.STA codes separated by commas, e.g. TW.NACB, IU.TATO';

  @override
  String get settingsMonitorPopup => 'System notification on auto-location';

  @override
  String get settingsMonitorPopupTip =>
      'Posts a notification for a new earthquake that reaches the alert threshold, so it is seen outside the app too. The system asks for permission first.';

  @override
  String get settingsMonitorSound => 'Alert sound';

  @override
  String get settingsMonitorSoundTest => 'Test';

  @override
  String get settingsMonitorStep => 'Cycle (s)';

  @override
  String get settingsMonitorThreshold => 'Alert threshold';

  @override
  String get settingsMonitorThresholdTip =>
      'Alert when the magnitude reaches this (ML first)';

  @override
  String get settingsMonitorWindow => 'Association window (s)';

  @override
  String get settingsNotificationsAllow => 'Allow notifications';

  @override
  String get settingsNotificationsDenied =>
      'The system does not let QuakeNeko post notifications. Allow them here, or in the system settings if you turned them down before.';

  @override
  String get settingsNtp => 'NTP server';

  @override
  String get settingsNtpBuiltin => 'Built-in (time.exptech.com.tw)';

  @override
  String settingsNtpInUse({required Object server}) {
    return 'In use: $server';
  }

  @override
  String get settingsNtpInvalid => 'Invalid server name';

  @override
  String get settingsNtpSet => 'Set';

  @override
  String settingsNtpSynced({required Object ms}) {
    return 'Synced, offset $ms ms';
  }

  @override
  String get settingsNtpUnsynced => 'Not synced';

  @override
  String get settingsPaletteGrayscale => 'Grayscale';

  @override
  String get settingsPaletteInferno => 'Inferno';

  @override
  String get settingsPaletteMagma => 'Magma';

  @override
  String get settingsPalettePlasma => 'Plasma';

  @override
  String get settingsPaletteSwarm => 'Swarm (Classic Jet)';

  @override
  String get settingsPaletteTurbo => 'Turbo (Rainbow)';

  @override
  String get settingsPaletteViridis => 'Viridis';

  @override
  String get settingsResponsesTab => 'Instrument responses';

  @override
  String get settingsSpectroPalette => 'Spectrogram colormap';

  @override
  String get settingsSpectroPaletteTip =>
      'Updates every spectrogram row and dB colorbar immediately';

  @override
  String get settingsStartupSpan => 'Default startup time span';

  @override
  String get settingsStartupSpanTip =>
      'Live waveform window length used when QuakeNeko starts (default 10 min)';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsTimezone => 'Time zone';

  @override
  String get settingsTimezoneTaipei => 'UTC+8 (Taipei)';

  @override
  String get settingsTimezoneUtc => 'UTC';

  @override
  String get shareButton => 'Share location image…';

  @override
  String get shareButtonShort => 'Share';

  @override
  String get shareCopied => 'Copied';

  @override
  String get shareCopiedNotice =>
      'Copied 1920×1080 location report PNG to clipboard.';

  @override
  String get shareCopy => 'Copy image';

  @override
  String get shareCopyFailed => 'Failed to copy image.';

  @override
  String get shareCopyUnsupported =>
      'Image clipboard copy is unavailable here; use Save PNG… instead.';

  @override
  String get shareHint =>
      'Pure-Rust headless vector render with basemap, ERH circle, CMT, and waveforms.';

  @override
  String get shareLocateFirst => 'Locate the event before sharing an image';

  @override
  String get shareRendering => 'Rendering high-res location report…';

  @override
  String get shareSave => 'Save PNG…';

  @override
  String get shareSavedNotice => 'Saved location report image.';

  @override
  String get shareTheme => 'Image theme';

  @override
  String get shareThemeDark => 'Dark';

  @override
  String get shareThemeLight => 'Light';

  @override
  String get shareTitle => 'Share Location Report Image';

  @override
  String get sourceConnected => 'Connected';

  @override
  String get sourceConnecting => 'Connecting…';

  @override
  String get sourceDisconnected => 'Disconnected';

  @override
  String sourceError({required Object detail}) {
    return 'Error: $detail';
  }

  @override
  String get sourceReconnecting => 'Reconnecting…';

  @override
  String get sourceStarting => 'Starting…';

  @override
  String get sourcesAdd => 'Add source';

  @override
  String get sourcesAddTitle => 'Add data source';

  @override
  String get sourcesApply => 'Apply & connect';

  @override
  String get sourcesAutoConnect => 'Auto-connect on startup';

  @override
  String get sourcesAutoConnectHint =>
      'When off, this source will not connect automatically on app startup';

  @override
  String get sourcesBrowseGlobal => 'Browse server stations';

  @override
  String get sourcesBrowserApply => 'Apply subscriptions';

  @override
  String get sourcesBrowserAvailable => 'Available';

  @override
  String sourcesBrowserChannelCount({required Object n}) {
    return '$n ch';
  }

  @override
  String get sourcesBrowserEmpty =>
      'No connected SeedLink server stations available.';

  @override
  String get sourcesBrowserFilterAll => 'All';

  @override
  String get sourcesBrowserFilterUnsubscribed => 'Unsubscribed';

  @override
  String get sourcesBrowserFocusWorld => 'World';

  @override
  String get sourcesBrowserLoading => 'Loading server station catalogue…';

  @override
  String sourcesBrowserMapHint({required Object n}) {
    return '$n mapped · Tap to toggle, or tap Box and drag';
  }

  @override
  String get sourcesBrowserSearchHint =>
      'Search code, network, or station name…';

  @override
  String sourcesBrowserSelectedCount({required Object n}) {
    return '$n subscribed';
  }

  @override
  String get sourcesBrowserSubscribed => 'Subscribed';

  @override
  String sourcesBrowserSummary({
    required Object nets,
    required Object stations,
  }) {
    return '$stations stations · $nets nets';
  }

  @override
  String get sourcesBrowserTitle => 'Browse Server Stations';

  @override
  String sourcesBrowserTruncated({required Object n}) {
    return '$n more stations hidden. Refine your search or switch to Map view.';
  }

  @override
  String get sourcesBuiltin => 'Default';

  @override
  String sourcesChannelCount({required Object n}) {
    return '$n ch';
  }

  @override
  String get sourcesConnectAll => 'Connect all';

  @override
  String get sourcesDelete => 'Delete source';

  @override
  String get sourcesDisable => 'Disable source';

  @override
  String get sourcesDisconnectAll => 'Disconnect all';

  @override
  String get sourcesDisconnectOne => 'Disconnect';

  @override
  String get sourcesDragHandle => 'Drag to reorder';

  @override
  String get sourcesDragPriorityHint => 'Drag to set FDSN priority';

  @override
  String get sourcesEditTitle => 'Edit data source';

  @override
  String get sourcesEnable => 'Enable source';

  @override
  String get sourcesEnabled => 'Enable this source';

  @override
  String sourcesEnabledCount({required Object n}) {
    return '$n sources enabled';
  }

  @override
  String get sourcesEnabledHint =>
      'When off, settings are saved without connecting right now';

  @override
  String get sourcesEndpointFdsn => 'FDSN base URL (without /fdsnws)';

  @override
  String get sourcesEndpointHost => 'Server address (host:port)';

  @override
  String get sourcesFilter => 'Channel filter (optional)';

  @override
  String get sourcesFilterHint =>
      'Comma-separated NSLC wildcards (*, ?), e.g. TW.*.*.BH?, IU.TATO.00.BH?. Leave empty for auto-discovery.';

  @override
  String get sourcesIntro =>
      'Enable multiple SeedLink, FDSN, Winston, or Earthworm sources simultaneously.';

  @override
  String get sourcesManage => 'Manage data sources…';

  @override
  String get sourcesName => 'Name';

  @override
  String get sourcesNamePlaceholder => 'GEOFON / Local SeedLink';

  @override
  String get sourcesNoMatch => 'No station matches the search.';

  @override
  String get sourcesNoStations =>
      'No stations yet. Connect to a source or refresh stations.';

  @override
  String get sourcesNoneEnabled => 'No sources enabled';

  @override
  String get sourcesPairedFdsn =>
      'Paired FDSN URL (optional, for station metadata & backfill)';

  @override
  String get sourcesPollSecs => 'Live poll interval (seconds)';

  @override
  String get sourcesPresets => 'Quick-add public / local presets';

  @override
  String get sourcesProtoEarthworm => 'Earthworm WaveServerV';

  @override
  String get sourcesProtoFdsn => 'FDSN Web Services';

  @override
  String get sourcesProtoSeedlink => 'SeedLink v3/v4';

  @override
  String get sourcesProtoWinston => 'Winston Wave Server (WWS)';

  @override
  String get sourcesProtocol => 'Protocol';

  @override
  String get sourcesRefreshFdsn => 'Force refresh FDSN';

  @override
  String get sourcesRefreshFdsnDone =>
      'Cleared cache and refreshed FDSN metadata & backfill for this source';

  @override
  String get sourcesRefreshingFdsn => 'Refreshing…';

  @override
  String get sourcesSaveItem => 'Save source';

  @override
  String get sourcesSearchHint => 'Search stations, names, channels';

  @override
  String get sourcesSectionDisabled => 'Disabled';

  @override
  String get sourcesSectionEnabled => 'Enabled';

  @override
  String get sourcesServerMatches => 'Server streams';

  @override
  String get sourcesShowChannel => 'Show in waves';

  @override
  String get sourcesSubscribeStation => 'Subscribe';

  @override
  String sourcesSubscribedOfTotal({
    required Object channels,
    required Object stations,
    required Object total,
  }) {
    return '$stations/$total sta · $channels ch subscribed';
  }

  @override
  String sourcesSubscribedSummary({
    required Object channels,
    required Object stations,
  }) {
    return '$stations sta · $channels ch subscribed';
  }

  @override
  String get sourcesTest => 'Test connection';

  @override
  String get sourcesTesting => 'Testing…';

  @override
  String get sourcesTransportHint =>
      'Toggle SeedLink and FDSN independently (cannot disable both; use − to disable the source)';

  @override
  String get stationAddThree => 'Add three components';

  @override
  String get stationAddVertical => 'Add vertical';

  @override
  String stationOpenAnalysisBand({required Object band}) {
    return 'Ground-motion & intensity analysis ($band)';
  }

  @override
  String get stationRemoveAll => 'Hide from waveforms';

  @override
  String get stationRemoveImported => 'Remove station from workspace';

  @override
  String stationRemoveImportedBand({required Object band}) {
    return 'Remove $band from workspace';
  }

  @override
  String get stationShowHelicorder => 'Show in helicorder';

  @override
  String get stationShowMap => 'Show on map';

  @override
  String get stationUnsubscribe => 'Unsubscribe station';

  @override
  String stationUnsubscribeBand({required Object band}) {
    return 'Unsubscribe $band';
  }

  @override
  String get statusCounts => 'counts';

  @override
  String statusLatency({required Object t}) {
    return 'latency $t';
  }

  @override
  String statusOrigin({
    required Object depth,
    required Object lat,
    required Object lon,
  }) {
    return '${lat}N ${lon}E $depth';
  }

  @override
  String statusPackets({required Object n}) {
    return '$n packets/s';
  }

  @override
  String get statusProblemsTip => 'Engine problems; tap to open the log';

  @override
  String statusSMinusP({required Object km, required Object s}) {
    return 'S−P $s s ≈ $km km';
  }

  @override
  String get tables3dAuto => 'Build tables automatically';

  @override
  String tables3dAutoHint({required Object n}) {
    return 'Builds the 3-D travel-time tables of stations with picks one by one, at most $n until the app is closed. Each takes 6–25 s on a computer and maybe longer on a phone, which gets warm and needs at least 300 MB more memory meanwhile. A finished station takes about 8 MB of memory and storage. A location made before the tables were ready is not made again: tap Relocate.';
  }

  @override
  String get topGoto => 'Go to time';

  @override
  String get topGotoApply => 'Go';

  @override
  String get topGotoEnd => 'End';

  @override
  String get topGotoFuture => 'Cannot select a future time';

  @override
  String get topGotoInvalid =>
      'Unrecognised time. Try 2026-11-10 03:43, 03:43:20, -10m or now.';

  @override
  String get topGotoMid => 'Mid';

  @override
  String get topGotoOutOfRange => 'Outside loaded data range';

  @override
  String get topGotoRange => 'Loaded data range';

  @override
  String get topGotoSnap => 'Snap to edge';

  @override
  String get topGotoStart => 'Start';

  @override
  String get topGotoTime => 'Time';

  @override
  String topProblems({required Object n}) {
    return '$n unread problems; tap to open the log';
  }

  @override
  String get topShortcuts => 'Shortcuts';

  @override
  String get touchBoxZoomHint =>
      'Long-press a trace, then drag to zoom into that time';

  @override
  String get touchMenuHint => 'Long-press for the menu';

  @override
  String get touchReadoutHint => 'Hold a trace to read its values at that time';

  @override
  String get updateCheck => 'Check for updates';

  @override
  String get updateChecking => 'Checking…';

  @override
  String get updateDownloading => 'Downloading…';

  @override
  String updateDownloadingPct({required Object pct}) {
    return 'Downloading $pct%';
  }

  @override
  String updateFailed({required Object detail}) {
    return 'Update check failed: $detail';
  }

  @override
  String updateReadyTip({required Object version}) {
    return 'QuakeNeko $version is downloaded. Click to restart and install now, or it will install on next launch.';
  }

  @override
  String updateRestartButton({required Object version}) {
    return 'Restart to update ($version)';
  }

  @override
  String updateStagedNote({required Object version}) {
    return '$version downloaded — installs automatically on next launch.';
  }

  @override
  String get updateUpToDate => 'Up to date.';

  @override
  String get velocityModelAk135 => 'AK135';

  @override
  String get velocityModelAk135DepthPhases => 'AK135 depth phases';

  @override
  String get velocityModelIasp91 => 'IASP91';

  @override
  String get velocityModelJma2001 => 'JMA2001';

  @override
  String get velocityModelJma2020a => 'JMA2020A Tohoku offshore';

  @override
  String get velocityModelJma2020b => 'JMA2020B Tohoku outer rise';

  @override
  String get velocityModelJma2020c => 'JMA2020C Nankai Trough';

  @override
  String get velocityModelNcsChamoli => 'NCS Chamoli';

  @override
  String get velocityModelNcsDelhi => 'NCS Delhi';

  @override
  String get velocityModelNcsIndia => 'NCS India';

  @override
  String get velocityModelNeicCia => 'NEIC Central Apennines';

  @override
  String get velocityModelNeicCus => 'NEIC Central US';

  @override
  String get velocityModelNeicOgs => 'NEIC Oklahoma';

  @override
  String get velocityModelNeicWus => 'NEIC Western US';

  @override
  String get velocityModelScsnHk => 'SCSN Hadley–Kanamori';

  @override
  String get velocityModelSwarmDefault => 'Swarm default';

  @override
  String get velocityModelTaiwan1d => 'Taiwan 1-D';

  @override
  String get velocityModelTaiwanH141d => 'Taiwan H14 1-D';

  @override
  String get velocityModelTwPsH14 => 'TW-PS-H14 3-D';

  @override
  String get waveAllChannels => 'All channels';

  @override
  String get waveAllChannelsEmpty => 'No station channels loaded';

  @override
  String get waveAllChannelsOnlyZ => 'Vertical Z';

  @override
  String get waveAxisFrequency => 'Frequency (Hz)';

  @override
  String get waveBack => 'Previous window';

  @override
  String get waveBackEmpty => 'No previous window';

  @override
  String get waveBackToLiveTip => 'Back to live';

  @override
  String get waveChannelActionHeli => 'Helicorder';

  @override
  String get waveChannelActionMap => 'Map';

  @override
  String get waveChannelDetailsMenu => 'Channel details…';

  @override
  String get waveChannelPresetsTip =>
      'Switch displayed channel combination or clear all';

  @override
  String get waveChannelSettingsCustomized => 'Custom';

  @override
  String get waveChannelSettingsMenu => 'Channel settings…';

  @override
  String get waveChannelSettingsReset => 'Reset';

  @override
  String waveChannelSettingsTip({required Object channel}) {
    return 'Open channel settings for $channel (view, window size & dB range)';
  }

  @override
  String get waveChannelsNone => 'None';

  @override
  String waveChannelsShown({required Object n}) {
    return 'Channels ($n)';
  }

  @override
  String get waveDeletePick => 'Delete pick';

  @override
  String get waveFilter => 'Filter';

  @override
  String get waveFilterApply => 'Apply';

  @override
  String get waveFilterBadFilterOrder =>
      'Order must be an integer from 1 to 20';

  @override
  String get waveFilterBadNumber => 'Enter a number above 0';

  @override
  String get waveFilterBadOrder => 'Low must be below high';

  @override
  String get waveFilterCausal => 'One-way';

  @override
  String get waveFilterCustom => 'Custom…';

  @override
  String get waveFilterDirection => 'Direction';

  @override
  String get waveFilterEmpty => 'Enter at least one corner';

  @override
  String get waveFilterHigh => 'High Hz';

  @override
  String get waveFilterLow => 'Low Hz';

  @override
  String get waveFilterOrder => 'Order (Butterworth)';

  @override
  String get waveFilterType => 'Type';

  @override
  String get waveFilterTypeBandpass => 'Band-pass';

  @override
  String get waveFilterTypeHighpass => 'High-pass';

  @override
  String get waveFilterTypeLowpass => 'Low-pass';

  @override
  String get waveFilterZeroPhase => 'Two-way';

  @override
  String get waveFilterZeroPhaseStaticOnly =>
      'Two-way zero-phase is only available in historical / static views';

  @override
  String get waveFilterZeroPhaseTip =>
      'Two-way zero-phase (forward + backward, no phase shift)';

  @override
  String get waveKindParticle => 'Particle motion';

  @override
  String get waveKindSpectra => 'Spectra';

  @override
  String get waveKindSpectrogram => 'Spectrogram';

  @override
  String get waveKindWave => 'Wave';

  @override
  String get waveLabelTip =>
      'Tap to select or deselect; double-tap shows it in the helicorder; long-press for more';

  @override
  String get waveLegendPredP => 'Pred P';

  @override
  String get waveLegendPredS => 'Pred S';

  @override
  String get waveLegendTip =>
      'Solid: picked arrivals (P / S) · Gray dashed: unassociated picks · Colored dashed: theoretical arrivals (Pred P / Pred S)';

  @override
  String get waveLiveTip => 'Following now';

  @override
  String get waveMoveDown => 'Move down';

  @override
  String get waveMoveUp => 'Move up';

  @override
  String get waveNoTime => 'This row has no time axis';

  @override
  String get waveOpenAnalysis => 'Ground-motion & intensity analysis';

  @override
  String get wavePanBack => 'Earlier by 20%';

  @override
  String get wavePanForward => 'Later by 20%';

  @override
  String get wavePanForwardLive => 'Live already shows now';

  @override
  String get wavePhase => 'Phase';

  @override
  String get wavePicks => 'Picks';

  @override
  String get wavePicksAll => 'All';

  @override
  String get wavePicksCurrent => 'Current event';

  @override
  String get wavePicksShow => 'Show';

  @override
  String get wavePicksTip => 'Picks: the current event\'s only, or all';

  @override
  String get wavePlaceP => 'Pick P here';

  @override
  String get wavePlaceS => 'Pick S here';

  @override
  String get wavePolarity => 'Polarity';

  @override
  String get wavePolarityDown => 'Down';

  @override
  String get wavePolarityUnknown => 'Unknown';

  @override
  String get wavePolarityUp => 'Up';

  @override
  String get wavePresetClearShort => 'Clear all';

  @override
  String get wavePresetGroupBand => 'Band';

  @override
  String get wavePresetGroupComponent => 'Component';

  @override
  String get wavePresetGroupInstrument => 'Instruments';

  @override
  String get wavePresetGroupScope => 'Scope';

  @override
  String get wavePresetGroupSensor => 'Sensor';

  @override
  String get wavePresetOptAccel => 'Accel (N/L)';

  @override
  String get wavePresetOptAll => 'All';

  @override
  String get wavePresetOptAllInstruments => 'All instruments';

  @override
  String get wavePresetOptBandB => 'Broadband (B)';

  @override
  String get wavePresetOptBandH => 'High-rate (H)';

  @override
  String get wavePresetOptBandS => 'Short-period (S/E)';

  @override
  String get wavePresetOptHorizontal => 'Horizontal (N/E)';

  @override
  String get wavePresetOptPrimaryOnly => 'Primary per station';

  @override
  String get wavePresetOptVelocity => 'Velocity (H)';

  @override
  String get wavePresetOptZ => 'Vertical (Z)';

  @override
  String get wavePresetScopeShown => 'Shown stations';

  @override
  String wavePresetShownOfTotal({
    required Object shown,
    required Object total,
  }) {
    return 'Showing $shown / $total ch';
  }

  @override
  String get wavePresetsAllStations => 'All stations';

  @override
  String get waveReasonAnomaly => 'anomaly';

  @override
  String get waveReasonIncompleteData => 'gaps';

  @override
  String get waveReasonLowSampleRate => 'low rate';

  @override
  String get waveReasonMissingChannels => 'no 3-C';

  @override
  String get waveReasonMissingResponse => 'no resp';

  @override
  String get waveReasonNoData => 'no data';

  @override
  String get waveReasonNoLocation => 'no coords';

  @override
  String get waveReasonTeleseismic => 'teleseismic';

  @override
  String get waveReasonVerticalOnly => 'vertical';

  @override
  String get waveRemoveRow => 'Remove this row';

  @override
  String get waveRowHeight => 'Row height';

  @override
  String get waveRowHeightAuto => 'Auto';

  @override
  String get waveRowHeightAutoTip => 'Fit rows evenly to the pane height';

  @override
  String get waveRowHeightDecrease => 'Decrease row height';

  @override
  String get waveRowHeightIncrease => 'Increase row height';

  @override
  String get waveRowHeightResizeTip =>
      'Drag to resize the rows; double-tap to reset to Auto';

  @override
  String get waveRowHeightTip =>
      'Adjust the row height (48–360 px or auto-fit)';

  @override
  String waveSeconds({required Object n}) {
    return '$n s';
  }

  @override
  String get waveShowHelicorder => 'Show in helicorder';

  @override
  String get waveShowMap => 'Show on map';

  @override
  String get waveSort => 'Sort';

  @override
  String get waveSortDistance => 'Epicentral distance';

  @override
  String get waveSortNeedOrigin => 'Needs a location or a catalogue reference';

  @override
  String get waveSortP => 'P arrival';

  @override
  String get waveSortStation => 'Station code';

  @override
  String get waveSpan => 'Time span';

  @override
  String get waveSpectroDb => 'Spectrogram parameters (window & dB)';

  @override
  String get waveSpectroDbAuto => 'Auto';

  @override
  String get waveSpectroDbButtonAuto => 'dB Auto';

  @override
  String get waveSpectroDbCapture => 'Use current';

  @override
  String get waveSpectroDbCaptureTip =>
      'Seed manual bounds from the visible spectrogram auto range';

  @override
  String get waveSpectroDbChannelCustom => 'Solo';

  @override
  String get waveSpectroDbChannelGlobal => 'Global';

  @override
  String waveSpectroDbCustomCount({required Object n}) {
    return '$n per-channel overrides';
  }

  @override
  String get waveSpectroDbFollowGlobal => 'Follow global';

  @override
  String get waveSpectroDbGlobalHint =>
      'Global Auto and Manual are mutually exclusive and apply to channels without a solo override.';

  @override
  String get waveSpectroDbManageSolo => 'Manage';

  @override
  String get waveSpectroDbManual => 'Manual';

  @override
  String get waveSpectroDbMax => 'Max';

  @override
  String get waveSpectroDbMin => 'Min';

  @override
  String get waveSpectroDbOffscreen => 'Hidden';

  @override
  String waveSpectroDbRange({required Object max, required Object min}) {
    return '$min–$max dB';
  }

  @override
  String get waveSpectroDbRef => 'dB re 1 count²/Hz';

  @override
  String get waveSpectroDbResetChannels => 'Reset all';

  @override
  String get waveSpectroDbShort => 'dB range';

  @override
  String get waveSpectroDbSolo => 'Per-channel';

  @override
  String get waveSpectroDbSoloAuto => 'Solo Auto';

  @override
  String get waveSpectroDbSoloBadge => 'Solo';

  @override
  String get waveSpectroDbSoloEmpty =>
      'No spectrogram channels are currently shown.';

  @override
  String get waveSpectroDbSoloHint =>
      'Per-channel settings override Global (window size & dB) and display a badge beside the channel.';

  @override
  String get waveSpectroDbSoloManual => 'Solo Manual';

  @override
  String get waveSpectroDbTip =>
      'Adjust spectrogram STFT window length (default 5s) and dB color scale, globally or per channel';

  @override
  String get waveSpectroWindow => 'Window size';

  @override
  String waveStaleBanner({required Object age}) {
    return 'Data interrupted: showing data from $age ago';
  }

  @override
  String get waveStatusAnomaly => 'Anomaly (QC)';

  @override
  String get waveStatusDescAnomaly =>
      'Dead/flat, clipped, or severe baseline drift; excluded from picking, location, and magnitudes';

  @override
  String get waveStatusDescIncompleteData =>
      'Waveform has gaps, interruptions, or pending segments in view';

  @override
  String get waveStatusDescLowSampleRate =>
      'Sample rate below 20 Hz; AI picking unavailable (manual/observation only)';

  @override
  String get waveStatusDescMissingChannels =>
      'Incomplete 3-component triplet (missing Z or horizontals)';

  @override
  String get waveStatusDescMissingResponse =>
      'No valid instrument response or epoch out of range; cannot deconvolve or compute magnitudes';

  @override
  String get waveStatusDescNoData =>
      'No waveform samples in current view (awaiting stream, empty, or read failed)';

  @override
  String get waveStatusDescNoLocation =>
      'Station coordinates missing; cannot locate or plot on map';

  @override
  String get waveStatusDescReady =>
      'All checks passed; ready for picking, location, magnitudes, and intensity analysis';

  @override
  String get waveStatusDescTeleseismic =>
      'A distant large earthquake\'s long-period waves swing the baseline; the instrument is healthy and stays in picking, location, and magnitudes';

  @override
  String get waveStatusDescVerticalOnly =>
      'The station lists a vertical component alone, so nothing is missing; its P serves location and the teleseismic magnitudes';

  @override
  String get waveStatusIncompleteData => 'Incomplete data';

  @override
  String waveStatusLine({required Object detail, required Object status}) {
    return '$status: $detail';
  }

  @override
  String get waveStatusLowSampleRate => 'Low sample rate';

  @override
  String get waveStatusMissingChannels => 'Missing components';

  @override
  String get waveStatusMissingResponse => 'Missing response';

  @override
  String get waveStatusNoData => 'No data';

  @override
  String get waveStatusNoLocation => 'Missing location';

  @override
  String waveStatusNote({required Object note, required Object status}) {
    return '$status ($note)';
  }

  @override
  String get waveStatusReady => 'Ready';

  @override
  String get waveStatusSubGaps => 'Waveform gaps';

  @override
  String get waveStatusTeleseismic => 'Teleseismic';

  @override
  String get waveStatusVerticalOnly => 'Vertical only';

  @override
  String get waveToolbar => 'Wave toolbar';

  @override
  String get waveToolbarChannels => 'Channels';

  @override
  String get waveToolbarFilter => 'Filter';

  @override
  String get waveToolbarMore => 'More tools';

  @override
  String get waveToolbarPickTools => 'Pick tools';

  @override
  String get waveToolbarViewScope => 'Applies to';

  @override
  String get waveView => 'View';

  @override
  String get waveViewApplyAll => 'Apply view to all channels';

  @override
  String get waveViewMixed => 'Mixed view modes; tap W/S/G/O to unify';

  @override
  String get waveViewNeedRows => 'No wave rows loaded';

  @override
  String get waveViewScopeAll => 'All';

  @override
  String get waveViewScopeAllTip =>
      'W/S/G/O applies to all channels; tap a row label or here to target a single channel';

  @override
  String waveViewScopeSelected({required Object n}) {
    return '$n sel';
  }

  @override
  String get waveViewScopeSelectedTip =>
      'W/S/G/O applies only to selected channel(s); tap to clear selection and apply to all';

  @override
  String get waveWaiting => 'Waiting for data…';

  @override
  String get waveWeight => 'Weight';

  @override
  String waveWithKey({required Object key, required Object label}) {
    return '$label ($key)';
  }

  @override
  String get waveZoomIn => 'Half the time span';

  @override
  String get waveZoomOut => 'Twice the time span';

  @override
  String get wavesArchiveEmpty => 'No data';

  @override
  String get wavesArchiveLoading => 'Loading…';

  @override
  String get wavesArmTip =>
      'The next tap on a row places this phase (tap this button again to cancel)';

  @override
  String get wavesBackToLive => 'Back to live';

  @override
  String get wavesEmpty =>
      'Tap a component under Stations on the left, or a station on the map, to add waveforms.';

  @override
  String get wavesFailed => 'Failed';

  @override
  String get wavesLive => 'Live';

  @override
  String xyBaz({required Object deg}) {
    return 'BAZ $deg°';
  }

  @override
  String get xyEnd => 'end';

  @override
  String xyEventBearing({required Object deg, required Object km}) {
    return 'event BAZ $deg° · Δ $km km';
  }

  @override
  String xyMissing({required Object channels}) {
    return 'Missing components: $channels';
  }

  @override
  String get xyNoSamples => 'Not enough samples';

  @override
  String xyPeak({required Object db, required Object freq}) {
    return 'Peak $freq Hz · $db dB';
  }

  @override
  String xyReadoutReference({required Object db, required Object name}) {
    return '$name $db dB';
  }

  @override
  String xyReadoutSpectra({
    required Object db,
    required Object freq,
    required Object period,
  }) {
    return '$freq Hz ($period s)  $db dB';
  }

  @override
  String get xyResponseMissing =>
      'counts: no instrument response, so no NLNM/NHNM';

  @override
  String get xyResponseOutOfRange =>
      'counts: no instrument response covers this window, so no NLNM/NHNM';

  @override
  String get xyResponseRemoved => 'response removed';

  @override
  String get xyResponseUnsupported =>
      'counts: the instrument response gives no acceleration, so no NLNM/NHNM';

  @override
  String get xyStart => 'start';

  @override
  String xyWelch({
    required Object overlap,
    required Object seconds,
    required Object segments,
  }) {
    return 'Welch, Hann $seconds s × $segments, $overlap% overlap';
  }
}
