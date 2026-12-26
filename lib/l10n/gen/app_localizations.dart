// coverage:ignore-file
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('ko'),
    Locale('zh'),
    Locale('zh', 'TW'),
  ];

  /// a11y.back (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get a11yBack;

  /// a11y.clear_search
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get a11yClearSearch;

  /// a11y.crosshair (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Crosshair at {time}'**
  String a11yCrosshair({required Object time});

  /// a11y.event_marker (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Earthquake {magnitude}, {time}'**
  String a11yEventMarker({required Object magnitude, required Object time});

  /// a11y.map_zoom_in (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Zoom the map in'**
  String get a11yMapZoomIn;

  /// a11y.map_zoom_out (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Zoom the map out'**
  String get a11yMapZoomOut;

  /// a11y.more (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get a11yMore;

  /// a11y.panel_tabs (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Panel tabs'**
  String get a11yPanelTabs;

  /// a11y.pick_marker (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'{phase} pick at {station}, {time}'**
  String a11yPickMarker({
    required Object phase,
    required Object station,
    required Object time,
  });

  /// a11y.plot (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'{channel}: {kind}'**
  String a11yPlot({required Object channel, required Object kind});

  /// a11y.row_label (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'{channel}, {status}'**
  String a11yRowLabel({required Object channel, required Object status});

  /// a11y.station_marker (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Station {station}, {status}'**
  String a11yStationMarker({required Object station, required Object status});

  /// a11y.unread (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'{n} unread'**
  String a11yUnread({required Object n});

  /// about.version
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get aboutVersion;

  /// action.close
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// action.connect
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get actionConnect;

  /// action.disconnect
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get actionDisconnect;

  /// action.done
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get actionDone;

  /// action.next
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get actionNext;

  /// action.quit
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get actionQuit;

  /// action.restart
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get actionRestart;

  /// action.settings
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get actionSettings;

  /// analysis.acc
  ///
  /// In en, this message translates to:
  /// **'Acceleration'**
  String get analysisAcc;

  /// analysis.arias_intensity
  ///
  /// In en, this message translates to:
  /// **'Arias Intensity (Iₐ)'**
  String get analysisAriasIntensity;

  /// analysis.available_epochs
  ///
  /// In en, this message translates to:
  /// **'Available epochs in DB'**
  String get analysisAvailableEpochs;

  /// analysis.axis_arias_percent
  ///
  /// In en, this message translates to:
  /// **'Arias intensity (%)'**
  String get analysisAxisAriasPercent;

  /// analysis.axis_fourier_amplitude
  ///
  /// In en, this message translates to:
  /// **'Fourier amplitude'**
  String get analysisAxisFourierAmplitude;

  /// analysis.axis_jma_intensity
  ///
  /// In en, this message translates to:
  /// **'JMA intensity'**
  String get analysisAxisJmaIntensity;

  /// analysis.badge_1comp
  ///
  /// In en, this message translates to:
  /// **'1-Component'**
  String get analysisBadge1comp;

  /// analysis.badge_3comp
  ///
  /// In en, this message translates to:
  /// **'3-Component'**
  String get analysisBadge3comp;

  /// analysis.bracketed_duration
  ///
  /// In en, this message translates to:
  /// **'Bracketed Duration'**
  String get analysisBracketedDuration;

  /// analysis.cal_auto
  ///
  /// In en, this message translates to:
  /// **'Auto Deconvolution (DB / FDSN)'**
  String get analysisCalAuto;

  /// analysis.cal_gdms
  ///
  /// In en, this message translates to:
  /// **'GDMS Pre-calibrated (10⁴ counts/gal)'**
  String get analysisCalGdms;

  /// analysis.calibration_mode
  ///
  /// In en, this message translates to:
  /// **'Calibration mode'**
  String get analysisCalibrationMode;

  /// analysis.col_standard
  ///
  /// In en, this message translates to:
  /// **'Standard / Metric'**
  String get analysisColStandard;

  /// analysis.col_vector
  ///
  /// In en, this message translates to:
  /// **'3D Vector'**
  String get analysisColVector;

  /// analysis.computing
  ///
  /// In en, this message translates to:
  /// **'Removing instrument response & computing intensities…'**
  String get analysisComputing;

  /// analysis.deconv_params
  ///
  /// In en, this message translates to:
  /// **'pre_filt = [{preFilt}] Hz · water_level = {waterLevel} dB'**
  String analysisDeconvParams({
    required Object preFilt,
    required Object waterLevel,
  });

  /// analysis.disp
  ///
  /// In en, this message translates to:
  /// **'Displacement'**
  String get analysisDisp;

  /// analysis.dominant_freq
  ///
  /// In en, this message translates to:
  /// **'Dominant Frequency'**
  String get analysisDominantFreq;

  /// analysis.drop_no_response (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'None of these files is an instrument response file (SEED RESP, SeisComP XML, StationXML)'**
  String get analysisDropNoResponse;

  /// analysis.drop_release
  ///
  /// In en, this message translates to:
  /// **'Release to add the response files, then choose to use them for now or save them'**
  String get analysisDropRelease;

  /// analysis.duration_table_title
  ///
  /// In en, this message translates to:
  /// **'Intensity Tier Durations (CWA / JMA)'**
  String get analysisDurationTableTitle;

  /// analysis.eng_table_title
  ///
  /// In en, this message translates to:
  /// **'Engineering Ground-Motion Metrics'**
  String get analysisEngTableTitle;

  /// analysis.fourier_title
  ///
  /// In en, this message translates to:
  /// **'Fourier Amplitude Spectrum'**
  String get analysisFourierTitle;

  /// analysis.gm_table_title
  ///
  /// In en, this message translates to:
  /// **'Ground-Motion Maxima Comparison'**
  String get analysisGmTableTitle;

  /// analysis.horizontal
  ///
  /// In en, this message translates to:
  /// **'Horizontal'**
  String get analysisHorizontal;

  /// analysis.husid_title
  ///
  /// In en, this message translates to:
  /// **'Husid Normalized Energy (Arias)'**
  String get analysisHusidTitle;

  /// analysis.hvsr_need_3comp
  ///
  /// In en, this message translates to:
  /// **'Requires 3 components for H/V'**
  String get analysisHvsrNeed3comp;

  /// analysis.hvsr_title
  ///
  /// In en, this message translates to:
  /// **'H/V Spectral Ratio (HVSR)'**
  String get analysisHvsrTitle;

  /// analysis.jma_rt_title
  ///
  /// In en, this message translates to:
  /// **'JMA Realtime Intensity (reference)'**
  String get analysisJmaRtTitle;

  /// analysis.lpgm_class
  ///
  /// In en, this message translates to:
  /// **'Class {n}'**
  String analysisLpgmClass({required Object n});

  /// analysis.meta_damping
  ///
  /// In en, this message translates to:
  /// **'Damping h = {h}'**
  String analysisMetaDamping({required Object h});

  /// analysis.meta_window
  ///
  /// In en, this message translates to:
  /// **'Window {start}–{end} ({dur} s)'**
  String analysisMetaWindow({
    required Object dur,
    required Object end,
    required Object start,
  });

  /// analysis.missing_resp_desc
  ///
  /// In en, this message translates to:
  /// **'No valid instrument response covers this channel at the waveform timestamp. Analysis was skipped to avoid invalid intensities and physical units.'**
  String get analysisMissingRespDesc;

  /// analysis.missing_resp_drop_hint (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Drag response files onto this page, or import SEED RESP, SeisComP XML or StationXML files or folders in Instrument responses; the analysis runs again after the import.'**
  String get analysisMissingRespDropHint;

  /// analysis.missing_resp_gdms_hint
  ///
  /// In en, this message translates to:
  /// **'If this waveform is already GDMS pre-calibrated (10⁴ counts/gal), switch to GDMS mode in the toolbar.'**
  String get analysisMissingRespGdmsHint;

  /// analysis.missing_resp_title
  ///
  /// In en, this message translates to:
  /// **'Instrument response required'**
  String get analysisMissingRespTitle;

  /// analysis.out_of_range_title
  ///
  /// In en, this message translates to:
  /// **'Instrument response epoch out of range'**
  String get analysisOutOfRangeTitle;

  /// analysis.parzen_smoothing
  ///
  /// In en, this message translates to:
  /// **'0.4 Hz Parzen smoothing'**
  String get analysisParzenSmoothing;

  /// analysis.pga_series_title
  ///
  /// In en, this message translates to:
  /// **'PGA (3D vector) · CWA PGA tiers'**
  String get analysisPgaSeriesTitle;

  /// analysis.pga_single_axis
  ///
  /// In en, this message translates to:
  /// **'Single-axis PGA {pga} gal'**
  String analysisPgaSingleAxis({required Object pga});

  /// analysis.pgv_note_under_80
  ///
  /// In en, this message translates to:
  /// **'PGA < 80 gal: CWA tier uses PGA'**
  String get analysisPgvNoteUnder80;

  /// analysis.pgv_series_title
  ///
  /// In en, this message translates to:
  /// **'PGV (3D vector) · CWA PGV tiers (PGA ≥ 80 gal)'**
  String get analysisPgvSeriesTitle;

  /// analysis.rate_too_low
  ///
  /// In en, this message translates to:
  /// **'Rate too low'**
  String get analysisRateTooLow;

  /// analysis.resp_col_axis
  ///
  /// In en, this message translates to:
  /// **'Axis'**
  String get analysisRespColAxis;

  /// analysis.resp_col_epoch
  ///
  /// In en, this message translates to:
  /// **'Valid Epoch Range'**
  String get analysisRespColEpoch;

  /// analysis.resp_col_file
  ///
  /// In en, this message translates to:
  /// **'Response File'**
  String get analysisRespColFile;

  /// analysis.resp_col_sensitivity
  ///
  /// In en, this message translates to:
  /// **'Sensitivity'**
  String get analysisRespColSensitivity;

  /// analysis.resp_col_status
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get analysisRespColStatus;

  /// analysis.resp_col_units
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get analysisRespColUnits;

  /// analysis.resp_file_stages
  ///
  /// In en, this message translates to:
  /// **'{file} ({format}, {n} stages)'**
  String analysisRespFileStages({
    required Object file,
    required Object format,
    required Object n,
  });

  /// analysis.resp_table_title
  ///
  /// In en, this message translates to:
  /// **'Instrument Response Deconvolution Audit'**
  String get analysisRespTableTitle;

  /// analysis.response_spectra_heading
  ///
  /// In en, this message translates to:
  /// **'Response Spectra (0.05–20 s)'**
  String get analysisResponseSpectraHeading;

  /// analysis.rms_acc
  ///
  /// In en, this message translates to:
  /// **'RMS Acceleration (D₅₋₉₅)'**
  String get analysisRmsAcc;

  /// analysis.sa_title
  ///
  /// In en, this message translates to:
  /// **'Pseudo-Acceleration Response Spectrum (Sa)'**
  String get analysisSaTitle;

  /// analysis.sample_count
  ///
  /// In en, this message translates to:
  /// **'{n} samples'**
  String analysisSampleCount({required Object n});

  /// analysis.scale_csis
  ///
  /// In en, this message translates to:
  /// **'China CSIS'**
  String get analysisScaleCsis;

  /// analysis.scale_cwa
  ///
  /// In en, this message translates to:
  /// **'Taiwan CWA 2020'**
  String get analysisScaleCwa;

  /// analysis.scale_cwa_old
  ///
  /// In en, this message translates to:
  /// **'CWA pre-2020'**
  String get analysisScaleCwaOld;

  /// analysis.scale_jma
  ///
  /// In en, this message translates to:
  /// **'Japan JMA'**
  String get analysisScaleJma;

  /// analysis.scale_lpgm
  ///
  /// In en, this message translates to:
  /// **'Japan LPGM'**
  String get analysisScaleLpgm;

  /// analysis.scale_mmi
  ///
  /// In en, this message translates to:
  /// **'USGS MMI'**
  String get analysisScaleMmi;

  /// analysis.share_btn
  ///
  /// In en, this message translates to:
  /// **'Share Image'**
  String get analysisShareBtn;

  /// analysis.share_copied
  ///
  /// In en, this message translates to:
  /// **'Copied 2400×1760 detailed analysis PNG to clipboard.'**
  String get analysisShareCopied;

  /// analysis.share_title
  ///
  /// In en, this message translates to:
  /// **'Detailed Ground-Motion & Intensity Report'**
  String get analysisShareTitle;

  /// analysis.share_watermark
  ///
  /// In en, this message translates to:
  /// **'QuakeNeko Ground-Motion & Intensity Report'**
  String get analysisShareWatermark;

  /// analysis.status_calibrated
  ///
  /// In en, this message translates to:
  /// **'Instrument response removed'**
  String get analysisStatusCalibrated;

  /// analysis.status_uncalibrated (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'No valid response epoch applied (import RESP / SeisComP XML / StationXML)'**
  String get analysisStatusUncalibrated;

  /// analysis.sv_title
  ///
  /// In en, this message translates to:
  /// **'Relative Velocity Response Spectrum (Sv)'**
  String get analysisSvTitle;

  /// analysis.tab_husid
  ///
  /// In en, this message translates to:
  /// **'Arias / Husid'**
  String get analysisTabHusid;

  /// analysis.tab_hvsr
  ///
  /// In en, this message translates to:
  /// **'HVSR'**
  String get analysisTabHvsr;

  /// analysis.tab_lpgm
  ///
  /// In en, this message translates to:
  /// **'LPGM'**
  String get analysisTabLpgm;

  /// analysis.vel
  ///
  /// In en, this message translates to:
  /// **'Velocity'**
  String get analysisVel;

  /// analysis.waveform_time
  ///
  /// In en, this message translates to:
  /// **'Waveform span'**
  String get analysisWaveformTime;

  /// analysis.window_full
  ///
  /// In en, this message translates to:
  /// **'Full buffer'**
  String get analysisWindowFull;

  /// analysis.window_title
  ///
  /// In en, this message translates to:
  /// **'Ground-Motion Analysis'**
  String get analysisWindowTitle;

  /// analysis.window_viewport
  ///
  /// In en, this message translates to:
  /// **'Current view'**
  String get analysisWindowViewport;

  /// app.name (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'QuakeNeko Pocket'**
  String get appName;

  /// arm.cancel (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Cancel placing {phase}'**
  String armCancel({required Object phase});

  /// arm.hint (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Tap a trace to place {phase}; hold to read the time first, release to place it'**
  String armHint({required Object phase});

  /// arm.release (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Release to place {phase}'**
  String armRelease({required Object phase});

  /// axis.east_counts
  ///
  /// In en, this message translates to:
  /// **'East (counts)'**
  String get axisEastCounts;

  /// axis.frequency_hz
  ///
  /// In en, this message translates to:
  /// **'Frequency (Hz)'**
  String get axisFrequencyHz;

  /// axis.h1_counts
  ///
  /// In en, this message translates to:
  /// **'Horizontal 1 (counts)'**
  String get axisH1Counts;

  /// axis.h2_counts
  ///
  /// In en, this message translates to:
  /// **'Horizontal 2 (counts)'**
  String get axisH2Counts;

  /// axis.north_counts
  ///
  /// In en, this message translates to:
  /// **'North (counts)'**
  String get axisNorthCounts;

  /// axis.period_s
  ///
  /// In en, this message translates to:
  /// **'Period (s)'**
  String get axisPeriodS;

  /// axis.psd_acceleration
  ///
  /// In en, this message translates to:
  /// **'PSD (dB re 1 (m/s²)²/Hz)'**
  String get axisPsdAcceleration;

  /// axis.psd_counts
  ///
  /// In en, this message translates to:
  /// **'PSD (dB re 1 count²/Hz)'**
  String get axisPsdCounts;

  /// background.blocked (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Notifications are turned off for QuakeNeko or for background monitoring, so the monitor stops once you leave the app. Allow them here, or in the system settings.'**
  String get backgroundBlocked;

  /// background.channel (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Background monitoring'**
  String get backgroundChannel;

  /// background.denied (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Background monitoring has to show a notification, and the system did not allow it, so it is still off. Allow notifications here, or in the system settings if you turned them down before.'**
  String get backgroundDenied;

  /// background.ios_note (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'iOS does not let an app keep monitoring in the background: the auto monitor stops, and sends no alerts, once you leave the app or lock the screen.'**
  String get backgroundIosNote;

  /// background.keep (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Keep monitoring in the background'**
  String get backgroundKeep;

  /// background.keep_tip (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Goes on receiving data and locating earthquakes after you leave the app or lock the screen. It uses more battery and mobile data, and a notification stays visible while the monitor runs; you can stop it from there.'**
  String get backgroundKeepTip;

  /// background.monitor_note (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'The auto monitor runs only while the app is open. It stops, and sends no alerts, in the background or with the screen locked.'**
  String get backgroundMonitorNote;

  /// background.monitor_note_kept (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'The auto monitor goes on in the background and with the screen locked. Swiping the app out of the recent apps ends it.'**
  String get backgroundMonitorNoteKept;

  /// background.notice_error (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'The auto monitor has an error'**
  String get backgroundNoticeError;

  /// background.notice_error_body (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Open the app to see the log.'**
  String get backgroundNoticeErrorBody;

  /// background.notice_no_data (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Too few stations to locate an earthquake'**
  String get backgroundNoticeNoData;

  /// background.notice_offline (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'No connection to the stations'**
  String get backgroundNoticeOffline;

  /// background.notice_offline_body (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'No earthquake can be detected until the data comes in again.'**
  String get backgroundNoticeOfflineBody;

  /// background.notice_running (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Auto monitor is running'**
  String get backgroundNoticeRunning;

  /// background.refused (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'The system refused to let QuakeNeko run in the background, so the monitor stops once you leave the app.'**
  String get backgroundRefused;

  /// background.restricted (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'The system restricts the battery use of QuakeNeko, so the monitor stops once you leave the app. Change it in the system settings, under Battery of this app.'**
  String get backgroundRestricted;

  /// background.stations (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'{live} of {total} stations send live data'**
  String backgroundStations({required Object live, required Object total});

  /// background.stop (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Stop monitoring'**
  String get backgroundStop;

  /// backup.applied
  ///
  /// In en, this message translates to:
  /// **'Sections imported: {n}'**
  String backupApplied({required Object n});

  /// backup.applied_counts
  ///
  /// In en, this message translates to:
  /// **'{section}: +{added} ~{changed} −{removed}'**
  String backupAppliedCounts({
    required Object added,
    required Object changed,
    required Object removed,
    required Object section,
  });

  /// backup.apply
  ///
  /// In en, this message translates to:
  /// **'Apply ({n})'**
  String backupApply({required Object n});

  /// backup.cancel
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get backupCancel;

  /// backup.changes_for
  ///
  /// In en, this message translates to:
  /// **'Changes shown for {mode}'**
  String backupChangesFor({required Object mode});

  /// backup.expired
  ///
  /// In en, this message translates to:
  /// **'The preview has expired. Import the file again.'**
  String get backupExpired;

  /// backup.export
  ///
  /// In en, this message translates to:
  /// **'Export…'**
  String get backupExport;

  /// backup.export_hint
  ///
  /// In en, this message translates to:
  /// **'Saves the ticked sections to a .json.gz file. Window positions and instrument responses are left out unless you tick them.'**
  String get backupExportHint;

  /// backup.export_title
  ///
  /// In en, this message translates to:
  /// **'Export settings'**
  String get backupExportTitle;

  /// backup.exported
  ///
  /// In en, this message translates to:
  /// **'Saved to {path} ({size})'**
  String backupExported({required Object path, required Object size});

  /// backup.failed
  ///
  /// In en, this message translates to:
  /// **'Backup failed: {detail}'**
  String backupFailed({required Object detail});

  /// backup.file_meta
  ///
  /// In en, this message translates to:
  /// **'Saved by QuakeNeko {version} · {created}'**
  String backupFileMeta({required Object created, required Object version});

  /// backup.import
  ///
  /// In en, this message translates to:
  /// **'Import…'**
  String get backupImport;

  /// backup.import_hint
  ///
  /// In en, this message translates to:
  /// **'Opens a settings file and shows what it would change. Nothing changes until you apply.'**
  String get backupImportHint;

  /// backup.import_title
  ///
  /// In en, this message translates to:
  /// **'Import settings'**
  String get backupImportTitle;

  /// backup.include_downloaded
  ///
  /// In en, this message translates to:
  /// **'Include downloaded responses'**
  String get backupIncludeDownloaded;

  /// backup.include_downloaded_count
  ///
  /// In en, this message translates to:
  /// **'{items} epochs · {size}'**
  String backupIncludeDownloadedCount({
    required Object items,
    required Object size,
  });

  /// backup.loading
  ///
  /// In en, this message translates to:
  /// **'Reading the settings…'**
  String get backupLoading;

  /// backup.mode
  ///
  /// In en, this message translates to:
  /// **'Import mode'**
  String get backupMode;

  /// backup.mode_merge
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get backupModeMerge;

  /// backup.mode_overwrite
  ///
  /// In en, this message translates to:
  /// **'Overwrite'**
  String get backupModeOverwrite;

  /// backup.mode_skip
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get backupModeSkip;

  /// backup.no_change
  ///
  /// In en, this message translates to:
  /// **'No change'**
  String get backupNoChange;

  /// backup.problem.applies_on_restart
  ///
  /// In en, this message translates to:
  /// **'Takes effect after a restart'**
  String get backupProblemAppliesOnRestart;

  /// backup.problem.corrupt_gzip
  ///
  /// In en, this message translates to:
  /// **'The compressed file is damaged'**
  String get backupProblemCorruptGzip;

  /// backup.problem.dropped_reference
  ///
  /// In en, this message translates to:
  /// **'A reference will be dropped'**
  String get backupProblemDroppedReference;

  /// backup.problem.duplicate_key
  ///
  /// In en, this message translates to:
  /// **'Duplicate entry'**
  String get backupProblemDuplicateKey;

  /// backup.problem.invalid_json
  ///
  /// In en, this message translates to:
  /// **'The file is not valid JSON'**
  String get backupProblemInvalidJson;

  /// backup.problem.invalid_section
  ///
  /// In en, this message translates to:
  /// **'The section is malformed'**
  String get backupProblemInvalidSection;

  /// backup.problem.invalid_value
  ///
  /// In en, this message translates to:
  /// **'Invalid value'**
  String get backupProblemInvalidValue;

  /// backup.problem.missing_field
  ///
  /// In en, this message translates to:
  /// **'A required field is missing'**
  String get backupProblemMissingField;

  /// backup.problem.newer_schema
  ///
  /// In en, this message translates to:
  /// **'Saved by a newer QuakeNeko'**
  String get backupProblemNewerSchema;

  /// backup.problem.not_an_archive
  ///
  /// In en, this message translates to:
  /// **'Not a QuakeNeko settings file'**
  String get backupProblemNotAnArchive;

  /// backup.problem.not_gzip_or_json
  ///
  /// In en, this message translates to:
  /// **'Not a gzip or JSON file'**
  String get backupProblemNotGzipOrJson;

  /// backup.problem.too_large
  ///
  /// In en, this message translates to:
  /// **'The file is too large'**
  String get backupProblemTooLarge;

  /// backup.problem.unknown_section
  ///
  /// In en, this message translates to:
  /// **'Not known to this version'**
  String get backupProblemUnknownSection;

  /// backup.problem.unsupported_version
  ///
  /// In en, this message translates to:
  /// **'Saved in a format this version cannot read'**
  String get backupProblemUnsupportedVersion;

  /// backup.read_only
  ///
  /// In en, this message translates to:
  /// **'Saved by a newer QuakeNeko; it cannot be exported'**
  String get backupReadOnly;

  /// backup.redacted
  ///
  /// In en, this message translates to:
  /// **'Sign-in details were removed from the URLs of: {ids}'**
  String backupRedacted({required Object ids});

  /// backup.restart_needed
  ///
  /// In en, this message translates to:
  /// **'Some imported settings take effect after a restart.'**
  String get backupRestartNeeded;

  /// backup.section.channel_prefs
  ///
  /// In en, this message translates to:
  /// **'Per-channel display'**
  String get backupSectionChannelPrefs;

  /// backup.section.display
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get backupSectionDisplay;

  /// backup.section.general
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get backupSectionGeneral;

  /// backup.section.keybindings
  ///
  /// In en, this message translates to:
  /// **'Keyboard shortcuts'**
  String get backupSectionKeybindings;

  /// backup.section.locate
  ///
  /// In en, this message translates to:
  /// **'Picking & location'**
  String get backupSectionLocate;

  /// backup.section.map
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get backupSectionMap;

  /// backup.section.monitor
  ///
  /// In en, this message translates to:
  /// **'Auto monitor'**
  String get backupSectionMonitor;

  /// backup.section.responses
  ///
  /// In en, this message translates to:
  /// **'Instrument responses'**
  String get backupSectionResponses;

  /// backup.section.sources
  ///
  /// In en, this message translates to:
  /// **'Data sources'**
  String get backupSectionSources;

  /// backup.section.stations
  ///
  /// In en, this message translates to:
  /// **'Station choices'**
  String get backupSectionStations;

  /// backup.section.subscriptions
  ///
  /// In en, this message translates to:
  /// **'Subscribed channels'**
  String get backupSectionSubscriptions;

  /// backup.section.time
  ///
  /// In en, this message translates to:
  /// **'Time server'**
  String get backupSectionTime;

  /// backup.section.window
  ///
  /// In en, this message translates to:
  /// **'Window positions'**
  String get backupSectionWindow;

  /// backup.section.workspace
  ///
  /// In en, this message translates to:
  /// **'Main window layout'**
  String get backupSectionWorkspace;

  /// backup.summary.channel_prefs_one
  ///
  /// In en, this message translates to:
  /// **'{count} channel'**
  String backupSummaryChannelPrefsOne({required Object count});

  /// backup.summary.channel_prefs_other
  ///
  /// In en, this message translates to:
  /// **'{count} channels'**
  String backupSummaryChannelPrefsOther({required Object count});

  /// backup.summary.display
  ///
  /// In en, this message translates to:
  /// **'{density} density, picks: {picks}, {palette} palette, {window} s spectrogram window'**
  String backupSummaryDisplay({
    required Object density,
    required Object palette,
    required Object picks,
    required Object window,
  });

  /// backup.summary.empty
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get backupSummaryEmpty;

  /// backup.summary.general
  ///
  /// In en, this message translates to:
  /// **'{locale}, {timezone}, {theme} theme'**
  String backupSummaryGeneral({
    required Object locale,
    required Object theme,
    required Object timezone,
  });

  /// backup.summary.keybindings_one
  ///
  /// In en, this message translates to:
  /// **'{count} shortcut changed'**
  String backupSummaryKeybindingsOne({required Object count});

  /// backup.summary.keybindings_other
  ///
  /// In en, this message translates to:
  /// **'{count} shortcuts changed'**
  String backupSummaryKeybindingsOther({required Object count});

  /// backup.summary.locate
  ///
  /// In en, this message translates to:
  /// **'{model}, {terms}'**
  String backupSummaryLocate({required Object model, required Object terms});

  /// backup.summary.map
  ///
  /// In en, this message translates to:
  /// **'{base_} base map'**
  String backupSummaryMap({required Object base_});

  /// backup.summary.monitor
  ///
  /// In en, this message translates to:
  /// **'Every {step} s over {window} s, alert at M{magnitude}'**
  String backupSummaryMonitor({
    required Object magnitude,
    required Object step,
    required Object window,
  });

  /// backup.summary.newer_schema
  ///
  /// In en, this message translates to:
  /// **'Saved by a newer QuakeNeko (schema {schema})'**
  String backupSummaryNewerSchema({required Object schema});

  /// backup.summary.ntp_built_in
  ///
  /// In en, this message translates to:
  /// **'Built-in NTP server'**
  String get backupSummaryNtpBuiltIn;

  /// backup.summary.ntp_server
  ///
  /// In en, this message translates to:
  /// **'NTP server {host}'**
  String backupSummaryNtpServer({required Object host});

  /// backup.summary.responses_one
  ///
  /// In en, this message translates to:
  /// **'{count} response epoch ({imported} imported, {downloaded} downloaded), stations: {stations}'**
  String backupSummaryResponsesOne({
    required Object count,
    required Object downloaded,
    required Object imported,
    required Object stations,
  });

  /// backup.summary.responses_other
  ///
  /// In en, this message translates to:
  /// **'{count} response epochs ({imported} imported, {downloaded} downloaded), stations: {stations}'**
  String backupSummaryResponsesOther({
    required Object count,
    required Object downloaded,
    required Object imported,
    required Object stations,
  });

  /// backup.summary.separator
  ///
  /// In en, this message translates to:
  /// **', '**
  String get backupSummarySeparator;

  /// backup.summary.sources_one
  ///
  /// In en, this message translates to:
  /// **'{count} source: {names}'**
  String backupSummarySourcesOne({
    required Object count,
    required Object names,
  });

  /// backup.summary.sources_other
  ///
  /// In en, this message translates to:
  /// **'{count} sources: {names}'**
  String backupSummarySourcesOther({
    required Object count,
    required Object names,
  });

  /// backup.summary.station_terms_off
  ///
  /// In en, this message translates to:
  /// **'station terms off'**
  String get backupSummaryStationTermsOff;

  /// backup.summary.station_terms_on
  ///
  /// In en, this message translates to:
  /// **'station terms on'**
  String get backupSummaryStationTermsOn;

  /// backup.summary.stations_one
  ///
  /// In en, this message translates to:
  /// **'{count} history station, {picker} picker'**
  String backupSummaryStationsOne({
    required Object count,
    required Object picker,
  });

  /// backup.summary.stations_other
  ///
  /// In en, this message translates to:
  /// **'{count} history stations, {picker} picker'**
  String backupSummaryStationsOther({
    required Object count,
    required Object picker,
  });

  /// backup.summary.subscriptions
  ///
  /// In en, this message translates to:
  /// **'Channels: {pinned} pinned, {unpinned} unpinned'**
  String backupSummarySubscriptions({
    required Object pinned,
    required Object unpinned,
  });

  /// backup.summary.window_one
  ///
  /// In en, this message translates to:
  /// **'{count} window'**
  String backupSummaryWindowOne({required Object count});

  /// backup.summary.window_other
  ///
  /// In en, this message translates to:
  /// **'{count} windows'**
  String backupSummaryWindowOther({required Object count});

  /// backup.summary.workspace_one
  ///
  /// In en, this message translates to:
  /// **'{count} channel row'**
  String backupSummaryWorkspaceOne({required Object count});

  /// backup.summary.workspace_other
  ///
  /// In en, this message translates to:
  /// **'{count} channel rows'**
  String backupSummaryWorkspaceOther({required Object count});

  /// backup.why_error
  ///
  /// In en, this message translates to:
  /// **'Cannot be imported: {reason}'**
  String backupWhyError({required Object reason});

  /// backup.why_unknown
  ///
  /// In en, this message translates to:
  /// **'Not known to this version; it will be ignored'**
  String get backupWhyUnknown;

  /// catalog.depth
  ///
  /// In en, this message translates to:
  /// **'Depth {km} km'**
  String catalogDepth({required Object km});

  /// catalog.fetch_failed
  ///
  /// In en, this message translates to:
  /// **'Could not update the catalogue: {text}'**
  String catalogFetchFailed({required Object text});

  /// catalog.loading
  ///
  /// In en, this message translates to:
  /// **'Loading the catalogue…'**
  String get catalogLoading;

  /// catalog.none
  ///
  /// In en, this message translates to:
  /// **'No M3+ earthquakes in the last 7 days'**
  String get catalogNone;

  /// catalog.refresh
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get catalogRefresh;

  /// catalog.retry
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get catalogRetry;

  /// catalog.source
  ///
  /// In en, this message translates to:
  /// **'USGS · Taiwan region · 7 days · M≥3'**
  String get catalogSource;

  /// catalog.updated_at
  ///
  /// In en, this message translates to:
  /// **'Updated {time}'**
  String catalogUpdatedAt({required Object time});

  /// cd.buffer_span
  ///
  /// In en, this message translates to:
  /// **'Buffered span'**
  String get cdBufferSpan;

  /// cd.color_legend_priority
  ///
  /// In en, this message translates to:
  /// **'Highest to lowest priority'**
  String get cdColorLegendPriority;

  /// cd.color_legend_title
  ///
  /// In en, this message translates to:
  /// **'Status Bar Color Legend'**
  String get cdColorLegendTitle;

  /// cd.coords
  ///
  /// In en, this message translates to:
  /// **'Coordinates (Lat / Lon)'**
  String get cdCoords;

  /// cd.copy_all
  ///
  /// In en, this message translates to:
  /// **'Copy details'**
  String get cdCopyAll;

  /// cd.duration
  ///
  /// In en, this message translates to:
  /// **'Buffered duration'**
  String get cdDuration;

  /// cd.elev
  ///
  /// In en, this message translates to:
  /// **'Elevation'**
  String get cdElev;

  /// cd.endpoint
  ///
  /// In en, this message translates to:
  /// **'Endpoint'**
  String get cdEndpoint;

  /// cd.ev_dist_az
  ///
  /// In en, this message translates to:
  /// **'Distance / Azimuth'**
  String get cdEvDistAz;

  /// cd.ev_locate
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get cdEvLocate;

  /// cd.ev_magnitudes
  ///
  /// In en, this message translates to:
  /// **'Magnitudes'**
  String get cdEvMagnitudes;

  /// cd.ev_no_origin
  ///
  /// In en, this message translates to:
  /// **'Current event is not located yet'**
  String get cdEvNoOrigin;

  /// cd.ev_none
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get cdEvNone;

  /// cd.ev_not_used
  ///
  /// In en, this message translates to:
  /// **'Not used'**
  String get cdEvNotUsed;

  /// cd.ev_used
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get cdEvUsed;

  /// cd.event
  ///
  /// In en, this message translates to:
  /// **'Current event'**
  String get cdEvent;

  /// cd.latency
  ///
  /// In en, this message translates to:
  /// **'Live latency'**
  String get cdLatency;

  /// cd.loading
  ///
  /// In en, this message translates to:
  /// **'Inspecting channel details…'**
  String get cdLoading;

  /// cd.mode
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get cdMode;

  /// cd.mode_file
  ///
  /// In en, this message translates to:
  /// **'Local file'**
  String get cdModeFile;

  /// cd.mode_history
  ///
  /// In en, this message translates to:
  /// **'History fetch'**
  String get cdModeHistory;

  /// cd.mode_live
  ///
  /// In en, this message translates to:
  /// **'Live stream'**
  String get cdModeLive;

  /// cd.no_data
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get cdNoData;

  /// cd.orientation
  ///
  /// In en, this message translates to:
  /// **'Azimuth / Dip'**
  String get cdOrientation;

  /// cd.protocol
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get cdProtocol;

  /// cd.qc_clipped_pct
  ///
  /// In en, this message translates to:
  /// **'Rail clipped'**
  String get cdQcClippedPct;

  /// cd.qc_drift_10s
  ///
  /// In en, this message translates to:
  /// **'10s baseline drift (90%)'**
  String get cdQcDrift10s;

  /// cd.qc_drift_iqr
  ///
  /// In en, this message translates to:
  /// **'2s baseline drift (IQR)'**
  String get cdQcDriftIqr;

  /// cd.qc_drift_p95
  ///
  /// In en, this message translates to:
  /// **'2s baseline drift (90%)'**
  String get cdQcDriftP95;

  /// cd.qc_encoding
  ///
  /// In en, this message translates to:
  /// **'Sample type'**
  String get cdQcEncoding;

  /// cd.qc_float
  ///
  /// In en, this message translates to:
  /// **'Floating point'**
  String get cdQcFloat;

  /// cd.qc_integer
  ///
  /// In en, this message translates to:
  /// **'Integer ADC'**
  String get cdQcInteger;

  /// cd.qc_local_ac
  ///
  /// In en, this message translates to:
  /// **'2s background AC'**
  String get cdQcLocalAc;

  /// cd.qc_mean
  ///
  /// In en, this message translates to:
  /// **'Mean (DC offset)'**
  String get cdQcMean;

  /// cd.qc_min_max
  ///
  /// In en, this message translates to:
  /// **'Min / Max'**
  String get cdQcMinMax;

  /// cd.qc_no_samples
  ///
  /// In en, this message translates to:
  /// **'No waveform samples available in the inspected window.'**
  String get cdQcNoSamples;

  /// cd.qc_p2p
  ///
  /// In en, this message translates to:
  /// **'Peak-to-peak'**
  String get cdQcP2p;

  /// cd.qc_pass
  ///
  /// In en, this message translates to:
  /// **'Passed'**
  String get cdQcPass;

  /// cd.qc_same_pct
  ///
  /// In en, this message translates to:
  /// **'Identical consecutive'**
  String get cdQcSamePct;

  /// cd.qc_station_excluded
  ///
  /// In en, this message translates to:
  /// **'Channel OK · Station excluded'**
  String get cdQcStationExcluded;

  /// cd.qc_status
  ///
  /// In en, this message translates to:
  /// **'QC status'**
  String get cdQcStatus;

  /// cd.qc_window
  ///
  /// In en, this message translates to:
  /// **'QC window'**
  String get cdQcWindow;

  /// cd.refresh
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get cdRefresh;

  /// cd.resp_epoch
  ///
  /// In en, this message translates to:
  /// **'Validity epoch'**
  String get cdRespEpoch;

  /// cd.resp_format
  ///
  /// In en, this message translates to:
  /// **'Format & source'**
  String get cdRespFormat;

  /// cd.resp_matched_db
  ///
  /// In en, this message translates to:
  /// **'Matched from library'**
  String get cdRespMatchedDb;

  /// cd.resp_matched_metadata
  ///
  /// In en, this message translates to:
  /// **'Matched from metadata'**
  String get cdRespMatchedMetadata;

  /// cd.resp_missing
  ///
  /// In en, this message translates to:
  /// **'Missing response'**
  String get cdRespMissing;

  /// cd.resp_missing_hint (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'No instrument response found for this channel. Import SEED RESP, SeisComP XML, or StationXML in Settings.'**
  String get cdRespMissingHint;

  /// cd.resp_open_end
  ///
  /// In en, this message translates to:
  /// **'present'**
  String get cdRespOpenEnd;

  /// cd.resp_out_of_range
  ///
  /// In en, this message translates to:
  /// **'Epoch out of range'**
  String get cdRespOutOfRange;

  /// cd.resp_out_of_range_hint
  ///
  /// In en, this message translates to:
  /// **'Stored responses exist for this channel, but none cover the waveform timestamp:'**
  String get cdRespOutOfRangeHint;

  /// cd.resp_scalar_only
  ///
  /// In en, this message translates to:
  /// **'Scalar sensitivity only (no PAZ)'**
  String get cdRespScalarOnly;

  /// cd.resp_sensitivity
  ///
  /// In en, this message translates to:
  /// **'Overall sensitivity'**
  String get cdRespSensitivity;

  /// cd.resp_stages
  ///
  /// In en, this message translates to:
  /// **'Stages'**
  String get cdRespStages;

  /// cd.resp_units
  ///
  /// In en, this message translates to:
  /// **'Input units'**
  String get cdRespUnits;

  /// cd.response
  ///
  /// In en, this message translates to:
  /// **'Response'**
  String get cdResponse;

  /// cd.sample_rate
  ///
  /// In en, this message translates to:
  /// **'Sample rate'**
  String get cdSampleRate;

  /// cd.samples_gaps
  ///
  /// In en, this message translates to:
  /// **'Samples / Segments / Gaps'**
  String get cdSamplesGaps;

  /// cd.samples_gaps_fmt
  ///
  /// In en, this message translates to:
  /// **'{samples} · {segments} seg · {gaps} gaps'**
  String cdSamplesGapsFmt({
    required Object gaps,
    required Object samples,
    required Object segments,
  });

  /// cd.sec_event
  ///
  /// In en, this message translates to:
  /// **'Current Event'**
  String get cdSecEvent;

  /// cd.sec_identity
  ///
  /// In en, this message translates to:
  /// **'Station & Channel'**
  String get cdSecIdentity;

  /// cd.sec_qc
  ///
  /// In en, this message translates to:
  /// **'Waveform QC'**
  String get cdSecQc;

  /// cd.sec_response
  ///
  /// In en, this message translates to:
  /// **'Instrument Response'**
  String get cdSecResponse;

  /// cd.sec_source
  ///
  /// In en, this message translates to:
  /// **'Source & Buffer'**
  String get cdSecSource;

  /// cd.sec_status
  ///
  /// In en, this message translates to:
  /// **'Channel Status'**
  String get cdSecStatus;

  /// cd.siblings
  ///
  /// In en, this message translates to:
  /// **'Station channels'**
  String get cdSiblings;

  /// cd.source
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get cdSource;

  /// cd.source_name
  ///
  /// In en, this message translates to:
  /// **'Source name'**
  String get cdSourceName;

  /// cd.station
  ///
  /// In en, this message translates to:
  /// **'Station'**
  String get cdStation;

  /// cd.station_qc_banner
  ///
  /// In en, this message translates to:
  /// **'Note: all vertical channels on this station failed QC ({reason}); the station is excluded from auto-picking and magnitudes.'**
  String cdStationQcBanner({required Object reason});

  /// cd.status_detail_gaps
  ///
  /// In en, this message translates to:
  /// **'{n} waveform gap(s) in buffer'**
  String cdStatusDetailGaps({required Object n});

  /// cd.status_detail_low_rate
  ///
  /// In en, this message translates to:
  /// **'Sample rate {hz} Hz (below 20 Hz; AI picker unavailable)'**
  String cdStatusDetailLowRate({required Object hz});

  /// cd.status_detail_resp_out_of_range
  ///
  /// In en, this message translates to:
  /// **'Response epochs do not cover this waveform window; check imported response dates'**
  String get cdStatusDetailRespOutOfRange;

  /// cd.title
  ///
  /// In en, this message translates to:
  /// **'Channel Details'**
  String get cdTitle;

  /// cd.unknown
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get cdUnknown;

  /// channels.station_count
  ///
  /// In en, this message translates to:
  /// **'{n} stations'**
  String channelsStationCount({required Object n});

  /// clock.local
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get clockLocal;

  /// clock.ntp
  ///
  /// In en, this message translates to:
  /// **'NTP'**
  String get clockNtp;

  /// clock.utc
  ///
  /// In en, this message translates to:
  /// **'UTC'**
  String get clockUtc;

  /// confirm.autopick_body
  ///
  /// In en, this message translates to:
  /// **'There are {n} manual pick(s). Running auto-pick will clear all manual picks and re-pick from scratch. Continue?'**
  String confirmAutopickBody({required Object n});

  /// confirm.autopick_confirm
  ///
  /// In en, this message translates to:
  /// **'Clear & Auto-pick'**
  String get confirmAutopickConfirm;

  /// confirm.autopick_title
  ///
  /// In en, this message translates to:
  /// **'Clear Manual Picks'**
  String get confirmAutopickTitle;

  /// confirm.cancel
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get confirmCancel;

  /// confirm.discard
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get confirmDiscard;

  /// confirm.save_continue
  ///
  /// In en, this message translates to:
  /// **'Save and continue'**
  String get confirmSaveContinue;

  /// confirm.separator
  ///
  /// In en, this message translates to:
  /// **', '**
  String get confirmSeparator;

  /// confirm.title
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get confirmTitle;

  /// confirm.unsaved_many
  ///
  /// In en, this message translates to:
  /// **'Events {events} have unsaved changes.'**
  String confirmUnsavedMany({required Object events});

  /// confirm.unsaved_one
  ///
  /// In en, this message translates to:
  /// **'Event {events} has unsaved changes.'**
  String confirmUnsavedOne({required Object events});

  /// crash.reload
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get crashReload;

  /// crash.title
  ///
  /// In en, this message translates to:
  /// **'The QuakeNeko interface ran into an error'**
  String get crashTitle;

  /// desks.full (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Up to {n} review desks can be open at once. Choose one to close, then this goes on.'**
  String desksFull({required Object n});

  /// desks.full_title (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'No more review desks'**
  String get desksFullTitle;

  /// desks.new (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'New review desk'**
  String get desksNew;

  /// desks.switch (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Switch review desk'**
  String get desksSwitch;

  /// desks.unsaved_close (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Closing “{desk}” loses these changes.'**
  String desksUnsavedClose({required Object desk});

  /// discord.add
  ///
  /// In en, this message translates to:
  /// **'Add webhook'**
  String get discordAdd;

  /// discord.add_max
  ///
  /// In en, this message translates to:
  /// **'At most {max} webhooks'**
  String discordAddMax({required Object max});

  /// discord.delete
  ///
  /// In en, this message translates to:
  /// **'Delete webhook'**
  String get discordDelete;

  /// discord.empty
  ///
  /// In en, this message translates to:
  /// **'No webhooks yet'**
  String get discordEmpty;

  /// discord.enabled
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get discordEnabled;

  /// discord.error_duplicate
  ///
  /// In en, this message translates to:
  /// **'This webhook is already in the list'**
  String get discordErrorDuplicate;

  /// discord.error_label
  ///
  /// In en, this message translates to:
  /// **'Names have at most {max} characters'**
  String discordErrorLabel({required Object max});

  /// discord.error_magnitude
  ///
  /// In en, this message translates to:
  /// **'The threshold must be between {min} and {max}'**
  String discordErrorMagnitude({required Object max, required Object min});

  /// discord.error_url
  ///
  /// In en, this message translates to:
  /// **'Not a Discord webhook URL (https://discord.com/api/webhooks/…)'**
  String get discordErrorUrl;

  /// discord.image_theme
  ///
  /// In en, this message translates to:
  /// **'Report image theme'**
  String get discordImageTheme;

  /// discord.intro
  ///
  /// In en, this message translates to:
  /// **'Each automatic report goes to every enabled webhook whose threshold its magnitude reaches.'**
  String get discordIntro;

  /// discord.label
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get discordLabel;

  /// discord.label_placeholder
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get discordLabelPlaceholder;

  /// discord.min_magnitude
  ///
  /// In en, this message translates to:
  /// **'Min. magnitude'**
  String get discordMinMagnitude;

  /// discord.min_magnitude_tip
  ///
  /// In en, this message translates to:
  /// **'Posted here once the magnitude reaches this'**
  String get discordMinMagnitudeTip;

  /// discord.mode_edit
  ///
  /// In en, this message translates to:
  /// **'Edit one message'**
  String get discordModeEdit;

  /// discord.mode_edit_hint
  ///
  /// In en, this message translates to:
  /// **'One message per earthquake, edited for each later report; at most every 10 s'**
  String get discordModeEditHint;

  /// discord.mode_new
  ///
  /// In en, this message translates to:
  /// **'New message per report'**
  String get discordModeNew;

  /// discord.mode_new_hint
  ///
  /// In en, this message translates to:
  /// **'Each report is a new message; updates at most every 30 s'**
  String get discordModeNewHint;

  /// discord.secret_hint (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'A webhook URL is a secret: it is stored only on this device and is not included in settings exports.'**
  String get discordSecretHint;

  /// discord.test
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get discordTest;

  /// discord.test_ok
  ///
  /// In en, this message translates to:
  /// **'Test message sent; check the Discord channel'**
  String get discordTestOk;

  /// discord.test_tip
  ///
  /// In en, this message translates to:
  /// **'Post a test message to this webhook'**
  String get discordTestTip;

  /// discord.testing_hint
  ///
  /// In en, this message translates to:
  /// **'Sending a test message; this can take up to 90 s'**
  String get discordTestingHint;

  /// discord.update_mode
  ///
  /// In en, this message translates to:
  /// **'Update mode'**
  String get discordUpdateMode;

  /// discord.url
  ///
  /// In en, this message translates to:
  /// **'Webhook URL'**
  String get discordUrl;

  /// discord.url_hide
  ///
  /// In en, this message translates to:
  /// **'Hide URL'**
  String get discordUrlHide;

  /// discord.url_placeholder
  ///
  /// In en, this message translates to:
  /// **'https://discord.com/api/webhooks/…'**
  String get discordUrlPlaceholder;

  /// discord.url_show
  ///
  /// In en, this message translates to:
  /// **'Show URL'**
  String get discordUrlShow;

  /// discord.webhooks
  ///
  /// In en, this message translates to:
  /// **'Webhooks'**
  String get discordWebhooks;

  /// engine.version (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Engine {version}'**
  String engineVersion({required Object version});

  /// event.add_global_stations
  ///
  /// In en, this message translates to:
  /// **'Add global stations'**
  String get eventAddGlobalStations;

  /// event.add_global_stations_tip
  ///
  /// In en, this message translates to:
  /// **'Ask the FDSN station service for vertical channels of the global broadband networks (IU, II, IC, CU, GT) 2°–100° from the epicentre, add up to 30 spread by azimuth to the scope, then compute the magnitudes. Nothing is picked or relocated.'**
  String get eventAddGlobalStationsTip;

  /// event.auto_locate_in
  ///
  /// In en, this message translates to:
  /// **'Locating in {seconds} s'**
  String eventAutoLocateIn({required Object seconds});

  /// event.auto_locating
  ///
  /// In en, this message translates to:
  /// **'Locating…'**
  String get eventAutoLocating;

  /// event.auto_relocate_in
  ///
  /// In en, this message translates to:
  /// **'Relocating in {seconds} s'**
  String eventAutoRelocateIn({required Object seconds});

  /// event.auto_result
  ///
  /// In en, this message translates to:
  /// **'{events} events · {associated} associated · {unassociated} unassociated'**
  String eventAutoResult({
    required Object associated,
    required Object events,
    required Object unassociated,
  });

  /// event.auto_result_missing
  ///
  /// In en, this message translates to:
  /// **'{events} events · {associated} associated · {unassociated} unassociated. No data for: {channels}'**
  String eventAutoResultMissing({
    required Object associated,
    required Object channels,
    required Object events,
    required Object unassociated,
  });

  /// event.autopick_hint
  ///
  /// In en, this message translates to:
  /// **'Auto-picks the {rows} wave rows and the time window on screen'**
  String eventAutopickHint({required Object rows});

  /// event.autopick_no_clock
  ///
  /// In en, this message translates to:
  /// **'Waiting for the engine clock…'**
  String get eventAutopickNoClock;

  /// event.autopick_no_rows
  ///
  /// In en, this message translates to:
  /// **'No wave rows: add channels from Stations on the left first'**
  String get eventAutopickNoRows;

  /// event.building_tables
  ///
  /// In en, this message translates to:
  /// **'Building 3-D travel-time tables ({queued} queued)'**
  String eventBuildingTables({required Object queued});

  /// event.busy
  ///
  /// In en, this message translates to:
  /// **'Wait until the current step finishes'**
  String get eventBusy;

  /// event.cancelled
  ///
  /// In en, this message translates to:
  /// **'Cancelled. Picks and the origin are unchanged.'**
  String get eventCancelled;

  /// event.cmt_axes_tip
  ///
  /// In en, this message translates to:
  /// **'Trend / plunge of the P (pressure) and T (tension) axes'**
  String get eventCmtAxesTip;

  /// event.cmt_components
  ///
  /// In en, this message translates to:
  /// **'comp'**
  String get eventCmtComponents;

  /// event.cmt_quality
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get eventCmtQuality;

  /// event.cmt_reason_low_snr_detail
  ///
  /// In en, this message translates to:
  /// **'Low long-period SNR ({band}, {n}/{min} stations)'**
  String eventCmtReasonLowSnrDetail({
    required Object band,
    required Object min,
    required Object n,
  });

  /// event.cmt_reason_mag_disagreement
  ///
  /// In en, this message translates to:
  /// **'Mw* disagrees with reference magnitude'**
  String get eventCmtReasonMagDisagreement;

  /// event.cmt_reason_mag_disagreement_detail
  ///
  /// In en, this message translates to:
  /// **'Magnitude mismatch ({detail})'**
  String eventCmtReasonMagDisagreementDetail({required Object detail});

  /// event.cmt_reason_no_origin
  ///
  /// In en, this message translates to:
  /// **'Locate the event first to invert focal mechanism and waveform fit.'**
  String get eventCmtReasonNoOrigin;

  /// event.cmt_reason_not_run
  ///
  /// In en, this message translates to:
  /// **'CMT inversion not yet run (relocate to compute).'**
  String get eventCmtReasonNotRun;

  /// event.cmt_reason_out_of_range
  ///
  /// In en, this message translates to:
  /// **'Broadband stations outside Green\'\'s-function distance range'**
  String get eventCmtReasonOutOfRange;

  /// event.cmt_reason_out_of_range_detail
  ///
  /// In en, this message translates to:
  /// **'No qualifying broadband stations in range ({range})'**
  String eventCmtReasonOutOfRangeDetail({required Object range});

  /// event.col_azimuth
  ///
  /// In en, this message translates to:
  /// **'Az'**
  String get eventColAzimuth;

  /// event.col_distance
  ///
  /// In en, this message translates to:
  /// **'Dist'**
  String get eventColDistance;

  /// event.col_phase
  ///
  /// In en, this message translates to:
  /// **'Ph'**
  String get eventColPhase;

  /// event.col_polarity
  ///
  /// In en, this message translates to:
  /// **'Pol'**
  String get eventColPolarity;

  /// event.col_residual
  ///
  /// In en, this message translates to:
  /// **'Res'**
  String get eventColResidual;

  /// event.col_station
  ///
  /// In en, this message translates to:
  /// **'Sta'**
  String get eventColStation;

  /// event.col_stations
  ///
  /// In en, this message translates to:
  /// **'Stations'**
  String get eventColStations;

  /// event.col_time
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get eventColTime;

  /// event.col_type
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get eventColType;

  /// event.col_value
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get eventColValue;

  /// event.col_weight
  ///
  /// In en, this message translates to:
  /// **'Wt'**
  String get eventColWeight;

  /// event.depth_phases_ambiguous
  ///
  /// In en, this message translates to:
  /// **'Depth phases: undetermined (several possible depths)'**
  String get eventDepthPhasesAmbiguous;

  /// event.depth_phases_no_peak
  ///
  /// In en, this message translates to:
  /// **'Depth phases: undetermined (no clear peak)'**
  String get eventDepthPhasesNoPeak;

  /// event.depth_phases_resolved
  ///
  /// In en, this message translates to:
  /// **'Depth phases: {depth} km from {count} stations'**
  String eventDepthPhasesResolved({
    required Object count,
    required Object depth,
  });

  /// event.depth_phases_too_few
  ///
  /// In en, this message translates to:
  /// **'Depth phases: undetermined (too few usable stations, {count}/{min})'**
  String eventDepthPhasesTooFew({required Object count, required Object min});

  /// event.depth_phases_unavailable
  ///
  /// In en, this message translates to:
  /// **'Depth phases: undetermined (no depth-phase table)'**
  String get eventDepthPhasesUnavailable;

  /// event.depth_phases_unpaired
  ///
  /// In en, this message translates to:
  /// **'Depth phases: undetermined (pP and sP do not pair)'**
  String get eventDepthPhasesUnpaired;

  /// event.depth_phases_unstable
  ///
  /// In en, this message translates to:
  /// **'Depth phases: undetermined (unstable result)'**
  String get eventDepthPhasesUnstable;

  /// event.empty_picks (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Tap P or S in the toolbar, then the arrival on a trace, or use Auto-pick.'**
  String get eventEmptyPicks;

  /// event.empty_picks_manual (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Tap P or S in the toolbar, then the arrival on a trace to mark a pick.'**
  String get eventEmptyPicksManual;

  /// event.error
  ///
  /// In en, this message translates to:
  /// **'Error: {text}'**
  String eventError({required Object text});

  /// event.export_failed
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t export {format}: {text}'**
  String eventExportFailed({required Object format, required Object text});

  /// event.exported
  ///
  /// In en, this message translates to:
  /// **'Exported {format}: {path}'**
  String eventExported({required Object format, required Object path});

  /// event.fallback_1d
  ///
  /// In en, this message translates to:
  /// **'3-D tables aren\'\'t ready; this location used the 1-D model'**
  String get eventFallback1d;

  /// event.far_picks_relocated
  ///
  /// In en, this message translates to:
  /// **'{picked} distant stations read a P; relocated in {model}'**
  String eventFarPicksRelocated({
    required Object model,
    required Object picked,
  });

  /// event.far_picks_relocated_again
  ///
  /// In en, this message translates to:
  /// **'{picked} distant stations read a P, {again} of them on a second pass round the new location; relocated in {model}'**
  String eventFarPicksRelocatedAgain({
    required Object again,
    required Object model,
    required Object picked,
  });

  /// event.focal_mechanism_title
  ///
  /// In en, this message translates to:
  /// **'Focal Mechanism'**
  String get eventFocalMechanismTitle;

  /// event.focal_mechanism_unavailable
  ///
  /// In en, this message translates to:
  /// **'No focal mechanism solution'**
  String get eventFocalMechanismUnavailable;

  /// event.global_model
  ///
  /// In en, this message translates to:
  /// **'Located in the global table {model}, which fits the picks better: misfit {misfit} s ({regional} {regionalMisfit} s)'**
  String eventGlobalModel({
    required Object misfit,
    required Object model,
    required Object regional,
    required Object regionalMisfit,
  });

  /// event.global_model_only
  ///
  /// In en, this message translates to:
  /// **'Located in the global table {model}: misfit {misfit} s (no regional model found a solution)'**
  String eventGlobalModelOnly({required Object misfit, required Object model});

  /// event.global_model_outside
  ///
  /// In en, this message translates to:
  /// **'The stations lie outside the area of {chosenModel} and of every other regional model; located in the global table {model} (misfit {misfit} s)'**
  String eventGlobalModelOutside({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  });

  /// event.global_stations_added
  ///
  /// In en, this message translates to:
  /// **'Added {count} global stations ({min}°–{max}°), azimuth coverage {bins}/{of_}'**
  String eventGlobalStationsAdded({
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object of_,
  });

  /// event.global_stations_added_missing
  ///
  /// In en, this message translates to:
  /// **'Added {count} global stations ({min}°–{max}°), azimuth coverage {bins}/{of_}; {missing} had no data'**
  String eventGlobalStationsAddedMissing({
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object missing,
    required Object of_,
  });

  /// event.global_stations_all_in_scope
  ///
  /// In en, this message translates to:
  /// **'Every global station found is already in the scope'**
  String get eventGlobalStationsAllInScope;

  /// event.global_stations_failed
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t reach any FDSN station service: {text}'**
  String eventGlobalStationsFailed({required Object text});

  /// event.global_stations_fetch_failed
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t download the global stations\'\' waveforms: {text}'**
  String eventGlobalStationsFetchFailed({required Object text});

  /// event.global_stations_no_data
  ///
  /// In en, this message translates to:
  /// **'None of the chosen global stations has waveforms for this event'**
  String get eventGlobalStationsNoData;

  /// event.global_stations_no_fdsn
  ///
  /// In en, this message translates to:
  /// **'No FDSN station service: fetch history from an FDSN source or enable one in Settings'**
  String get eventGlobalStationsNoFdsn;

  /// event.global_stations_none
  ///
  /// In en, this message translates to:
  /// **'No FDSN station service ({services}) lists a global broadband station 2°–100° from the epicentre'**
  String eventGlobalStationsNone({required Object services});

  /// event.global_stations_relocated
  ///
  /// In en, this message translates to:
  /// **'Added {count} global stations ({min}°–{max}°), azimuth coverage {bins}/{of_}; {picked} read a P, relocated in {model}'**
  String eventGlobalStationsRelocated({
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object model,
    required Object of_,
    required Object picked,
  });

  /// event.global_stations_relocated_again
  ///
  /// In en, this message translates to:
  /// **'Added {count} global stations ({min}°–{max}°), azimuth coverage {bins}/{of_}; {picked} read a P, {again} of them on a second pass round the new location; relocated in {model}'**
  String eventGlobalStationsRelocatedAgain({
    required Object again,
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object model,
    required Object of_,
    required Object picked,
  });

  /// event.global_stations_relocated_missing
  ///
  /// In en, this message translates to:
  /// **'Added {count} global stations ({min}°–{max}°), azimuth coverage {bins}/{of_}; {missing} had no data; {picked} read a P, relocated in {model}'**
  String eventGlobalStationsRelocatedMissing({
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object missing,
    required Object model,
    required Object of_,
    required Object picked,
  });

  /// event.global_stations_relocated_missing_again
  ///
  /// In en, this message translates to:
  /// **'Added {count} global stations ({min}°–{max}°), azimuth coverage {bins}/{of_}; {missing} had no data; {picked} read a P, {again} of them on a second pass round the new location; relocated in {model}'**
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
  });

  /// event.global_stations_suggest
  ///
  /// In en, this message translates to:
  /// **'Located in a global table: global stations give the teleseismic magnitudes azimuth coverage'**
  String get eventGlobalStationsSuggest;

  /// event.loading
  ///
  /// In en, this message translates to:
  /// **'Loading this window\'\'s data…'**
  String get eventLoading;

  /// event.locate_first
  ///
  /// In en, this message translates to:
  /// **'Locate the event first'**
  String get eventLocateFirst;

  /// event.located_far
  ///
  /// In en, this message translates to:
  /// **'Located in {model} with {far} arrivals beyond 1000 km, each weighted by its pick alone (misfit {misfit} s)'**
  String eventLocatedFar({
    required Object far,
    required Object misfit,
    required Object model,
  });

  /// event.mag_bound_corner_below_band
  ///
  /// In en, this message translates to:
  /// **'Lower bound: the fitted corner frequency is at the low edge of the usable band (at most twice the lowest usable frequency)'**
  String get eventMagBoundCornerBelowBand;

  /// event.mag_bound_mb_bb_saturation
  ///
  /// In en, this message translates to:
  /// **'Lower bound: the broadband P-wave velocity saturates at mB_BB 8.0 and above'**
  String get eventMagBoundMbBbSaturation;

  /// event.mag_bound_mb_saturation
  ///
  /// In en, this message translates to:
  /// **'Lower bound: the short-period P-wave amplitude saturates at mb 6.0 and above'**
  String get eventMagBoundMbSaturation;

  /// event.mag_bound_mj_saturation
  ///
  /// In en, this message translates to:
  /// **'Lower bound: the 5 s displacement amplitude saturates at Mj 8.0 and above'**
  String get eventMagBoundMjSaturation;

  /// event.mag_bound_ml_saturation
  ///
  /// In en, this message translates to:
  /// **'Lower bound: the Wood-Anderson amplitude saturates at 6.5 and above'**
  String get eventMagBoundMlSaturation;

  /// event.mag_bound_ms_20_saturation
  ///
  /// In en, this message translates to:
  /// **'Lower bound: the 20 s surface-wave amplitude saturates at Ms_20 8.0 and above'**
  String get eventMagBoundMs20Saturation;

  /// event.mag_bound_ms_bb_saturation
  ///
  /// In en, this message translates to:
  /// **'Lower bound: the broadband surface-wave velocity saturates at Ms_BB 8.0 and above'**
  String get eventMagBoundMsBbSaturation;

  /// event.mag_bound_mwp_saturation
  ///
  /// In en, this message translates to:
  /// **'Lower bound: the integrated P-wave displacement saturates at Mwp 7.5 and above'**
  String get eventMagBoundMwpSaturation;

  /// event.mag_bound_pd_saturation
  ///
  /// In en, this message translates to:
  /// **'Lower bound: the 3 s P-wave peak displacement (Pd) saturates at Mpd 6.0 and above'**
  String get eventMagBoundPdSaturation;

  /// event.mag_bound_plateau_below_band
  ///
  /// In en, this message translates to:
  /// **'Lower bound: at most stations the lowest fitted frequency sits at the 0.2 Hz floor, and the Brune corner of an event this size lies below twice that floor, so the spectral plateau lies below the band'**
  String get eventMagBoundPlateauBelowBand;

  /// event.mag_bound_spectral_saturation
  ///
  /// In en, this message translates to:
  /// **'Lower bound: the Brune spectral Mw saturates at 6.0 and above'**
  String get eventMagBoundSpectralSaturation;

  /// event.mag_bound_stress_drop_implausible
  ///
  /// In en, this message translates to:
  /// **'Lower bound: the stress drop implied by the fitted corner frequency exceeds 100 MPa, so the corner is not the source\'\'s and the spectral plateau lies below the band'**
  String get eventMagBoundStressDropImplausible;

  /// event.mag_deep_source
  ///
  /// In en, this message translates to:
  /// **'The focus is deeper than 60 km: the Mj formula is for shallow events, so treat Mj as indicative only.'**
  String get eventMagDeepSource;

  /// event.mag_lower_bound
  ///
  /// In en, this message translates to:
  /// **'Lower bound: this magnitude saturates for large earthquakes, so the true magnitude may be larger'**
  String get eventMagLowerBound;

  /// event.mag_lower_bound_note
  ///
  /// In en, this message translates to:
  /// **'≥ marks a lower bound: the method saturates, so the true magnitude may be larger.'**
  String get eventMagLowerBoundNote;

  /// event.mag_mb_bb_note
  ///
  /// In en, this message translates to:
  /// **'mB_BB is the IASPEI (2013) broadband body-wave magnitude: the peak P-wave ground velocity (0.2–30 s) on a vertical broadband record, for stations 20°–100° away.'**
  String get eventMagMbBbNote;

  /// event.mag_mb_note
  ///
  /// In en, this message translates to:
  /// **'mb is the IASPEI (2013) short-period body-wave magnitude: the largest P-wave amplitude, period under 3 s, on a simulated WWSSN short-period vertical seismograph, for stations 20°–100° away; it saturates near 6.'**
  String get eventMagMbNote;

  /// event.mag_md_note
  ///
  /// In en, this message translates to:
  /// **'Md is measured from coda duration and does not require instrument response.'**
  String get eventMagMdNote;

  /// event.mag_mj_note
  ///
  /// In en, this message translates to:
  /// **'Mj is the JMA displacement magnitude (Tsuboi 1954): the peak horizontal amplitude of a simulated 5 s displacement seismograph, calibrated on Japanese data for shallow events up to 2000 km.'**
  String get eventMagMjNote;

  /// event.mag_ms_20_note
  ///
  /// In en, this message translates to:
  /// **'Ms_20 is the IASPEI (2013) 20 s surface-wave magnitude: the Rayleigh-wave amplitude at 18–22 s on a simulated WWSSN long-period vertical seismograph, for stations 20°–160° away and foci down to 60 km.'**
  String get eventMagMs20Note;

  /// event.mag_ms_bb_note
  ///
  /// In en, this message translates to:
  /// **'Ms_BB is the IASPEI (2013) broadband surface-wave magnitude: the peak Rayleigh-wave ground velocity (3–60 s) on a vertical broadband record, for stations 2°–160° away and foci down to 60 km.'**
  String get eventMagMsBbNote;

  /// event.mag_mwp_note
  ///
  /// In en, this message translates to:
  /// **'Mwp is the P-wave moment magnitude (Tsuboi et al. 1995), measured as INGV\'\'s Early-est does: the peak of the integrated vertical P-wave displacement on broadband records within 120 s of P (before S), for stations 5°–105° away, with Bernardi et al. (2015)\'\'s distance correction; the median of at least 4 stations. It underestimates above about 7.5.'**
  String get eventMagMwpNote;

  /// event.mag_mwpd_note
  ///
  /// In en, this message translates to:
  /// **'Mwpd is the duration-amplitude moment magnitude (Lomax & Michelini 2009), measured as INGV\'\'s Early-est does: each station\'\'s source duration T0 comes from the 1–5 Hz envelope of its P waves, and the larger of the positive and negative areas of the vertical P-wave displacement up to T0 (before S) gives its moment, for stations 5°–90° away, with Bernardi et al. (2015)\'\'s distance correction, a depth correction, and a larger-event correction once the median T0 passes 90 s; the median of at least 4 stations. Early-est uses it only when both Mwp and Mwpd reach about 7.0, and prefers it from 7.2.'**
  String get eventMagMwpdNote;

  /// event.mag_mww_note
  ///
  /// In en, this message translates to:
  /// **'Mww is the W-phase moment magnitude (Kanamori & Rivera 2008), measured as the USGS and Duputel et al. (2012) do: the W phase, from P to P + 15 s/° × distance, on the vertical broadband records of stations 5°–90° away is inverted with IRIS Syngine (PREM) Green\'\'s functions for a deviatoric moment tensor, which gives the focal mechanism too; at least 5 stations. The long-period W phase hardly saturates, and the USGS reports Mww for most earthquakes from about 6.'**
  String get eventMagMwwNote;

  /// event.mag_out_of_region
  ///
  /// In en, this message translates to:
  /// **'The epicentre is outside Taiwan, where the ML formulas are calibrated: treat ML / ML* as indicative only.'**
  String get eventMagOutOfRegion;

  /// event.mag_out_of_region_mj
  ///
  /// In en, this message translates to:
  /// **'The epicentre is outside Japan, where the Mj formula (Tsuboi) is calibrated: treat Mj as indicative only.'**
  String get eventMagOutOfRegionMj;

  /// event.mag_reason_clipped
  ///
  /// In en, this message translates to:
  /// **'Waveform clipped'**
  String get eventMagReasonClipped;

  /// event.mag_reason_greens_failed
  ///
  /// In en, this message translates to:
  /// **'Green\'\'s functions unavailable (IRIS Syngine)'**
  String get eventMagReasonGreensFailed;

  /// event.mag_reason_insufficient_waveform
  ///
  /// In en, this message translates to:
  /// **'Insufficient waveform'**
  String get eventMagReasonInsufficientWaveform;

  /// event.mag_reason_low_snr
  ///
  /// In en, this message translates to:
  /// **'Low SNR'**
  String get eventMagReasonLowSnr;

  /// event.mag_reason_missing_broadband_3c
  ///
  /// In en, this message translates to:
  /// **'No broadband 3C'**
  String get eventMagReasonMissingBroadband3c;

  /// event.mag_reason_missing_horizontal
  ///
  /// In en, this message translates to:
  /// **'Missing horizontals'**
  String get eventMagReasonMissingHorizontal;

  /// event.mag_reason_no_data_in_window
  ///
  /// In en, this message translates to:
  /// **'Records end before the measurement window'**
  String get eventMagReasonNoDataInWindow;

  /// event.mag_reason_no_data_in_window_detail
  ///
  /// In en, this message translates to:
  /// **'Records end before the measurement window: they must reach {minutes} min after the origin time'**
  String eventMagReasonNoDataInWindowDetail({required Object minutes});

  /// event.mag_reason_no_gf
  ///
  /// In en, this message translates to:
  /// **'No Green\'\'s functions'**
  String get eventMagReasonNoGf;

  /// event.mag_reason_no_p_picks
  ///
  /// In en, this message translates to:
  /// **'No P picks'**
  String get eventMagReasonNoPPicks;

  /// event.mag_reason_no_response
  ///
  /// In en, this message translates to:
  /// **'No response'**
  String get eventMagReasonNoResponse;

  /// event.mag_reason_no_waveforms
  ///
  /// In en, this message translates to:
  /// **'No waveforms'**
  String get eventMagReasonNoWaveforms;

  /// event.mag_reason_out_of_range
  ///
  /// In en, this message translates to:
  /// **'Stations beyond the formula\'\'s distance range'**
  String get eventMagReasonOutOfRange;

  /// event.mag_reason_out_of_range_detail
  ///
  /// In en, this message translates to:
  /// **'Stations beyond the formula\'\'s distance range (needs {range})'**
  String eventMagReasonOutOfRangeDetail({required Object range});

  /// event.mag_reason_period_out_of_range
  ///
  /// In en, this message translates to:
  /// **'Period outside the scale\'\'s range'**
  String get eventMagReasonPeriodOutOfRange;

  /// event.mag_reason_period_out_of_range_detail
  ///
  /// In en, this message translates to:
  /// **'Period outside the scale\'\'s range ({range})'**
  String eventMagReasonPeriodOutOfRangeDetail({required Object range});

  /// event.mag_reason_poor_fit
  ///
  /// In en, this message translates to:
  /// **'Poor W-phase fit (misfit {misfit})'**
  String eventMagReasonPoorFit({required Object misfit});

  /// event.mag_reason_quality_failed
  ///
  /// In en, this message translates to:
  /// **'Fit below threshold'**
  String get eventMagReasonQualityFailed;

  /// event.mag_reason_record_ends_early
  ///
  /// In en, this message translates to:
  /// **'Records end before the signal does'**
  String get eventMagReasonRecordEndsEarly;

  /// event.mag_reason_record_ends_early_coda
  ///
  /// In en, this message translates to:
  /// **'Records end before the coda does'**
  String get eventMagReasonRecordEndsEarlyCoda;

  /// event.mag_reason_record_ends_early_peak
  ///
  /// In en, this message translates to:
  /// **'Records end before the amplitude peaks'**
  String get eventMagReasonRecordEndsEarlyPeak;

  /// event.mag_reason_record_starts_late
  ///
  /// In en, this message translates to:
  /// **'Records start too late (triggered records)'**
  String get eventMagReasonRecordStartsLate;

  /// event.mag_reason_record_starts_late_detail
  ///
  /// In en, this message translates to:
  /// **'Records start too late (triggered records): need {need} before P'**
  String eventMagReasonRecordStartsLateDetail({required Object need});

  /// event.mag_reason_record_too_short
  ///
  /// In en, this message translates to:
  /// **'Enough data at {time}'**
  String eventMagReasonRecordTooShort({required Object time});

  /// event.mag_reason_saturated
  ///
  /// In en, this message translates to:
  /// **'Saturated or limited by record length'**
  String get eventMagReasonSaturated;

  /// event.mag_reason_saturated_above_limit
  ///
  /// In en, this message translates to:
  /// **'Saturated (Md above 4.5, not used)'**
  String get eventMagReasonSaturatedAboveLimit;

  /// event.mag_reason_saturated_record_limited
  ///
  /// In en, this message translates to:
  /// **'Limited by record length (the coda outlasts the records, not used)'**
  String get eventMagReasonSaturatedRecordLimited;

  /// event.mag_reason_too_deep
  ///
  /// In en, this message translates to:
  /// **'Focus too deep for surface-wave magnitudes'**
  String get eventMagReasonTooDeep;

  /// event.mag_reason_too_deep_detail
  ///
  /// In en, this message translates to:
  /// **'Focus too deep for surface-wave magnitudes (needs {limit})'**
  String eventMagReasonTooDeepDetail({required Object limit});

  /// event.mag_reason_too_few_stations
  ///
  /// In en, this message translates to:
  /// **'Too few stations ({n}/{min})'**
  String eventMagReasonTooFewStations({required Object min, required Object n});

  /// event.mag_reason_unavailable
  ///
  /// In en, this message translates to:
  /// **'Not computed'**
  String get eventMagReasonUnavailable;

  /// event.mag_reason_with_stations
  ///
  /// In en, this message translates to:
  /// **'{reason}: {stations}'**
  String eventMagReasonWithStations({
    required Object reason,
    required Object stations,
  });

  /// event.mag_reason_wrong_band
  ///
  /// In en, this message translates to:
  /// **'No usable vertical seismometer (wrong band or instrument)'**
  String get eventMagReasonWrongBand;

  /// event.mag_warning.below_lower_bound
  ///
  /// In en, this message translates to:
  /// **'{diff} below the {scale} lower bound of {bound}'**
  String eventMagWarningBelowLowerBound({
    required Object bound,
    required Object diff,
    required Object scale,
  });

  /// event.mag_warning.few_stations
  ///
  /// In en, this message translates to:
  /// **'Few stations: {n}'**
  String eventMagWarningFewStations({required Object n});

  /// event.mag_warning.moment_mismatch
  ///
  /// In en, this message translates to:
  /// **'Differs by {diff} from the median {median} of {count} other moment magnitudes'**
  String eventMagWarningMomentMismatch({
    required Object count,
    required Object diff,
    required Object median,
  });

  /// event.mag_warning.near_rupture
  ///
  /// In en, this message translates to:
  /// **'{near} of {n} stations lie within one rupture length of the epicentre ({length} km for magnitude {magnitude})'**
  String eventMagWarningNearRupture({
    required Object length,
    required Object magnitude,
    required Object n,
    required Object near,
  });

  /// event.mag_warning.scatter
  ///
  /// In en, this message translates to:
  /// **'Large station scatter: σ {sigma} from {n} stations'**
  String eventMagWarningScatter({required Object n, required Object sigma});

  /// event.mag_warning.short_window
  ///
  /// In en, this message translates to:
  /// **'Near-field Mw: the S window is shorter than the source duration ({duration} s) at {short} of {n} stations'**
  String eventMagWarningShortWindow({
    required Object duration,
    required Object n,
    required Object short,
  });

  /// event.mag_warning.unknown
  ///
  /// In en, this message translates to:
  /// **'This value may be inaccurate'**
  String get eventMagWarningUnknown;

  /// event.mag_warning_label
  ///
  /// In en, this message translates to:
  /// **'May be inaccurate: {reasons}'**
  String eventMagWarningLabel({required Object reasons});

  /// event.mag_warning_note (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'May be inaccurate: tap for the reasons'**
  String get eventMagWarningNote;

  /// event.mag_warning_sep
  ///
  /// In en, this message translates to:
  /// **'; '**
  String get eventMagWarningSep;

  /// event.mag_warning_title
  ///
  /// In en, this message translates to:
  /// **'May be inaccurate'**
  String get eventMagWarningTitle;

  /// event.magnitudes_stale
  ///
  /// In en, this message translates to:
  /// **'The origin or picks changed; the magnitudes may be out of date'**
  String get eventMagnitudesStale;

  /// event.method_ai
  ///
  /// In en, this message translates to:
  /// **'AI Picker'**
  String get eventMethodAi;

  /// event.method_manual
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get eventMethodManual;

  /// event.model_in_region
  ///
  /// In en, this message translates to:
  /// **'{model} ({region})'**
  String eventModelInRegion({required Object model, required Object region});

  /// event.model_with_far
  ///
  /// In en, this message translates to:
  /// **'{model} (beyond 1000 km: {farModel})'**
  String eventModelWithFar({required Object farModel, required Object model});

  /// event.model_with_terms
  ///
  /// In en, this message translates to:
  /// **'{model} + station terms'**
  String eventModelWithTerms({required Object model});

  /// event.mww_skip_clipped
  ///
  /// In en, this message translates to:
  /// **'{n} stations clipped'**
  String eventMwwSkipClipped({required Object n});

  /// event.mww_skip_gaps
  ///
  /// In en, this message translates to:
  /// **'{n} stations with gaps'**
  String eventMwwSkipGaps({required Object n});

  /// event.mww_skip_greens_failed
  ///
  /// In en, this message translates to:
  /// **'{n} stations without Green\'\'s functions'**
  String eventMwwSkipGreensFailed({required Object n});

  /// event.mww_skip_median_screen
  ///
  /// In en, this message translates to:
  /// **'{n} stations with amplitudes far from the median'**
  String eventMwwSkipMedianScreen({required Object n});

  /// event.mww_skip_misfit_screen
  ///
  /// In en, this message translates to:
  /// **'{n} stations fitting poorly'**
  String eventMwwSkipMisfitScreen({required Object n});

  /// event.mww_skip_no_p_time
  ///
  /// In en, this message translates to:
  /// **'{n} stations without a P time'**
  String eventMwwSkipNoPTime({required Object n});

  /// event.mww_skip_no_poles_zeros
  ///
  /// In en, this message translates to:
  /// **'{n} stations with no poles and zeros (sensitivity only)'**
  String eventMwwSkipNoPolesZeros({required Object n});

  /// event.mww_skip_no_response
  ///
  /// In en, this message translates to:
  /// **'{n} stations without a response'**
  String eventMwwSkipNoResponse({required Object n});

  /// event.mww_skip_out_of_range
  ///
  /// In en, this message translates to:
  /// **'{n} stations beyond 5°–90°'**
  String eventMwwSkipOutOfRange({required Object n});

  /// event.mww_skip_record_starts_late
  ///
  /// In en, this message translates to:
  /// **'{n} stations with records starting too late'**
  String eventMwwSkipRecordStartsLate({required Object n});

  /// event.mww_skip_record_too_short
  ///
  /// In en, this message translates to:
  /// **'{n} stations with records too short'**
  String eventMwwSkipRecordTooShort({required Object n});

  /// event.mww_skip_separator
  ///
  /// In en, this message translates to:
  /// **'; '**
  String get eventMwwSkipSeparator;

  /// event.mww_skip_wrong_band
  ///
  /// In en, this message translates to:
  /// **'{n} stations not broadband seismometers'**
  String eventMwwSkipWrongBand({required Object n});

  /// event.need_picks
  ///
  /// In en, this message translates to:
  /// **'Locating needs at least 4 picks on 3 stations (now {picks} picks on {stations})'**
  String eventNeedPicks({required Object picks, required Object stations});

  /// event.no_channels
  ///
  /// In en, this message translates to:
  /// **'This event has no channels'**
  String get eventNoChannels;

  /// event.no_data
  ///
  /// In en, this message translates to:
  /// **'No data for: {channels}'**
  String eventNoData({required Object channels});

  /// event.no_earthquake
  ///
  /// In en, this message translates to:
  /// **'No earthquake detected in this window ({rejected} picks left unassociated)'**
  String eventNoEarthquake({required Object rejected});

  /// event.no_earthquake_missing
  ///
  /// In en, this message translates to:
  /// **'No earthquake detected in this window ({rejected} picks left unassociated). No data for: {channels}'**
  String eventNoEarthquakeMissing({
    required Object channels,
    required Object rejected,
  });

  /// event.no_events_dir
  ///
  /// In en, this message translates to:
  /// **'No event folder is set, so events can\'\'t be saved or opened'**
  String get eventNoEventsDir;

  /// event.no_magnitude
  ///
  /// In en, this message translates to:
  /// **'No magnitude: station responses or amplitudes are missing'**
  String get eventNoMagnitude;

  /// event.no_station_coordinates
  ///
  /// In en, this message translates to:
  /// **'Station coordinates are missing, so the event can\'\'t be located'**
  String get eventNoStationCoordinates;

  /// event.no_stations_for_tables
  ///
  /// In en, this message translates to:
  /// **'No stations to build travel-time tables for'**
  String get eventNoStationsForTables;

  /// event.no_such_event
  ///
  /// In en, this message translates to:
  /// **'No such event: {id}'**
  String eventNoSuchEvent({required Object id});

  /// event.no_such_pick
  ///
  /// In en, this message translates to:
  /// **'That pick no longer exists'**
  String get eventNoSuchPick;

  /// event.nothing_to_redo
  ///
  /// In en, this message translates to:
  /// **'Nothing to redo'**
  String get eventNothingToRedo;

  /// event.nothing_to_undo
  ///
  /// In en, this message translates to:
  /// **'Nothing to undo'**
  String get eventNothingToUndo;

  /// event.open_analyze_window
  ///
  /// In en, this message translates to:
  /// **'Open an analysis window first'**
  String get eventOpenAnalyzeWindow;

  /// event.open_failed
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t open {name}: {text}'**
  String eventOpenFailed({required Object name, required Object text});

  /// event.opened
  ///
  /// In en, this message translates to:
  /// **'Opened {name}'**
  String eventOpened({required Object name});

  /// event.origin_stale
  ///
  /// In en, this message translates to:
  /// **'Picks changed; the result may be out of date'**
  String get eventOriginStale;

  /// event.other_model
  ///
  /// In en, this message translates to:
  /// **'Located in {model}, another region\'\'s model, which fits the picks better: misfit {misfit} s ({chosenModel} {chosenMisfit} s)'**
  String eventOtherModel({
    required Object chosenMisfit,
    required Object chosenModel,
    required Object misfit,
    required Object model,
  });

  /// event.other_model_only
  ///
  /// In en, this message translates to:
  /// **'Located in {model}, another region\'\'s model: misfit {misfit} s ({chosenModel} found no solution)'**
  String eventOtherModelOnly({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  });

  /// event.other_model_outside
  ///
  /// In en, this message translates to:
  /// **'The stations lie outside the area of {chosenModel}; located in {model}, the model of their region (misfit {misfit} s)'**
  String eventOtherModelOutside({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  });

  /// event.picker_model
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t load the picker model ({path}): {text}'**
  String eventPickerModel({required Object path, required Object text});

  /// event.picker_not_built
  ///
  /// In en, this message translates to:
  /// **'The picker isn\'\'t ready yet'**
  String get eventPickerNotBuilt;

  /// event.polarity_cycle (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Polarity {value}; tap to cycle ▲ ▼ ?'**
  String eventPolarityCycle({required Object value});

  /// event.region_generic
  ///
  /// In en, this message translates to:
  /// **'Generic'**
  String get eventRegionGeneric;

  /// event.region_global
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get eventRegionGlobal;

  /// event.region_india
  ///
  /// In en, this message translates to:
  /// **'India'**
  String get eventRegionIndia;

  /// event.region_italy
  ///
  /// In en, this message translates to:
  /// **'Italy'**
  String get eventRegionItaly;

  /// event.region_japan
  ///
  /// In en, this message translates to:
  /// **'Japan'**
  String get eventRegionJapan;

  /// event.region_taiwan
  ///
  /// In en, this message translates to:
  /// **'Taiwan'**
  String get eventRegionTaiwan;

  /// event.region_usa
  ///
  /// In en, this message translates to:
  /// **'USA'**
  String get eventRegionUsa;

  /// event.relocate
  ///
  /// In en, this message translates to:
  /// **'Relocate'**
  String get eventRelocate;

  /// event.save_failed
  ///
  /// In en, this message translates to:
  /// **'Couldn\'\'t save: {text}'**
  String eventSaveFailed({required Object text});

  /// event.saved
  ///
  /// In en, this message translates to:
  /// **'Saved: {path}'**
  String eventSaved({required Object path});

  /// event.tables_build
  ///
  /// In en, this message translates to:
  /// **'Build'**
  String get eventTablesBuild;

  /// event.unknown_catalog_id
  ///
  /// In en, this message translates to:
  /// **'This event is not in the catalogue ({id})'**
  String eventUnknownCatalogId({required Object id});

  /// event.unknown_model
  ///
  /// In en, this message translates to:
  /// **'Unknown velocity model: {name}'**
  String eventUnknownModel({required Object name});

  /// event.waveform_fit_cc_tip
  ///
  /// In en, this message translates to:
  /// **'Correlation of observed and synthetic (CC): ✓ from 0.6, ⚠ from 0.3, ✕ below 0.3'**
  String get eventWaveformFitCcTip;

  /// event.waveform_fit_meta
  ///
  /// In en, this message translates to:
  /// **'Displacement, amplitude normalised per station · {lo}–{hi} Hz'**
  String eventWaveformFitMeta({required Object hi, required Object lo});

  /// event.waveform_fit_not_saved
  ///
  /// In en, this message translates to:
  /// **'Waveform fits were not saved with this event; relocate to generate.'**
  String get eventWaveformFitNotSaved;

  /// event.waveform_fit_obs
  ///
  /// In en, this message translates to:
  /// **'Observed'**
  String get eventWaveformFitObs;

  /// event.waveform_fit_row_tip
  ///
  /// In en, this message translates to:
  /// **'{station}: distance {dist} km, azimuth {az}°, time shift {shift} s'**
  String eventWaveformFitRowTip({
    required Object az,
    required Object dist,
    required Object shift,
    required Object station,
  });

  /// event.waveform_fit_syn
  ///
  /// In en, this message translates to:
  /// **'Synthetic'**
  String get eventWaveformFitSyn;

  /// event.waveform_fit_title
  ///
  /// In en, this message translates to:
  /// **'Waveform Fitting'**
  String get eventWaveformFitTitle;

  /// event.waveform_fit_unavailable
  ///
  /// In en, this message translates to:
  /// **'No waveform fits'**
  String get eventWaveformFitUnavailable;

  /// event.weight_cycle (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Weight {value}; tap to cycle 0–4'**
  String eventWeightCycle({required Object value});

  /// event.wphase_centroid_depth
  ///
  /// In en, this message translates to:
  /// **'centroid depth {depth} km'**
  String eventWphaseCentroidDepth({required Object depth});

  /// event.wphase_label
  ///
  /// In en, this message translates to:
  /// **'W phase'**
  String get eventWphaseLabel;

  /// event.wphase_misfit
  ///
  /// In en, this message translates to:
  /// **'misfit'**
  String get eventWphaseMisfit;

  /// eventpanel.beachball_label
  ///
  /// In en, this message translates to:
  /// **'Focal mechanism NP1 {strike}/{dip}/{rake}'**
  String eventpanelBeachballLabel({
    required Object dip,
    required Object rake,
    required Object strike,
  });

  /// eventpanel.collapse
  ///
  /// In en, this message translates to:
  /// **'Collapse the event panel'**
  String get eventpanelCollapse;

  /// eventpanel.copy_phases
  ///
  /// In en, this message translates to:
  /// **'{p}P/{s}S ({n} sta)'**
  String eventpanelCopyPhases({
    required Object n,
    required Object p,
    required Object s,
  });

  /// eventpanel.depth
  ///
  /// In en, this message translates to:
  /// **'depth {depth}'**
  String eventpanelDepth({required Object depth});

  /// eventpanel.depth_fixed
  ///
  /// In en, this message translates to:
  /// **'{depth} (fixed)'**
  String eventpanelDepthFixed({required Object depth});

  /// eventpanel.depth_fixed_hint
  ///
  /// In en, this message translates to:
  /// **'The stations are too far from the epicentre to resolve the depth, so it was held fixed'**
  String get eventpanelDepthFixedHint;

  /// eventpanel.depth_fixed_short
  ///
  /// In en, this message translates to:
  /// **'fixed'**
  String get eventpanelDepthFixedShort;

  /// eventpanel.depth_phases
  ///
  /// In en, this message translates to:
  /// **'{depth} (depth phases)'**
  String eventpanelDepthPhases({required Object depth});

  /// eventpanel.depth_phases_hint
  ///
  /// In en, this message translates to:
  /// **'The depth was measured from the pP and sP depth phases at distant stations'**
  String get eventpanelDepthPhasesHint;

  /// eventpanel.depth_phases_measured_hint
  ///
  /// In en, this message translates to:
  /// **'Measured from the pP and sP depth phases at {count} distant stations, ±{error} km'**
  String eventpanelDepthPhasesMeasuredHint({
    required Object count,
    required Object error,
  });

  /// eventpanel.depth_phases_short
  ///
  /// In en, this message translates to:
  /// **'depth phases'**
  String get eventpanelDepthPhasesShort;

  /// eventpanel.depth_prior
  ///
  /// In en, this message translates to:
  /// **'{depth} (regional seismicity)'**
  String eventpanelDepthPrior({required Object depth});

  /// eventpanel.depth_prior_hint
  ///
  /// In en, this message translates to:
  /// **'The stations are too far from the epicentre for the arrival times to resolve the depth; it is held at the median depth of past earthquakes here (ISC default-depth method)'**
  String get eventpanelDepthPriorHint;

  /// eventpanel.depth_prior_short
  ///
  /// In en, this message translates to:
  /// **'regional seismicity'**
  String get eventpanelDepthPriorShort;

  /// eventpanel.depth_user
  ///
  /// In en, this message translates to:
  /// **'{depth} (fixed manually)'**
  String eventpanelDepthUser({required Object depth});

  /// eventpanel.depth_user_hint
  ///
  /// In en, this message translates to:
  /// **'The depth was fixed manually'**
  String get eventpanelDepthUserHint;

  /// eventpanel.depth_user_short
  ///
  /// In en, this message translates to:
  /// **'fixed manually'**
  String get eventpanelDepthUserShort;

  /// eventpanel.details
  ///
  /// In en, this message translates to:
  /// **'Parameters'**
  String get eventpanelDetails;

  /// eventpanel.empty
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get eventpanelEmpty;

  /// eventpanel.exit
  ///
  /// In en, this message translates to:
  /// **'Exit event'**
  String get eventpanelExit;

  /// eventpanel.exit_tip
  ///
  /// In en, this message translates to:
  /// **'Exit the current event and restore your previous channels'**
  String get eventpanelExitTip;

  /// eventpanel.expand
  ///
  /// In en, this message translates to:
  /// **'Expand the event panel'**
  String get eventpanelExpand;

  /// eventpanel.export
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get eventpanelExport;

  /// eventpanel.menu
  ///
  /// In en, this message translates to:
  /// **'Event menu'**
  String get eventpanelMenu;

  /// eventpanel.new
  ///
  /// In en, this message translates to:
  /// **'New event'**
  String get eventpanelNew;

  /// eventpanel.no_magnitude_yet
  ///
  /// In en, this message translates to:
  /// **'No magnitude'**
  String get eventpanelNoMagnitudeYet;

  /// eventpanel.open_saved
  ///
  /// In en, this message translates to:
  /// **'Open saved…'**
  String get eventpanelOpenSaved;

  /// eventpanel.reference
  ///
  /// In en, this message translates to:
  /// **'Catalogue reference'**
  String get eventpanelReference;

  /// eventpanel.save
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get eventpanelSave;

  /// eventpanel.saved
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get eventpanelSaved;

  /// eventpanel.settings
  ///
  /// In en, this message translates to:
  /// **'Solver'**
  String get eventpanelSettings;

  /// eventpanel.tab_arrivals
  ///
  /// In en, this message translates to:
  /// **'Arrivals'**
  String get eventpanelTabArrivals;

  /// eventpanel.tab_overview
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get eventpanelTabOverview;

  /// eventpanel.tab_picks
  ///
  /// In en, this message translates to:
  /// **'Picks'**
  String get eventpanelTabPicks;

  /// eventpanel.title
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get eventpanelTitle;

  /// eventpanel.unsaved
  ///
  /// In en, this message translates to:
  /// **'Unsaved'**
  String get eventpanelUnsaved;

  /// events.associate_all
  ///
  /// In en, this message translates to:
  /// **'Associate all'**
  String get eventsAssociateAll;

  /// events.auto
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get eventsAuto;

  /// events.busy
  ///
  /// In en, this message translates to:
  /// **'A job is running'**
  String get eventsBusy;

  /// events.catalog
  ///
  /// In en, this message translates to:
  /// **'Catalogue'**
  String get eventsCatalog;

  /// events.chip_stale
  ///
  /// In en, this message translates to:
  /// **'Stale'**
  String get eventsChipStale;

  /// events.chip_unlocated
  ///
  /// In en, this message translates to:
  /// **'Not located'**
  String get eventsChipUnlocated;

  /// events.clear
  ///
  /// In en, this message translates to:
  /// **'Clear workspace'**
  String get eventsClear;

  /// events.col_method
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get eventsColMethod;

  /// events.col_probability
  ///
  /// In en, this message translates to:
  /// **'Prob.'**
  String get eventsColProbability;

  /// events.delete_unassociated
  ///
  /// In en, this message translates to:
  /// **'Delete all unassociated picks'**
  String get eventsDeleteUnassociated;

  /// events.detected
  ///
  /// In en, this message translates to:
  /// **'Detected'**
  String get eventsDetected;

  /// events.detected_none (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'No earthquakes detected yet — fetch or import waveforms and tap Auto-pick.'**
  String get eventsDetectedNone;

  /// events.fit_all
  ///
  /// In en, this message translates to:
  /// **'Full span'**
  String get eventsFitAll;

  /// events.focus_wave
  ///
  /// In en, this message translates to:
  /// **'Zoom waveform to this event'**
  String get eventsFocusWave;

  /// events.list
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get eventsList;

  /// events.list_summary
  ///
  /// In en, this message translates to:
  /// **'{events} events'**
  String eventsListSummary({required Object events});

  /// events.menu
  ///
  /// In en, this message translates to:
  /// **'Event list menu'**
  String get eventsMenu;

  /// events.multi_count
  ///
  /// In en, this message translates to:
  /// **'{n} events'**
  String eventsMultiCount({required Object n});

  /// events.next_event
  ///
  /// In en, this message translates to:
  /// **'Next event'**
  String get eventsNextEvent;

  /// events.picks_tip
  ///
  /// In en, this message translates to:
  /// **'{picks} picks · {stations} stations'**
  String eventsPicksTip({required Object picks, required Object stations});

  /// events.prev_event
  ///
  /// In en, this message translates to:
  /// **'Previous event'**
  String get eventsPrevEvent;

  /// events.remove_all
  ///
  /// In en, this message translates to:
  /// **'Remove event and its picks'**
  String get eventsRemoveAll;

  /// events.remove_keep
  ///
  /// In en, this message translates to:
  /// **'Remove event (its picks become unassociated)'**
  String get eventsRemoveKeep;

  /// events.row_menu
  ///
  /// In en, this message translates to:
  /// **'Event menu'**
  String get eventsRowMenu;

  /// events.saved
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get eventsSaved;

  /// events.saved_loading
  ///
  /// In en, this message translates to:
  /// **'Reading the event folder…'**
  String get eventsSavedLoading;

  /// events.saved_none
  ///
  /// In en, this message translates to:
  /// **'No saved events yet.'**
  String get eventsSavedNone;

  /// events.saved_picks
  ///
  /// In en, this message translates to:
  /// **'{n} picks'**
  String eventsSavedPicks({required Object n});

  /// events.saved_refresh
  ///
  /// In en, this message translates to:
  /// **'Reload the event folder'**
  String get eventsSavedRefresh;

  /// events.unassociated
  ///
  /// In en, this message translates to:
  /// **'{count} unassociated picks'**
  String eventsUnassociated({required Object count});

  /// events.unassociated_none
  ///
  /// In en, this message translates to:
  /// **'No unassociated picks'**
  String get eventsUnassociatedNone;

  /// file.append
  ///
  /// In en, this message translates to:
  /// **'Add files'**
  String get fileAppend;

  /// file.append_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Import additional waveform files (MiniSEED, SAC, SEG-Y, SU, JMA CSV, NIED CSV, TXT, CSV) and merge them into the loaded data'**
  String get fileAppendTip;

  /// file.empty_hint (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Supports MiniSEED (.mseed/.seed), SAC (binary & alpha), SEG-Y / SU, JMA strong-motion CSV (UTF-8 / Shift-JIS), NIED K-NET/KiK-net CSV, ObsPy ASCII, CWA / GDMS TXT, and CSV. You can choose several files at once, or drag them in from another app.'**
  String get fileEmptyHint;

  /// file.fit_range
  ///
  /// In en, this message translates to:
  /// **'Full span'**
  String get fileFitRange;

  /// file.fit_range_tip
  ///
  /// In en, this message translates to:
  /// **'Zoom back to the full imported waveform time span'**
  String get fileFitRangeTip;

  /// file.import
  ///
  /// In en, this message translates to:
  /// **'Import waveforms'**
  String get fileImport;

  /// file.import_tip
  ///
  /// In en, this message translates to:
  /// **'Open local seismic files (MiniSEED, SAC, SEG-Y, SU, JMA CSV, NIED CSV, TXT, CSV) to inspect, pick, locate, and analyze'**
  String get fileImportTip;

  /// file.loaded_summary
  ///
  /// In en, this message translates to:
  /// **'{files} files · {channels} channels'**
  String fileLoadedSummary({required Object channels, required Object files});

  /// file.replace
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get fileReplace;

  /// file.replace_tip
  ///
  /// In en, this message translates to:
  /// **'Clear current waveforms and open new local seismic files'**
  String get fileReplaceTip;

  /// files.choose (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Choose files…'**
  String get filesChoose;

  /// files.picker_failed (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Could not open the file picker: {error}'**
  String filesPickerFailed({required Object error});

  /// files.read_failed (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Could not read {name}: {error}'**
  String filesReadFailed({required Object error, required Object name});

  /// files.reading (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Reading files…'**
  String get filesReading;

  /// files.save_to_device (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Save to device…'**
  String get filesSaveToDevice;

  /// files.saved (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Saved {name}'**
  String filesSaved({required Object name});

  /// files.share (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Share file…'**
  String get filesShare;

  /// files.share_failed (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Could not share: {error}'**
  String filesShareFailed({required Object error});

  /// files.share_image (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Share image…'**
  String get filesShareImage;

  /// files.share_log (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Share log file…'**
  String get filesShareLog;

  /// filter.bandpass_hz
  ///
  /// In en, this message translates to:
  /// **'Band-pass {low}–{high} Hz'**
  String filterBandpassHz({required Object high, required Object low});

  /// filter.causal_short
  ///
  /// In en, this message translates to:
  /// **'1-way'**
  String get filterCausalShort;

  /// filter.highpass_hz
  ///
  /// In en, this message translates to:
  /// **'High-pass {low} Hz'**
  String filterHighpassHz({required Object low});

  /// filter.lowpass_hz
  ///
  /// In en, this message translates to:
  /// **'Low-pass {high} Hz'**
  String filterLowpassHz({required Object high});

  /// filter.none
  ///
  /// In en, this message translates to:
  /// **'No filter'**
  String get filterNone;

  /// filter.order_short
  ///
  /// In en, this message translates to:
  /// **'O{n}'**
  String filterOrderShort({required Object n});

  /// filter.zero_phase_short
  ///
  /// In en, this message translates to:
  /// **'2-way'**
  String get filterZeroPhaseShort;

  /// gesture.arm (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Tap P or S, then a trace'**
  String get gestureArm;

  /// gesture.arm_does (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Place a pick'**
  String get gestureArmDoes;

  /// gesture.box (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Long-press, then drag'**
  String get gestureBox;

  /// gesture.box_does (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Zoom into the time you drag over'**
  String get gestureBoxDoes;

  /// gesture.double_tap_label (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Double-tap a row label'**
  String get gestureDoubleTapLabel;

  /// gesture.double_tap_label_does (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Show it in the helicorder'**
  String get gestureDoubleTapLabelDoes;

  /// gesture.drag_pick (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Drag the selected pick marker'**
  String get gestureDragPick;

  /// gesture.drag_pick_does (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Move the arrival'**
  String get gestureDragPickDoes;

  /// gesture.hold (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Hold with one finger'**
  String get gestureHold;

  /// gesture.hold_does (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Crosshair and readout follow your finger'**
  String get gestureHoldDoes;

  /// gesture.long_press (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Long-press without moving'**
  String get gestureLongPress;

  /// gesture.long_press_does (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Open the menu of a row, pick or station'**
  String get gestureLongPressDoes;

  /// gesture.pan (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Drag sideways with one finger'**
  String get gesturePan;

  /// gesture.pan_does (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Move through time'**
  String get gesturePanDoes;

  /// gesture.pinch (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Pinch with two fingers'**
  String get gesturePinch;

  /// gesture.pinch_does (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Zoom the time around your fingers'**
  String get gesturePinchDoes;

  /// gesture.scroll (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Drag up or down with one finger'**
  String get gestureScroll;

  /// gesture.scroll_does (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Scroll the rows'**
  String get gestureScrollDoes;

  /// gesture.tap_label (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Tap a row label'**
  String get gestureTapLabel;

  /// gesture.tap_label_does (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Select or deselect the row'**
  String get gestureTapLabelDoes;

  /// gesture.tap_pick (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Tap a pick marker'**
  String get gestureTapPick;

  /// gesture.tap_pick_does (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Select the pick and show its actions'**
  String get gestureTapPickDoes;

  /// gesture.tap_plot (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Tap a trace'**
  String get gestureTapPlot;

  /// gesture.tap_plot_does (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Select only that row and leave the crosshair there'**
  String get gestureTapPlotDoes;

  /// gesture.title (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Gestures'**
  String get gestureTitle;

  /// heli.analyze_selection
  ///
  /// In en, this message translates to:
  /// **'Analyze {time} in Manual'**
  String heliAnalyzeSelection({required Object time});

  /// heli.at_now
  ///
  /// In en, this message translates to:
  /// **'Already at the latest time'**
  String get heliAtNow;

  /// heli.axis_minutes
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get heliAxisMinutes;

  /// heli.back (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Earlier by a quarter of the span'**
  String get heliBack;

  /// heli.channel
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get heliChannel;

  /// heli.channel_none
  ///
  /// In en, this message translates to:
  /// **'Choose channel'**
  String get heliChannelNone;

  /// heli.click_hint (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Tap to mark time · Double-tap to analyze in Manual mode'**
  String get heliClickHint;

  /// heli.filter
  ///
  /// In en, this message translates to:
  /// **'Helicorder filter (separate from the wave pane)'**
  String get heliFilter;

  /// heli.follow
  ///
  /// In en, this message translates to:
  /// **'Follow selected row'**
  String get heliFollow;

  /// heli.follow_tip
  ///
  /// In en, this message translates to:
  /// **'When on, the channel follows the first selected wave row'**
  String get heliFollowTip;

  /// heli.forward (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Later by a quarter of the span'**
  String get heliForward;

  /// heli.header_amplitude
  ///
  /// In en, this message translates to:
  /// **'Amplitude ±{half} {unit} per line, clipped at ±{clip}'**
  String heliHeaderAmplitude({
    required Object clip,
    required Object half,
    required Object unit,
  });

  /// heli.header_line
  ///
  /// In en, this message translates to:
  /// **'{n} min per line'**
  String heliHeaderLine({required Object n});

  /// heli.hours
  ///
  /// In en, this message translates to:
  /// **'{n} h'**
  String heliHours({required Object n});

  /// heli.line_length
  ///
  /// In en, this message translates to:
  /// **'Line length'**
  String get heliLineLength;

  /// heli.minutes
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String heliMinutes({required Object n});

  /// heli.no_data
  ///
  /// In en, this message translates to:
  /// **'No data for {channel} in this span'**
  String heliNoData({required Object channel});

  /// heli.now
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get heliNow;

  /// heli.now_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Back to now'**
  String get heliNowTip;

  /// heli.span
  ///
  /// In en, this message translates to:
  /// **'Total span'**
  String get heliSpan;

  /// heli.waiting
  ///
  /// In en, this message translates to:
  /// **'Choose a channel.'**
  String get heliWaiting;

  /// history.ago_12h
  ///
  /// In en, this message translates to:
  /// **'12h ago'**
  String get historyAgo12h;

  /// history.ago_15m
  ///
  /// In en, this message translates to:
  /// **'15m ago'**
  String get historyAgo15m;

  /// history.ago_1h
  ///
  /// In en, this message translates to:
  /// **'1h ago'**
  String get historyAgo1h;

  /// history.ago_24h
  ///
  /// In en, this message translates to:
  /// **'24h ago'**
  String get historyAgo24h;

  /// history.ago_30m
  ///
  /// In en, this message translates to:
  /// **'30m ago'**
  String get historyAgo30m;

  /// history.ago_3h
  ///
  /// In en, this message translates to:
  /// **'3h ago'**
  String get historyAgo3h;

  /// history.duration
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get historyDuration;

  /// history.eta_estimating
  ///
  /// In en, this message translates to:
  /// **'Estimating remaining time…'**
  String get historyEtaEstimating;

  /// history.eta_minutes
  ///
  /// In en, this message translates to:
  /// **'~{m}m {s}s remaining'**
  String historyEtaMinutes({required Object m, required Object s});

  /// history.eta_seconds
  ///
  /// In en, this message translates to:
  /// **'~{s}s remaining'**
  String historyEtaSeconds({required Object s});

  /// history.eta_soon
  ///
  /// In en, this message translates to:
  /// **'Almost done'**
  String get historyEtaSoon;

  /// history.fetch
  ///
  /// In en, this message translates to:
  /// **'Fetch'**
  String get historyFetch;

  /// history.fit_range_tip
  ///
  /// In en, this message translates to:
  /// **'Zoom back to the full fetched historical time span'**
  String get historyFitRangeTip;

  /// history.loaded_summary
  ///
  /// In en, this message translates to:
  /// **'History · {channels} channels'**
  String historyLoadedSummary({required Object channels});

  /// history.loading
  ///
  /// In en, this message translates to:
  /// **'Fetching historical waveforms from FDSN…'**
  String get historyLoading;

  /// history.loading_short
  ///
  /// In en, this message translates to:
  /// **'Fetching…'**
  String get historyLoadingShort;

  /// history.map_box_select
  ///
  /// In en, this message translates to:
  /// **'Box'**
  String get historyMapBoxSelect;

  /// history.map_box_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Drag a rectangle on the map to select multiple stations'**
  String get historyMapBoxTip;

  /// history.map_hint_box (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Drag a box to select stations inside; tap Box again to pan'**
  String get historyMapHintBox;

  /// history.map_hint_click (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Tap stations to toggle selection, or tap Box and drag'**
  String get historyMapHintClick;

  /// history.map_legend_selected
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get historyMapLegendSelected;

  /// history.map_legend_verified
  ///
  /// In en, this message translates to:
  /// **'Available ({n})'**
  String historyMapLegendVerified({required Object n});

  /// history.map_reset_view
  ///
  /// In en, this message translates to:
  /// **'Taiwan'**
  String get historyMapResetView;

  /// history.map_scan_none
  ///
  /// In en, this message translates to:
  /// **'No waveforms available in this area & window'**
  String get historyMapScanNone;

  /// history.map_scanning
  ///
  /// In en, this message translates to:
  /// **'Scanning…'**
  String get historyMapScanning;

  /// history.map_select_available
  ///
  /// In en, this message translates to:
  /// **'Select available ({n})'**
  String historyMapSelectAvailable({required Object n});

  /// history.map_view_japan
  ///
  /// In en, this message translates to:
  /// **'Japan'**
  String get historyMapViewJapan;

  /// history.map_zoom_in_hint
  ///
  /// In en, this message translates to:
  /// **'Zoom in to a region (e.g. Taiwan, Japan) to show stations with waveforms'**
  String get historyMapZoomInHint;

  /// history.none_loaded
  ///
  /// In en, this message translates to:
  /// **'No historical data fetched'**
  String get historyNoneLoaded;

  /// history.picker_list
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get historyPickerList;

  /// history.picker_map
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get historyPickerMap;

  /// history.picker_mode
  ///
  /// In en, this message translates to:
  /// **'Selection mode'**
  String get historyPickerMode;

  /// history.reason_empty
  ///
  /// In en, this message translates to:
  /// **'No samples in the window'**
  String get historyReasonEmpty;

  /// history.reason_error
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get historyReasonError;

  /// history.reason_http
  ///
  /// In en, this message translates to:
  /// **'HTTP {status}'**
  String historyReasonHttp({required Object status});

  /// history.reason_no_channels
  ///
  /// In en, this message translates to:
  /// **'No usable channels in the station service'**
  String get historyReasonNoChannels;

  /// history.reason_no_data
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get historyReasonNoData;

  /// history.reason_no_data_status
  ///
  /// In en, this message translates to:
  /// **'No data (HTTP {status})'**
  String historyReasonNoDataStatus({required Object status});

  /// history.reason_ok
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get historyReasonOk;

  /// history.reason_timeout
  ///
  /// In en, this message translates to:
  /// **'Timed out'**
  String get historyReasonTimeout;

  /// history.reason_transport
  ///
  /// In en, this message translates to:
  /// **'Connection failed'**
  String get historyReasonTransport;

  /// history.report_fallback
  ///
  /// In en, this message translates to:
  /// **'{n} stations from another source'**
  String historyReportFallback({required Object n});

  /// history.report_missing
  ///
  /// In en, this message translates to:
  /// **'{n} stations without data'**
  String historyReportMissing({required Object n});

  /// history.report_none
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get historyReportNone;

  /// history.report_tip
  ///
  /// In en, this message translates to:
  /// **'Sources tried per station, and why they gave nothing'**
  String get historyReportTip;

  /// history.report_title
  ///
  /// In en, this message translates to:
  /// **'Fetch result · {loaded}/{requested} stations with data'**
  String historyReportTitle({
    required Object loaded,
    required Object requested,
  });

  /// history.report_via
  ///
  /// In en, this message translates to:
  /// **'Loaded from {source} instead'**
  String historyReportVia({required Object source});

  /// history.span_10m
  ///
  /// In en, this message translates to:
  /// **'10 min'**
  String get historySpan10m;

  /// history.span_1h
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get historySpan1h;

  /// history.span_2h
  ///
  /// In en, this message translates to:
  /// **'2 hours'**
  String get historySpan2h;

  /// history.span_30m
  ///
  /// In en, this message translates to:
  /// **'30 min'**
  String get historySpan30m;

  /// history.span_5m
  ///
  /// In en, this message translates to:
  /// **'5 min'**
  String get historySpan5m;

  /// history.span_6h
  ///
  /// In en, this message translates to:
  /// **'6 hr'**
  String get historySpan6h;

  /// history.stage_discovering
  ///
  /// In en, this message translates to:
  /// **'Querying station & channel list…'**
  String get historyStageDiscovering;

  /// history.stage_fallback
  ///
  /// In en, this message translates to:
  /// **'Trying other sources for stations without data…'**
  String get historyStageFallback;

  /// history.stage_responses
  ///
  /// In en, this message translates to:
  /// **'Fetching instrument responses…'**
  String get historyStageResponses;

  /// history.start_time
  ///
  /// In en, this message translates to:
  /// **'History start time'**
  String get historyStartTime;

  /// history.stations_btn
  ///
  /// In en, this message translates to:
  /// **'Stations · {n}'**
  String historyStationsBtn({required Object n});

  /// history.stations_clear
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get historyStationsClear;

  /// history.stations_empty
  ///
  /// In en, this message translates to:
  /// **'No matching stations'**
  String get historyStationsEmpty;

  /// history.stations_none
  ///
  /// In en, this message translates to:
  /// **'Select stations'**
  String get historyStationsNone;

  /// history.stations_refresh
  ///
  /// In en, this message translates to:
  /// **'Reload station list'**
  String get historyStationsRefresh;

  /// history.stations_search
  ///
  /// In en, this message translates to:
  /// **'Search source, station, name…'**
  String get historyStationsSearch;

  /// history.stations_select_all
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get historyStationsSelectAll;

  /// history.stations_selected_summary
  ///
  /// In en, this message translates to:
  /// **'{stations} stations selected from {sources} sources'**
  String historyStationsSelectedSummary({
    required Object sources,
    required Object stations,
  });

  /// history.time_quick
  ///
  /// In en, this message translates to:
  /// **'Quick jump'**
  String get historyTimeQuick;

  /// history.time_step_next
  ///
  /// In en, this message translates to:
  /// **'Shift window forward'**
  String get historyTimeStepNext;

  /// history.time_step_prev
  ///
  /// In en, this message translates to:
  /// **'Shift window back'**
  String get historyTimeStepPrev;

  /// input.keyboard_only (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Shortcuts are for a hardware keyboard connected to this device.'**
  String get inputKeyboardOnly;

  /// inspector.build_tables
  ///
  /// In en, this message translates to:
  /// **'Build 3-D travel-time tables'**
  String get inspectorBuildTables;

  /// inspector.copied
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get inspectorCopied;

  /// inspector.copy_summary
  ///
  /// In en, this message translates to:
  /// **'Copy summary'**
  String get inspectorCopySummary;

  /// inspector.depth
  ///
  /// In en, this message translates to:
  /// **'Depth'**
  String get inspectorDepth;

  /// inspector.dmin
  ///
  /// In en, this message translates to:
  /// **'DMIN (nearest station)'**
  String get inspectorDmin;

  /// inspector.erh
  ///
  /// In en, this message translates to:
  /// **'ERH (horizontal error)'**
  String get inspectorErh;

  /// inspector.erz
  ///
  /// In en, this message translates to:
  /// **'ERZ (depth error)'**
  String get inspectorErz;

  /// inspector.gap
  ///
  /// In en, this message translates to:
  /// **'GAP (azimuthal gap)'**
  String get inspectorGap;

  /// inspector.model
  ///
  /// In en, this message translates to:
  /// **'Velocity model'**
  String get inspectorModel;

  /// inspector.phases
  ///
  /// In en, this message translates to:
  /// **'Phases'**
  String get inspectorPhases;

  /// inspector.pick_auto
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get inspectorPickAuto;

  /// inspector.pick_delete
  ///
  /// In en, this message translates to:
  /// **'Delete pick'**
  String get inspectorPickDelete;

  /// inspector.quality
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get inspectorQuality;

  /// inspector.result_origin
  ///
  /// In en, this message translates to:
  /// **'{lat} N {lon} E · depth {depth}'**
  String inspectorResultOrigin({
    required Object depth,
    required Object lat,
    required Object lon,
  });

  /// inspector.result_picks
  ///
  /// In en, this message translates to:
  /// **'{picks} picks · {stations} stations'**
  String inspectorResultPicks({
    required Object picks,
    required Object stations,
  });

  /// inspector.rms
  ///
  /// In en, this message translates to:
  /// **'RMS residual'**
  String get inspectorRms;

  /// inspector.run_auto
  ///
  /// In en, this message translates to:
  /// **'Auto-pick'**
  String get inspectorRunAuto;

  /// inspector.show_on_map
  ///
  /// In en, this message translates to:
  /// **'Show on map'**
  String get inspectorShowOnMap;

  /// inspector.station_terms
  ///
  /// In en, this message translates to:
  /// **'Station terms'**
  String get inspectorStationTerms;

  /// inspector.stations
  ///
  /// In en, this message translates to:
  /// **'Stations'**
  String get inspectorStations;

  /// inspector.step_locate
  ///
  /// In en, this message translates to:
  /// **'Locate'**
  String get inspectorStepLocate;

  /// inspector.step_magnitude
  ///
  /// In en, this message translates to:
  /// **'Magnitude'**
  String get inspectorStepMagnitude;

  /// inspector.step_pick
  ///
  /// In en, this message translates to:
  /// **'Pick'**
  String get inspectorStepPick;

  /// inspector.tables_failed
  ///
  /// In en, this message translates to:
  /// **'{failed} failed'**
  String inspectorTablesFailed({required Object failed});

  /// inspector.tables_needed
  ///
  /// In en, this message translates to:
  /// **'No tables yet, so Locate will use the 1-D model'**
  String get inspectorTablesNeeded;

  /// inspector.tables_progress
  ///
  /// In en, this message translates to:
  /// **'Travel-time tables: {ready} of {requested} stations ready'**
  String inspectorTablesProgress({
    required Object ready,
    required Object requested,
  });

  /// inspector.unreliable_errors
  ///
  /// In en, this message translates to:
  /// **'Unreliable location: errors undetermined'**
  String get inspectorUnreliableErrors;

  /// inspector.unreliable_rms
  ///
  /// In en, this message translates to:
  /// **'Unreliable location: RMS too large'**
  String get inspectorUnreliableRms;

  /// inspector.velocity_model
  ///
  /// In en, this message translates to:
  /// **'Velocity model'**
  String get inspectorVelocityModel;

  /// intake.desk_release (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Release to load the waveform files; for response files, then choose to use them for now or save them'**
  String get intakeDeskRelease;

  /// intake.failed (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Could not receive the files: {error}'**
  String intakeFailed({required Object error});

  /// intake.folder_unreadable (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Could not read the dropped folder {name}; drag the files in it instead'**
  String intakeFolderUnreadable({required Object name});

  /// intake.too_much (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Too many or too large files, so none was imported. At most {files} files and {megabytes} MB at a time.'**
  String intakeTooMuch({required Object files, required Object megabytes});

  /// job.associating
  ///
  /// In en, this message translates to:
  /// **'Associating picks'**
  String get jobAssociating;

  /// job.cancel
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get jobCancel;

  /// job.centroid
  ///
  /// In en, this message translates to:
  /// **'Centroid depth search'**
  String get jobCentroid;

  /// job.channels
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} channels'**
  String jobChannels({required Object done, required Object total});

  /// job.depth_phases
  ///
  /// In en, this message translates to:
  /// **'Stacking depth phases'**
  String get jobDepthPhases;

  /// job.far_picking
  ///
  /// In en, this message translates to:
  /// **'Picking distant stations'**
  String get jobFarPicking;

  /// job.far_repicking
  ///
  /// In en, this message translates to:
  /// **'Picking distant stations again'**
  String get jobFarRepicking;

  /// job.global_adding
  ///
  /// In en, this message translates to:
  /// **'Adding global stations'**
  String get jobGlobalAdding;

  /// job.global_query
  ///
  /// In en, this message translates to:
  /// **'Querying global stations'**
  String get jobGlobalQuery;

  /// job.greens
  ///
  /// In en, this message translates to:
  /// **'Green\'\'s functions'**
  String get jobGreens;

  /// job.loading
  ///
  /// In en, this message translates to:
  /// **'Loading waveforms'**
  String get jobLoading;

  /// job.locating
  ///
  /// In en, this message translates to:
  /// **'Locating'**
  String get jobLocating;

  /// job.magnitudes
  ///
  /// In en, this message translates to:
  /// **'Computing magnitudes'**
  String get jobMagnitudes;

  /// job.model
  ///
  /// In en, this message translates to:
  /// **'Loading picker model'**
  String get jobModel;

  /// job.picking
  ///
  /// In en, this message translates to:
  /// **'Auto-picking'**
  String get jobPicking;

  /// job.stations
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} stations'**
  String jobStations({required Object done, required Object total});

  /// keys.associate
  ///
  /// In en, this message translates to:
  /// **'Add the highlighted pick to the current event'**
  String get keysAssociate;

  /// keys.back
  ///
  /// In en, this message translates to:
  /// **'Back in history'**
  String get keysBack;

  /// keys.click_to_record
  ///
  /// In en, this message translates to:
  /// **'Click to record a new shortcut'**
  String get keysClickToRecord;

  /// keys.conflict
  ///
  /// In en, this message translates to:
  /// **'\"{key}\" is already assigned to \"{action}\". Choose another key.'**
  String keysConflict({required Object action, required Object key});

  /// keys.customised
  ///
  /// In en, this message translates to:
  /// **'Customised'**
  String get keysCustomised;

  /// keys.delete
  ///
  /// In en, this message translates to:
  /// **'Delete the highlighted pick'**
  String get keysDelete;

  /// keys.escape
  ///
  /// In en, this message translates to:
  /// **'Close menu or dialog → cancel drag → disarm P/S → clear selection'**
  String get keysEscape;

  /// keys.filter
  ///
  /// In en, this message translates to:
  /// **'Filter on / off'**
  String get keysFilter;

  /// keys.goto
  ///
  /// In en, this message translates to:
  /// **'Go to time'**
  String get keysGoto;

  /// keys.group_global
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get keysGroupGlobal;

  /// keys.group_helicorder
  ///
  /// In en, this message translates to:
  /// **'Helicorder'**
  String get keysGroupHelicorder;

  /// keys.group_wave
  ///
  /// In en, this message translates to:
  /// **'Wave pane'**
  String get keysGroupWave;

  /// keys.heli_now
  ///
  /// In en, this message translates to:
  /// **'Back to now'**
  String get keysHeliNow;

  /// keys.heli_scroll_left
  ///
  /// In en, this message translates to:
  /// **'Scroll back a quarter span'**
  String get keysHeliScrollLeft;

  /// keys.heli_scroll_right
  ///
  /// In en, this message translates to:
  /// **'Scroll forward a quarter span'**
  String get keysHeliScrollRight;

  /// keys.kind_particle
  ///
  /// In en, this message translates to:
  /// **'Selected rows: particle motion'**
  String get keysKindParticle;

  /// keys.kind_spectra
  ///
  /// In en, this message translates to:
  /// **'Selected rows: spectra'**
  String get keysKindSpectra;

  /// keys.kind_spectrogram
  ///
  /// In en, this message translates to:
  /// **'Selected rows: spectrogram'**
  String get keysKindSpectrogram;

  /// keys.kind_wave
  ///
  /// In en, this message translates to:
  /// **'Selected rows: wave'**
  String get keysKindWave;

  /// keys.live
  ///
  /// In en, this message translates to:
  /// **'Back to live'**
  String get keysLive;

  /// keys.new
  ///
  /// In en, this message translates to:
  /// **'New empty event, made current'**
  String get keysNew;

  /// keys.pan_left
  ///
  /// In en, this message translates to:
  /// **'Pan back 20%'**
  String get keysPanLeft;

  /// keys.pan_right
  ///
  /// In en, this message translates to:
  /// **'Pan forward 20%'**
  String get keysPanRight;

  /// keys.pick_p (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Place P pick at the crosshair'**
  String get keysPickP;

  /// keys.pick_s (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Place S pick at the crosshair'**
  String get keysPickS;

  /// keys.polarity_down
  ///
  /// In en, this message translates to:
  /// **'Highlighted pick polarity: down ▼'**
  String get keysPolarityDown;

  /// keys.polarity_unknown
  ///
  /// In en, this message translates to:
  /// **'Highlighted pick polarity: unknown ?'**
  String get keysPolarityUnknown;

  /// keys.polarity_up
  ///
  /// In en, this message translates to:
  /// **'Highlighted pick polarity: up ▲'**
  String get keysPolarityUp;

  /// keys.record_hint
  ///
  /// In en, this message translates to:
  /// **'Click a shortcut box to record a new key; press Esc to cancel.'**
  String get keysRecordHint;

  /// keys.recording
  ///
  /// In en, this message translates to:
  /// **'Press keys…'**
  String get keysRecording;

  /// keys.recording_tip
  ///
  /// In en, this message translates to:
  /// **'Press a new key combination, or Esc to cancel'**
  String get keysRecordingTip;

  /// keys.redo
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get keysRedo;

  /// keys.reset_all
  ///
  /// In en, this message translates to:
  /// **'Reset all defaults'**
  String get keysResetAll;

  /// keys.reset_one
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get keysResetOne;

  /// keys.save
  ///
  /// In en, this message translates to:
  /// **'Save the event'**
  String get keysSave;

  /// keys.select_all
  ///
  /// In en, this message translates to:
  /// **'Select all rows'**
  String get keysSelectAll;

  /// keys.select_down
  ///
  /// In en, this message translates to:
  /// **'Select next row'**
  String get keysSelectDown;

  /// keys.select_up
  ///
  /// In en, this message translates to:
  /// **'Select previous row'**
  String get keysSelectUp;

  /// keys.settings
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get keysSettings;

  /// keys.shortcuts
  ///
  /// In en, this message translates to:
  /// **'Keyboard shortcuts'**
  String get keysShortcuts;

  /// keys.unassociate
  ///
  /// In en, this message translates to:
  /// **'Take the highlighted pick out of its event'**
  String get keysUnassociate;

  /// keys.undo
  ///
  /// In en, this message translates to:
  /// **'Undo (picks, origin and magnitudes)'**
  String get keysUndo;

  /// keys.weight
  ///
  /// In en, this message translates to:
  /// **'Weight 0–4 of the highlighted pick'**
  String get keysWeight;

  /// keys.zoom_in
  ///
  /// In en, this message translates to:
  /// **'Zoom in ×2 around centre'**
  String get keysZoomIn;

  /// keys.zoom_out
  ///
  /// In en, this message translates to:
  /// **'Zoom out ×2 around centre'**
  String get keysZoomOut;

  /// lang.en
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get langEn;

  /// lang.ja
  ///
  /// In en, this message translates to:
  /// **'日本語'**
  String get langJa;

  /// lang.ko
  ///
  /// In en, this message translates to:
  /// **'한국어'**
  String get langKo;

  /// lang.zh-CN
  ///
  /// In en, this message translates to:
  /// **'简体中文'**
  String get langZhCN;

  /// lang.zh-TW
  ///
  /// In en, this message translates to:
  /// **'繁體中文'**
  String get langZhTW;

  /// live.alert.label
  ///
  /// In en, this message translates to:
  /// **'Earthquake alert'**
  String get liveAlertLabel;

  /// live.alert.more_tip
  ///
  /// In en, this message translates to:
  /// **'{n} more alerts; dismiss this one to see the next'**
  String liveAlertMoreTip({required Object n});

  /// live.alert.review
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get liveAlertReview;

  /// live.alert.review_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Open this event on the review desk'**
  String get liveAlertReviewTip;

  /// live.events.details
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get liveEventsDetails;

  /// live.events.filter
  ///
  /// In en, this message translates to:
  /// **'Event source'**
  String get liveEventsFilter;

  /// live.events.group_error
  ///
  /// In en, this message translates to:
  /// **'{group}: {text}'**
  String liveEventsGroupError({required Object group, required Object text});

  /// live.events.group_saved
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get liveEventsGroupSaved;

  /// live.events.none_selected (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Tap an event in the list to see its summary'**
  String get liveEventsNoneSelected;

  /// live.events.review
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get liveEventsReview;

  /// live.events.review_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Open this event on the review desk'**
  String get liveEventsReviewTip;

  /// live.events.reviewed
  ///
  /// In en, this message translates to:
  /// **'Reviewed'**
  String get liveEventsReviewed;

  /// live.events.reviewed_tip
  ///
  /// In en, this message translates to:
  /// **'Reviewed: this automatic event was reviewed and saved'**
  String get liveEventsReviewedTip;

  /// live.health.clear_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Tap again to show every station'**
  String get liveHealthClearTip;

  /// live.health.danger
  ///
  /// In en, this message translates to:
  /// **'Failing'**
  String get liveHealthDanger;

  /// live.health.filter_tip
  ///
  /// In en, this message translates to:
  /// **'Show only stations: {state}'**
  String liveHealthFilterTip({required Object state});

  /// live.health.label
  ///
  /// In en, this message translates to:
  /// **'Station health'**
  String get liveHealthLabel;

  /// live.health.lag
  ///
  /// In en, this message translates to:
  /// **'Delayed {s} s'**
  String liveHealthLag({required Object s});

  /// live.health.none
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get liveHealthNone;

  /// live.health.ok
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get liveHealthOk;

  /// live.health.warn
  ///
  /// In en, this message translates to:
  /// **'Degraded'**
  String get liveHealthWarn;

  /// live.shell.open_review
  ///
  /// In en, this message translates to:
  /// **'Open review desk'**
  String get liveShellOpenReview;

  /// live.shell.open_review_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Open the review desk to fetch historical waveforms or import files, then pick, locate and compute magnitudes (live monitoring keeps running)'**
  String get liveShellOpenReviewTip;

  /// live.shell.role_tip
  ///
  /// In en, this message translates to:
  /// **'Live monitoring: streams, the auto monitor and alerts; edit on a review desk'**
  String get liveShellRoleTip;

  /// log.all
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get logAll;

  /// log.autoscroll
  ///
  /// In en, this message translates to:
  /// **'Auto-scroll'**
  String get logAutoscroll;

  /// log.clear
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get logClear;

  /// log.copied
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get logCopied;

  /// log.copy
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get logCopy;

  /// log.empty
  ///
  /// In en, this message translates to:
  /// **'No messages.'**
  String get logEmpty;

  /// log.failed (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'The log is not available: {error}'**
  String logFailed({required Object error});

  /// log.header
  ///
  /// In en, this message translates to:
  /// **'Runtime log'**
  String get logHeader;

  /// log.hint (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Press and hold a line to copy it. Passwords and tokens are masked.'**
  String get logHint;

  /// log.open_folder
  ///
  /// In en, this message translates to:
  /// **'Open log folder'**
  String get logOpenFolder;

  /// log.search
  ///
  /// In en, this message translates to:
  /// **'Filter target or message…'**
  String get logSearch;

  /// log.share_none (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'There is no log file yet'**
  String get logShareNone;

  /// map.auto_hint (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Tap to open this automatic event'**
  String get mapAutoHint;

  /// map.base
  ///
  /// In en, this message translates to:
  /// **'Base map'**
  String get mapBase;

  /// map.base_standard
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get mapBaseStandard;

  /// map.base_streets
  ///
  /// In en, this message translates to:
  /// **'Streets'**
  String get mapBaseStreets;

  /// map.base_terrain
  ///
  /// In en, this message translates to:
  /// **'Terrain'**
  String get mapBaseTerrain;

  /// map.catalog_hint (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Tap to load this earthquake'**
  String get mapCatalogHint;

  /// map.fit_event
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get mapFitEvent;

  /// map.fit_event_tip
  ///
  /// In en, this message translates to:
  /// **'Go to the origin, or to the catalogue reference when there is no origin'**
  String get mapFitEventTip;

  /// map.fit_stations
  ///
  /// In en, this message translates to:
  /// **'All stations'**
  String get mapFitStations;

  /// map.fit_stations_tip
  ///
  /// In en, this message translates to:
  /// **'Zoom to every station'**
  String get mapFitStationsTip;

  /// map.intensity_caption
  ///
  /// In en, this message translates to:
  /// **'{start}–{end} · {measured}/{total} stations measured'**
  String mapIntensityCaption({
    required Object end,
    required Object measured,
    required Object start,
    required Object total,
  });

  /// map.intensity_error
  ///
  /// In en, this message translates to:
  /// **'Could not read intensities: {error}'**
  String mapIntensityError({required Object error});

  /// map.intensity_progress
  ///
  /// In en, this message translates to:
  /// **'Reading stations {done}/{total}'**
  String mapIntensityProgress({required Object done, required Object total});

  /// map.intensity_reading
  ///
  /// In en, this message translates to:
  /// **'Reading intensities…'**
  String get mapIntensityReading;

  /// map.intensity_window_too_long
  ///
  /// In en, this message translates to:
  /// **'The window is longer than 30 min; zoom in to read intensities'**
  String get mapIntensityWindowTooLong;

  /// map.legend
  ///
  /// In en, this message translates to:
  /// **'Legend'**
  String get mapLegend;

  /// map.legend_auto
  ///
  /// In en, this message translates to:
  /// **'Auto event: final, open'**
  String get mapLegendAuto;

  /// map.legend_auto_newest
  ///
  /// In en, this message translates to:
  /// **'Newest auto event'**
  String get mapLegendAutoNewest;

  /// map.legend_below_scale
  ///
  /// In en, this message translates to:
  /// **'Below {step}'**
  String mapLegendBelowScale({required Object step});

  /// map.legend_catalog
  ///
  /// In en, this message translates to:
  /// **'Catalogue'**
  String get mapLegendCatalog;

  /// map.legend_circle_p
  ///
  /// In en, this message translates to:
  /// **'P arrival circle'**
  String get mapLegendCircleP;

  /// map.legend_circle_s
  ///
  /// In en, this message translates to:
  /// **'S arrival circle'**
  String get mapLegendCircleS;

  /// map.legend_erh
  ///
  /// In en, this message translates to:
  /// **'Horizontal error (ERH)'**
  String get mapLegendErh;

  /// map.legend_event
  ///
  /// In en, this message translates to:
  /// **'Current event'**
  String get mapLegendEvent;

  /// map.legend_events
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get mapLegendEvents;

  /// map.legend_reference
  ///
  /// In en, this message translates to:
  /// **'Catalogue location'**
  String get mapLegendReference;

  /// map.legend_size
  ///
  /// In en, this message translates to:
  /// **'Magnitude (circle size)'**
  String get mapLegendSize;

  /// map.legend_source
  ///
  /// In en, this message translates to:
  /// **'Source of the current event'**
  String get mapLegendSource;

  /// map.legend_station_hidden
  ///
  /// In en, this message translates to:
  /// **'No wave row'**
  String get mapLegendStationHidden;

  /// map.legend_station_mag
  ///
  /// In en, this message translates to:
  /// **'Used in magnitude'**
  String get mapLegendStationMag;

  /// map.legend_station_shown
  ///
  /// In en, this message translates to:
  /// **'Has a wave row'**
  String get mapLegendStationShown;

  /// map.legend_station_used
  ///
  /// In en, this message translates to:
  /// **'Used in location'**
  String get mapLegendStationUsed;

  /// map.legend_stations
  ///
  /// In en, this message translates to:
  /// **'Stations'**
  String get mapLegendStations;

  /// map.legend_workspace
  ///
  /// In en, this message translates to:
  /// **'Other events'**
  String get mapLegendWorkspace;

  /// map.mode
  ///
  /// In en, this message translates to:
  /// **'Map mode'**
  String get mapMode;

  /// map.mode_intensity
  ///
  /// In en, this message translates to:
  /// **'Intensity'**
  String get mapModeIntensity;

  /// map.mode_locate
  ///
  /// In en, this message translates to:
  /// **'Locate'**
  String get mapModeLocate;

  /// map.no_channels
  ///
  /// In en, this message translates to:
  /// **'No channels'**
  String get mapNoChannels;

  /// map.no_event
  ///
  /// In en, this message translates to:
  /// **'No origin or catalogue reference yet'**
  String get mapNoEvent;

  /// map.no_stations
  ///
  /// In en, this message translates to:
  /// **'No station positions yet'**
  String get mapNoStations;

  /// map.scale
  ///
  /// In en, this message translates to:
  /// **'Intensity scale'**
  String get mapScale;

  /// map.scale_csis
  ///
  /// In en, this message translates to:
  /// **'China CSIS'**
  String get mapScaleCsis;

  /// map.scale_cwa
  ///
  /// In en, this message translates to:
  /// **'Taiwan CWA 2020'**
  String get mapScaleCwa;

  /// map.scale_cwa_old
  ///
  /// In en, this message translates to:
  /// **'CWA pre-2020'**
  String get mapScaleCwaOld;

  /// map.scale_jma
  ///
  /// In en, this message translates to:
  /// **'Japan JMA'**
  String get mapScaleJma;

  /// map.scale_lpgm
  ///
  /// In en, this message translates to:
  /// **'Japan LPGM'**
  String get mapScaleLpgm;

  /// map.scale_mmi
  ///
  /// In en, this message translates to:
  /// **'USGS MMI'**
  String get mapScaleMmi;

  /// map.share_copied_notice
  ///
  /// In en, this message translates to:
  /// **'Copied 1920×1080 intensity map PNG to clipboard.'**
  String get mapShareCopiedNotice;

  /// map.share_hint
  ///
  /// In en, this message translates to:
  /// **'Pure-Rust headless vector render of each station\'\'s intensity in the window, on the selected scale.'**
  String get mapShareHint;

  /// map.share_intensity
  ///
  /// In en, this message translates to:
  /// **'Share intensity map'**
  String get mapShareIntensity;

  /// map.share_intensity_empty
  ///
  /// In en, this message translates to:
  /// **'No station measured in this window'**
  String get mapShareIntensityEmpty;

  /// map.share_intensity_reading
  ///
  /// In en, this message translates to:
  /// **'Still reading intensities; share once a station is measured'**
  String get mapShareIntensityReading;

  /// map.share_intensity_tip
  ///
  /// In en, this message translates to:
  /// **'Share the shown intensity map as a 1920×1080 image'**
  String get mapShareIntensityTip;

  /// map.share_rendering
  ///
  /// In en, this message translates to:
  /// **'Rendering high-res intensity map…'**
  String get mapShareRendering;

  /// map.share_saved_notice
  ///
  /// In en, this message translates to:
  /// **'Saved intensity map image.'**
  String get mapShareSavedNotice;

  /// map.share_title
  ///
  /// In en, this message translates to:
  /// **'Share Intensity Map Image'**
  String get mapShareTitle;

  /// map.show_catalog
  ///
  /// In en, this message translates to:
  /// **'Catalogue'**
  String get mapShowCatalog;

  /// map.show_circles
  ///
  /// In en, this message translates to:
  /// **'Location circles'**
  String get mapShowCircles;

  /// map.show_labels
  ///
  /// In en, this message translates to:
  /// **'Station codes'**
  String get mapShowLabels;

  /// map.station_anomaly
  ///
  /// In en, this message translates to:
  /// **'Anomalous (excluded)'**
  String get mapStationAnomaly;

  /// map.station_hint (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Tap to add or remove the vertical channel; long-press for more'**
  String get mapStationHint;

  /// map.station_locate_used
  ///
  /// In en, this message translates to:
  /// **'Used in location'**
  String get mapStationLocateUsed;

  /// map.station_mag_used
  ///
  /// In en, this message translates to:
  /// **'Used in magnitude'**
  String get mapStationMagUsed;

  /// map.station_unused
  ///
  /// In en, this message translates to:
  /// **'Unused'**
  String get mapStationUnused;

  /// map.tip_intensity
  ///
  /// In en, this message translates to:
  /// **'{scale}: {class_} ({value})'**
  String mapTipIntensity({
    required Object class_,
    required Object scale,
    required Object value,
  });

  /// map.tip_peaks
  ///
  /// In en, this message translates to:
  /// **'PGA {pga} gal · PGV {pgv} cm/s'**
  String mapTipPeaks({required Object pga, required Object pgv});

  /// map.tip_peaks_single_axis
  ///
  /// In en, this message translates to:
  /// **'Single-axis PGA {pga} gal · PGV {pgv} cm/s'**
  String mapTipPeaksSingleAxis({required Object pga, required Object pgv});

  /// map.tip_sva
  ///
  /// In en, this message translates to:
  /// **'Sva {value} cm/s'**
  String mapTipSva({required Object value});

  /// map.workspace_current
  ///
  /// In en, this message translates to:
  /// **'Current event'**
  String get mapWorkspaceCurrent;

  /// map.workspace_hint (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Tap to make it the current event'**
  String get mapWorkspaceHint;

  /// mode.analyze_in_manual
  ///
  /// In en, this message translates to:
  /// **'Re-analyze in Manual mode'**
  String get modeAnalyzeInManual;

  /// mode.analyze_window_manual
  ///
  /// In en, this message translates to:
  /// **'Analyze this window in Manual mode…'**
  String get modeAnalyzeWindowManual;

  /// mode.file
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get modeFile;

  /// mode.history
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get modeHistory;

  /// mode.manual
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get modeManual;

  /// mode.manual_empty_title
  ///
  /// In en, this message translates to:
  /// **'Manual Analysis'**
  String get modeManualEmptyTitle;

  /// monitor.alert_depth
  ///
  /// In en, this message translates to:
  /// **'depth {km} km'**
  String monitorAlertDepth({required Object km});

  /// monitor.alert_title
  ///
  /// In en, this message translates to:
  /// **'{mag} automatic location'**
  String monitorAlertTitle({required Object mag});

  /// monitor.control_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Auto monitor: tap for its state, Start or Stop'**
  String get monitorControlTip;

  /// monitor.cycle_ms
  ///
  /// In en, this message translates to:
  /// **'Cycle time'**
  String get monitorCycleMs;

  /// monitor.delete
  ///
  /// In en, this message translates to:
  /// **'Delete automatic event'**
  String get monitorDelete;

  /// monitor.delete_body
  ///
  /// In en, this message translates to:
  /// **'Delete this automatic event? It will be removed from the list and its QuakeML XML file will be permanently deleted.'**
  String get monitorDeleteBody;

  /// monitor.delete_confirm
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get monitorDeleteConfirm;

  /// monitor.delete_title
  ///
  /// In en, this message translates to:
  /// **'Delete automatic event'**
  String get monitorDeleteTitle;

  /// monitor.depth
  ///
  /// In en, this message translates to:
  /// **'Depth'**
  String get monitorDepth;

  /// monitor.events_today
  ///
  /// In en, this message translates to:
  /// **'Events today'**
  String get monitorEventsToday;

  /// monitor.invalid_integer
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number'**
  String get monitorInvalidInteger;

  /// monitor.invalid_number
  ///
  /// In en, this message translates to:
  /// **'Enter a number'**
  String get monitorInvalidNumber;

  /// monitor.invalid_range
  ///
  /// In en, this message translates to:
  /// **'Must be between {min} and {max}'**
  String monitorInvalidRange({required Object max, required Object min});

  /// monitor.invalid_station
  ///
  /// In en, this message translates to:
  /// **'\"{code}\" is not a NET.STA station code'**
  String monitorInvalidStation({required Object code});

  /// monitor.invalid_window_step
  ///
  /// In en, this message translates to:
  /// **'Must be at least twice the cycle ({min} s)'**
  String monitorInvalidWindowStep({required Object min});

  /// monitor.label
  ///
  /// In en, this message translates to:
  /// **'Auto monitor'**
  String get monitorLabel;

  /// monitor.lag
  ///
  /// In en, this message translates to:
  /// **'Delay'**
  String get monitorLag;

  /// monitor.last_cycle
  ///
  /// In en, this message translates to:
  /// **'Last cycle'**
  String get monitorLastCycle;

  /// monitor.none
  ///
  /// In en, this message translates to:
  /// **'No automatic events yet'**
  String get monitorNone;

  /// monitor.none_hint
  ///
  /// In en, this message translates to:
  /// **'Press Start under Auto monitor in the top bar to locate earthquakes from the live streams.'**
  String get monitorNoneHint;

  /// monitor.not_reported
  ///
  /// In en, this message translates to:
  /// **'The engine has not reported the monitor yet'**
  String get monitorNotReported;

  /// monitor.open_folder
  ///
  /// In en, this message translates to:
  /// **'Open automatic events folder'**
  String get monitorOpenFolder;

  /// monitor.open_hint (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Tap to open as the current event'**
  String get monitorOpenHint;

  /// monitor.picks_10m
  ///
  /// In en, this message translates to:
  /// **'Picks, last 10 min'**
  String get monitorPicks10m;

  /// monitor.picks_tip
  ///
  /// In en, this message translates to:
  /// **'{picks} picks · {stations} stations'**
  String monitorPicksTip({required Object picks, required Object stations});

  /// monitor.quality
  ///
  /// In en, this message translates to:
  /// **'Location quality'**
  String get monitorQuality;

  /// monitor.replay
  ///
  /// In en, this message translates to:
  /// **'Replaying'**
  String get monitorReplay;

  /// monitor.replay_window
  ///
  /// In en, this message translates to:
  /// **'Replay window'**
  String get monitorReplayWindow;

  /// monitor.start
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get monitorStart;

  /// monitor.state_error
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get monitorStateError;

  /// monitor.state_no_data
  ///
  /// In en, this message translates to:
  /// **'Too few stations'**
  String get monitorStateNoData;

  /// monitor.state_running
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get monitorStateRunning;

  /// monitor.state_stopped
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get monitorStateStopped;

  /// monitor.stations
  ///
  /// In en, this message translates to:
  /// **'Monitor stations'**
  String get monitorStations;

  /// monitor.status_final
  ///
  /// In en, this message translates to:
  /// **'Final'**
  String get monitorStatusFinal;

  /// monitor.status_open
  ///
  /// In en, this message translates to:
  /// **'Open r{revision}'**
  String monitorStatusOpen({required Object revision});

  /// monitor.status_withdrawn
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get monitorStatusWithdrawn;

  /// monitor.stop
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get monitorStop;

  /// monitor.toast_close
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get monitorToastClose;

  /// monitor.unread
  ///
  /// In en, this message translates to:
  /// **'Changed since you last looked'**
  String get monitorUnread;

  /// notify.gone (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'It is no longer among the automatic events. It may have been deleted, or it is too old to be kept.'**
  String get notifyGone;

  /// notify.no_answer (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'The engine did not answer. Try again from the list of automatic events.'**
  String get notifyNoAnswer;

  /// notify.open_failed (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Could not open this earthquake'**
  String get notifyOpenFailed;

  /// panel.channels
  ///
  /// In en, this message translates to:
  /// **'Stations'**
  String get panelChannels;

  /// panel.close_named (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Close the {name} panel'**
  String panelCloseNamed({required Object name});

  /// panel.collapse
  ///
  /// In en, this message translates to:
  /// **'Collapse panel'**
  String get panelCollapse;

  /// panel.expand
  ///
  /// In en, this message translates to:
  /// **'Expand panel'**
  String get panelExpand;

  /// panel.helicorder
  ///
  /// In en, this message translates to:
  /// **'Helicorder'**
  String get panelHelicorder;

  /// panel.log
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get panelLog;

  /// panel.map
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get panelMap;

  /// panel.open_named (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Open the {name} panel'**
  String panelOpenNamed({required Object name});

  /// panel.resize (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Drag to resize the panel'**
  String get panelResize;

  /// panel.tap_to_close (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Tap to close the panel'**
  String get panelTapToClose;

  /// pick.associate
  ///
  /// In en, this message translates to:
  /// **'Add to current event'**
  String get pickAssociate;

  /// pick.event
  ///
  /// In en, this message translates to:
  /// **'Event #{number}'**
  String pickEvent({required Object number});

  /// pick.switch_event
  ///
  /// In en, this message translates to:
  /// **'Switch to event #{number}'**
  String pickSwitchEvent({required Object number});

  /// pick.tip
  ///
  /// In en, this message translates to:
  /// **'{owner} · {method} · probability {probability}'**
  String pickTip({
    required Object method,
    required Object owner,
    required Object probability,
  });

  /// pick.unassociate
  ///
  /// In en, this message translates to:
  /// **'Remove from event'**
  String get pickUnassociate;

  /// pick.unassociated
  ///
  /// In en, this message translates to:
  /// **'Unassociated'**
  String get pickUnassociated;

  /// pickbar.deselect (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Deselect'**
  String get pickbarDeselect;

  /// pickbar.drag_hint (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Drag the selected marker to move the arrival'**
  String get pickbarDragHint;

  /// pickbar.earlier (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Earlier by {step} s'**
  String pickbarEarlier({required Object step});

  /// pickbar.later (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Later by {step} s'**
  String pickbarLater({required Object step});

  /// pickbar.select_hint (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Tap a pick marker on a trace to edit it'**
  String get pickbarSelectHint;

  /// pickbar.selected (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'{phase} pick at {station} selected, {time}'**
  String pickbarSelected({
    required Object phase,
    required Object station,
    required Object time,
  });

  /// pickbar.title (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Pick actions'**
  String get pickbarTitle;

  /// pickbar.weight_value (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Weight {n}'**
  String pickbarWeightValue({required Object n});

  /// qc.reason_baseline_drift
  ///
  /// In en, this message translates to:
  /// **'Long-term baseline drift'**
  String get qcReasonBaselineDrift;

  /// qc.reason_clipped
  ///
  /// In en, this message translates to:
  /// **'Rail clipped'**
  String get qcReasonClipped;

  /// qc.reason_dead_channel
  ///
  /// In en, this message translates to:
  /// **'Dead / flat channel'**
  String get qcReasonDeadChannel;

  /// qc.reason_teleseismic
  ///
  /// In en, this message translates to:
  /// **'Distant earthquake\'\'s long-period waves (instrument OK)'**
  String get qcReasonTeleseismic;

  /// responses.clear
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get responsesClear;

  /// responses.clear_confirm
  ///
  /// In en, this message translates to:
  /// **'Confirm clear'**
  String get responsesClearConfirm;

  /// responses.delete_epoch
  ///
  /// In en, this message translates to:
  /// **'Delete epoch'**
  String get responsesDeleteEpoch;

  /// responses.drop_hint
  ///
  /// In en, this message translates to:
  /// **'Drop files or folders to import responses (duplicate epochs overwrite)'**
  String get responsesDropHint;

  /// responses.epoch_open
  ///
  /// In en, this message translates to:
  /// **'present'**
  String get responsesEpochOpen;

  /// responses.import
  ///
  /// In en, this message translates to:
  /// **'Import files'**
  String get responsesImport;

  /// responses.import_folder
  ///
  /// In en, this message translates to:
  /// **'Import folder'**
  String get responsesImportFolder;

  /// responses.import_result
  ///
  /// In en, this message translates to:
  /// **'Imported: {files} files · +{added} added · {replaced} overwritten'**
  String responsesImportResult({
    required Object added,
    required Object files,
    required Object replaced,
  });

  /// responses.inventory_badge
  ///
  /// In en, this message translates to:
  /// **'Responses: {stations} sta · {epochs} epochs'**
  String responsesInventoryBadge({
    required Object epochs,
    required Object stations,
  });

  /// responses.last_import
  ///
  /// In en, this message translates to:
  /// **'Last import: {files} files · +{added} added · {replaced} overwritten'**
  String responsesLastImport({
    required Object added,
    required Object files,
    required Object replaced,
  });

  /// responses.search_empty
  ///
  /// In en, this message translates to:
  /// **'No matching response epochs'**
  String get responsesSearchEmpty;

  /// responses.search_placeholder
  ///
  /// In en, this message translates to:
  /// **'Search network, station, channel, or source…'**
  String get responsesSearchPlaceholder;

  /// responses.section_hint
  ///
  /// In en, this message translates to:
  /// **'Imports SEED RESP, SeisComP XML, and StationXML; duplicate (channel, start time) epochs overwrite automatically.'**
  String get responsesSectionHint;

  /// responses.section_title
  ///
  /// In en, this message translates to:
  /// **'Instrument Response Library'**
  String get responsesSectionTitle;

  /// responses.summary_counts
  ///
  /// In en, this message translates to:
  /// **'{stations} sta · {channels} ch · {epochs} epochs'**
  String responsesSummaryCounts({
    required Object channels,
    required Object epochs,
    required Object stations,
  });

  /// responses.temporary_badge
  ///
  /// In en, this message translates to:
  /// **'Temporary'**
  String get responsesTemporaryBadge;

  /// responses.temporary_counts
  ///
  /// In en, this message translates to:
  /// **'+{epochs} temporary epochs'**
  String responsesTemporaryCounts({required Object epochs});

  /// responses.temporary_remove
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get responsesTemporaryRemove;

  /// responses.temporary_remove_all
  ///
  /// In en, this message translates to:
  /// **'Remove all'**
  String get responsesTemporaryRemoveAll;

  /// responses.temporary_response
  ///
  /// In en, this message translates to:
  /// **'temporary response'**
  String get responsesTemporaryResponse;

  /// responses.temporary_save
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get responsesTemporarySave;

  /// responses.temporary_save_all
  ///
  /// In en, this message translates to:
  /// **'Save all'**
  String get responsesTemporarySaveAll;

  /// responses.temporary_title
  ///
  /// In en, this message translates to:
  /// **'In use for now (removed when you quit QuakeNeko)'**
  String get responsesTemporaryTitle;

  /// responses.use_files
  ///
  /// In en, this message translates to:
  /// **'{count} response files: {names}'**
  String responsesUseFiles({required Object count, required Object names});

  /// responses.use_saved
  ///
  /// In en, this message translates to:
  /// **'Save to response library'**
  String get responsesUseSaved;

  /// responses.use_saved_hint
  ///
  /// In en, this message translates to:
  /// **'Used from now on. Manage it in Settings › Responses.'**
  String get responsesUseSavedHint;

  /// responses.use_temporary
  ///
  /// In en, this message translates to:
  /// **'Use for now'**
  String get responsesUseTemporary;

  /// responses.use_temporary_hint
  ///
  /// In en, this message translates to:
  /// **'Only until you quit QuakeNeko. Removed automatically, never written to the response library.'**
  String get responsesUseTemporaryHint;

  /// responses.use_title
  ///
  /// In en, this message translates to:
  /// **'How should these responses be used?'**
  String get responsesUseTitle;

  /// review.inspector.no_origin
  ///
  /// In en, this message translates to:
  /// **'Not located yet'**
  String get reviewInspectorNoOrigin;

  /// review.inspector.summary
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get reviewInspectorSummary;

  /// review.shell.by_distance
  ///
  /// In en, this message translates to:
  /// **'By epicentral distance'**
  String get reviewShellByDistance;

  /// review.shell.data_tab
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get reviewShellDataTab;

  /// review.shell.empty_hint (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Fetch historical waveforms under Data on the left, or import or drag in MiniSEED, SAC, SEG-Y, TXT, or CSV files.'**
  String get reviewShellEmptyHint;

  /// review.shell.role
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewShellRole;

  /// review.shell.role_reference
  ///
  /// In en, this message translates to:
  /// **'The catalogue\'\'s magnitude, for reference; this desk has none of its own yet'**
  String get reviewShellRoleReference;

  /// review.shell.role_tip
  ///
  /// In en, this message translates to:
  /// **'Review desk: load an event\'\'s data, pick, locate, compute magnitudes and save'**
  String get reviewShellRoleTip;

  /// review.shell.scope_auto
  ///
  /// In en, this message translates to:
  /// **'Auto event {id}'**
  String reviewShellScopeAuto({required Object id});

  /// review.shell.scope_catalog
  ///
  /// In en, this message translates to:
  /// **'Catalogue quake {id}'**
  String reviewShellScopeCatalog({required Object id});

  /// review.shell.scope_failed
  ///
  /// In en, this message translates to:
  /// **'Fetch failed'**
  String get reviewShellScopeFailed;

  /// review.shell.scope_loading
  ///
  /// In en, this message translates to:
  /// **'Fetching {done} / {total} · {percent}%'**
  String reviewShellScopeLoading({
    required Object done,
    required Object percent,
    required Object total,
  });

  /// review.shell.scope_none
  ///
  /// In en, this message translates to:
  /// **'No data loaded'**
  String get reviewShellScopeNone;

  /// review.shell.scope_query
  ///
  /// In en, this message translates to:
  /// **'History query'**
  String get reviewShellScopeQuery;

  /// review.shell.scope_saved
  ///
  /// In en, this message translates to:
  /// **'Saved event {id}'**
  String reviewShellScopeSaved({required Object id});

  /// review.shell.scope_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'What this review desk loaded; tap to fetch or import on the Data tab'**
  String get reviewShellScopeTip;

  /// review_desk.close (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Close review desk'**
  String get reviewDeskClose;

  /// review_desk.failed (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'The engine refused: {error}'**
  String reviewDeskFailed({required Object error});

  /// review_desk.failed_title (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Review desk not available'**
  String get reviewDeskFailedTitle;

  /// review_desk.map_hint (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Tap a station to select it, tap again to take it back'**
  String get reviewDeskMapHint;

  /// review_desk.opening (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Opening the review desk…'**
  String get reviewDeskOpening;

  /// review_desk.probe_failed (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'No archive answered. Check the connection and try again.'**
  String get reviewDeskProbeFailed;

  /// review_desk.unsaved_close (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Closing the review desk loses these changes.'**
  String get reviewDeskUnsavedClose;

  /// review_desk.window_at_now (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'The window already ends now'**
  String get reviewDeskWindowAtNow;

  /// settings.about_commit (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Commit'**
  String get settingsAboutCommit;

  /// settings.about_data (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Data, models and fonts'**
  String get settingsAboutData;

  /// settings.about_data_hint (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'What QuakeNeko is built on, with the terms each comes under. Tap one to open its source.'**
  String get settingsAboutDataHint;

  /// settings.about_engine (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Engine'**
  String get settingsAboutEngine;

  /// settings.about_fonts (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Fonts of the report image'**
  String get settingsAboutFonts;

  /// settings.about_license (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Free software under the GNU Affero General Public License, version 3 only.'**
  String get settingsAboutLicense;

  /// settings.about_license_text (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Licence text'**
  String get settingsAboutLicenseText;

  /// settings.about_license_title (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Licence'**
  String get settingsAboutLicenseTitle;

  /// settings.about_link_failed (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'The link could not be opened: {error}'**
  String settingsAboutLinkFailed({required Object error});

  /// settings.about_maps (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Maps'**
  String get settingsAboutMaps;

  /// settings.about_packages (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Package licences'**
  String get settingsAboutPackages;

  /// settings.about_picking (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Automatic picking and depth'**
  String get settingsAboutPicking;

  /// settings.about_source (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get settingsAboutSource;

  /// settings.about_velocity (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Velocity models and travel times'**
  String get settingsAboutVelocity;

  /// settings.background_run
  ///
  /// In en, this message translates to:
  /// **'Background running'**
  String get settingsBackgroundRun;

  /// settings.background_run_label
  ///
  /// In en, this message translates to:
  /// **'Minimize to tray when closing window'**
  String get settingsBackgroundRunLabel;

  /// settings.background_run_tip
  ///
  /// In en, this message translates to:
  /// **'Keep seismic monitoring running in the background when the main window is closed; reopen or quit from the tray icon.'**
  String get settingsBackgroundRunTip;

  /// settings.backup_nothing_ticked (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Tick at least one section first'**
  String get settingsBackupNothingTicked;

  /// settings.backup_shared (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Exported {name} ({size})'**
  String settingsBackupShared({required Object name, required Object size});

  /// settings.cat_about (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsCatAbout;

  /// settings.cat_backup
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get settingsCatBackup;

  /// settings.cat_discord
  ///
  /// In en, this message translates to:
  /// **'Discord notifications'**
  String get settingsCatDiscord;

  /// settings.cat_display
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get settingsCatDisplay;

  /// settings.cat_general
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsCatGeneral;

  /// settings.cat_monitor
  ///
  /// In en, this message translates to:
  /// **'Auto monitor'**
  String get settingsCatMonitor;

  /// settings.cat_sources
  ///
  /// In en, this message translates to:
  /// **'Data Sources'**
  String get settingsCatSources;

  /// settings.cat_time
  ///
  /// In en, this message translates to:
  /// **'Time & network'**
  String get settingsCatTime;

  /// settings.density
  ///
  /// In en, this message translates to:
  /// **'Density'**
  String get settingsDensity;

  /// settings.density_compact
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get settingsDensityCompact;

  /// settings.density_spacious
  ///
  /// In en, this message translates to:
  /// **'Spacious'**
  String get settingsDensitySpacious;

  /// settings.density_standard
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get settingsDensityStandard;

  /// settings.density_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Size of text, buttons, list rows and wave labels. Compact fits the most; Standard is easier to tap; Spacious suits a tablet or a presentation'**
  String get settingsDensityTip;

  /// settings.event_folder
  ///
  /// In en, this message translates to:
  /// **'Event folder'**
  String get settingsEventFolder;

  /// settings.hardware_acceleration
  ///
  /// In en, this message translates to:
  /// **'Hardware acceleration'**
  String get settingsHardwareAcceleration;

  /// settings.hardware_acceleration_label
  ///
  /// In en, this message translates to:
  /// **'Enable GPU hardware acceleration'**
  String get settingsHardwareAccelerationLabel;

  /// settings.hardware_acceleration_restart
  ///
  /// In en, this message translates to:
  /// **'Restart required to fully apply this change'**
  String get settingsHardwareAccelerationRestart;

  /// settings.hardware_acceleration_tip
  ///
  /// In en, this message translates to:
  /// **'Use the GPU for waveforms, spectrograms, and map rendering (on by default). Disable if you hit driver glitches or blank capture.'**
  String get settingsHardwareAccelerationTip;

  /// settings.language
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// settings.language_system (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Follow system'**
  String get settingsLanguageSystem;

  /// settings.log_folder
  ///
  /// In en, this message translates to:
  /// **'Log folder'**
  String get settingsLogFolder;

  /// settings.log_rotation_hint (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'A new file every day or at 10 MB, kept for 7 days (up to 30 files)'**
  String get settingsLogRotationHint;

  /// settings.monitor
  ///
  /// In en, this message translates to:
  /// **'Auto monitor'**
  String get settingsMonitor;

  /// settings.monitor_advanced
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get settingsMonitorAdvanced;

  /// settings.monitor_autostart
  ///
  /// In en, this message translates to:
  /// **'Start when the app starts'**
  String get settingsMonitorAutostart;

  /// settings.monitor_exclude
  ///
  /// In en, this message translates to:
  /// **'Excluded stations'**
  String get settingsMonitorExclude;

  /// settings.monitor_exclude_hint
  ///
  /// In en, this message translates to:
  /// **'NET.STA codes separated by commas, e.g. TW.NACB, IU.TATO'**
  String get settingsMonitorExcludeHint;

  /// settings.monitor_popup (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'System notification on auto-location'**
  String get settingsMonitorPopup;

  /// settings.monitor_popup_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Posts a notification for a new earthquake that reaches the alert threshold, so it is seen outside the app too. The system asks for permission first.'**
  String get settingsMonitorPopupTip;

  /// settings.monitor_sound
  ///
  /// In en, this message translates to:
  /// **'Alert sound'**
  String get settingsMonitorSound;

  /// settings.monitor_sound_test
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get settingsMonitorSoundTest;

  /// settings.monitor_step
  ///
  /// In en, this message translates to:
  /// **'Cycle (s)'**
  String get settingsMonitorStep;

  /// settings.monitor_threshold
  ///
  /// In en, this message translates to:
  /// **'Alert threshold'**
  String get settingsMonitorThreshold;

  /// settings.monitor_threshold_tip
  ///
  /// In en, this message translates to:
  /// **'Alert when the magnitude reaches this (ML first)'**
  String get settingsMonitorThresholdTip;

  /// settings.monitor_window
  ///
  /// In en, this message translates to:
  /// **'Association window (s)'**
  String get settingsMonitorWindow;

  /// settings.notifications_allow (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get settingsNotificationsAllow;

  /// settings.notifications_denied (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'The system does not let QuakeNeko post notifications. Allow them here, or in the system settings if you turned them down before.'**
  String get settingsNotificationsDenied;

  /// settings.ntp
  ///
  /// In en, this message translates to:
  /// **'NTP server'**
  String get settingsNtp;

  /// settings.ntp_builtin
  ///
  /// In en, this message translates to:
  /// **'Built-in (time.exptech.com.tw)'**
  String get settingsNtpBuiltin;

  /// settings.ntp_in_use
  ///
  /// In en, this message translates to:
  /// **'In use: {server}'**
  String settingsNtpInUse({required Object server});

  /// settings.ntp_invalid
  ///
  /// In en, this message translates to:
  /// **'Invalid server name'**
  String get settingsNtpInvalid;

  /// settings.ntp_set
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get settingsNtpSet;

  /// settings.ntp_synced
  ///
  /// In en, this message translates to:
  /// **'Synced, offset {ms} ms'**
  String settingsNtpSynced({required Object ms});

  /// settings.ntp_unsynced
  ///
  /// In en, this message translates to:
  /// **'Not synced'**
  String get settingsNtpUnsynced;

  /// settings.palette_grayscale
  ///
  /// In en, this message translates to:
  /// **'Grayscale'**
  String get settingsPaletteGrayscale;

  /// settings.palette_inferno
  ///
  /// In en, this message translates to:
  /// **'Inferno'**
  String get settingsPaletteInferno;

  /// settings.palette_magma
  ///
  /// In en, this message translates to:
  /// **'Magma'**
  String get settingsPaletteMagma;

  /// settings.palette_plasma
  ///
  /// In en, this message translates to:
  /// **'Plasma'**
  String get settingsPalettePlasma;

  /// settings.palette_swarm
  ///
  /// In en, this message translates to:
  /// **'Swarm (Classic Jet)'**
  String get settingsPaletteSwarm;

  /// settings.palette_turbo
  ///
  /// In en, this message translates to:
  /// **'Turbo (Rainbow)'**
  String get settingsPaletteTurbo;

  /// settings.palette_viridis
  ///
  /// In en, this message translates to:
  /// **'Viridis'**
  String get settingsPaletteViridis;

  /// settings.responses_tab
  ///
  /// In en, this message translates to:
  /// **'Instrument responses'**
  String get settingsResponsesTab;

  /// settings.spectro_palette
  ///
  /// In en, this message translates to:
  /// **'Spectrogram colormap'**
  String get settingsSpectroPalette;

  /// settings.spectro_palette_tip
  ///
  /// In en, this message translates to:
  /// **'Updates every spectrogram row and dB colorbar immediately'**
  String get settingsSpectroPaletteTip;

  /// settings.startup_span
  ///
  /// In en, this message translates to:
  /// **'Default startup time span'**
  String get settingsStartupSpan;

  /// settings.startup_span_tip
  ///
  /// In en, this message translates to:
  /// **'Live waveform window length used when QuakeNeko starts (default 10 min)'**
  String get settingsStartupSpanTip;

  /// settings.theme
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// settings.theme_dark
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// settings.theme_light
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// settings.theme_system
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// settings.timezone
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get settingsTimezone;

  /// settings.timezone_taipei
  ///
  /// In en, this message translates to:
  /// **'UTC+8 (Taipei)'**
  String get settingsTimezoneTaipei;

  /// settings.timezone_utc
  ///
  /// In en, this message translates to:
  /// **'UTC'**
  String get settingsTimezoneUtc;

  /// share.button
  ///
  /// In en, this message translates to:
  /// **'Share location image…'**
  String get shareButton;

  /// share.button_short
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareButtonShort;

  /// share.copied
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get shareCopied;

  /// share.copied_notice
  ///
  /// In en, this message translates to:
  /// **'Copied 1920×1080 location report PNG to clipboard.'**
  String get shareCopiedNotice;

  /// share.copy
  ///
  /// In en, this message translates to:
  /// **'Copy image'**
  String get shareCopy;

  /// share.copy_failed
  ///
  /// In en, this message translates to:
  /// **'Failed to copy image.'**
  String get shareCopyFailed;

  /// share.copy_unsupported
  ///
  /// In en, this message translates to:
  /// **'Image clipboard copy is unavailable here; use Save PNG… instead.'**
  String get shareCopyUnsupported;

  /// share.hint
  ///
  /// In en, this message translates to:
  /// **'Pure-Rust headless vector render with basemap, ERH circle, CMT, and waveforms.'**
  String get shareHint;

  /// share.locate_first
  ///
  /// In en, this message translates to:
  /// **'Locate the event before sharing an image'**
  String get shareLocateFirst;

  /// share.rendering
  ///
  /// In en, this message translates to:
  /// **'Rendering high-res location report…'**
  String get shareRendering;

  /// share.save
  ///
  /// In en, this message translates to:
  /// **'Save PNG…'**
  String get shareSave;

  /// share.saved_notice
  ///
  /// In en, this message translates to:
  /// **'Saved location report image.'**
  String get shareSavedNotice;

  /// share.theme
  ///
  /// In en, this message translates to:
  /// **'Image theme'**
  String get shareTheme;

  /// share.theme_dark
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get shareThemeDark;

  /// share.theme_light
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get shareThemeLight;

  /// share.title
  ///
  /// In en, this message translates to:
  /// **'Share Location Report Image'**
  String get shareTitle;

  /// source.connected
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get sourceConnected;

  /// source.connecting
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get sourceConnecting;

  /// source.disconnected
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get sourceDisconnected;

  /// source.error
  ///
  /// In en, this message translates to:
  /// **'Error: {detail}'**
  String sourceError({required Object detail});

  /// source.reconnecting
  ///
  /// In en, this message translates to:
  /// **'Reconnecting…'**
  String get sourceReconnecting;

  /// source.starting
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get sourceStarting;

  /// sources.add
  ///
  /// In en, this message translates to:
  /// **'Add source'**
  String get sourcesAdd;

  /// sources.add_title
  ///
  /// In en, this message translates to:
  /// **'Add data source'**
  String get sourcesAddTitle;

  /// sources.apply
  ///
  /// In en, this message translates to:
  /// **'Apply & connect'**
  String get sourcesApply;

  /// sources.auto_connect
  ///
  /// In en, this message translates to:
  /// **'Auto-connect on startup'**
  String get sourcesAutoConnect;

  /// sources.auto_connect_hint
  ///
  /// In en, this message translates to:
  /// **'When off, this source will not connect automatically on app startup'**
  String get sourcesAutoConnectHint;

  /// sources.browse_global
  ///
  /// In en, this message translates to:
  /// **'Browse server stations'**
  String get sourcesBrowseGlobal;

  /// sources.browser_apply
  ///
  /// In en, this message translates to:
  /// **'Apply subscriptions'**
  String get sourcesBrowserApply;

  /// sources.browser_available
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get sourcesBrowserAvailable;

  /// sources.browser_channel_count
  ///
  /// In en, this message translates to:
  /// **'{n} ch'**
  String sourcesBrowserChannelCount({required Object n});

  /// sources.browser_empty
  ///
  /// In en, this message translates to:
  /// **'No connected SeedLink server stations available.'**
  String get sourcesBrowserEmpty;

  /// sources.browser_filter_all
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get sourcesBrowserFilterAll;

  /// sources.browser_filter_unsubscribed
  ///
  /// In en, this message translates to:
  /// **'Unsubscribed'**
  String get sourcesBrowserFilterUnsubscribed;

  /// sources.browser_focus_world
  ///
  /// In en, this message translates to:
  /// **'World'**
  String get sourcesBrowserFocusWorld;

  /// sources.browser_loading
  ///
  /// In en, this message translates to:
  /// **'Loading server station catalogue…'**
  String get sourcesBrowserLoading;

  /// sources.browser_map_hint (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'{n} mapped · Tap to toggle, or tap Box and drag'**
  String sourcesBrowserMapHint({required Object n});

  /// sources.browser_search_hint
  ///
  /// In en, this message translates to:
  /// **'Search code, network, or station name…'**
  String get sourcesBrowserSearchHint;

  /// sources.browser_selected_count
  ///
  /// In en, this message translates to:
  /// **'{n} subscribed'**
  String sourcesBrowserSelectedCount({required Object n});

  /// sources.browser_subscribed
  ///
  /// In en, this message translates to:
  /// **'Subscribed'**
  String get sourcesBrowserSubscribed;

  /// sources.browser_summary
  ///
  /// In en, this message translates to:
  /// **'{stations} stations · {nets} nets'**
  String sourcesBrowserSummary({
    required Object nets,
    required Object stations,
  });

  /// sources.browser_title
  ///
  /// In en, this message translates to:
  /// **'Browse Server Stations'**
  String get sourcesBrowserTitle;

  /// sources.browser_truncated
  ///
  /// In en, this message translates to:
  /// **'{n} more stations hidden. Refine your search or switch to Map view.'**
  String sourcesBrowserTruncated({required Object n});

  /// sources.builtin
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get sourcesBuiltin;

  /// sources.channel_count
  ///
  /// In en, this message translates to:
  /// **'{n} ch'**
  String sourcesChannelCount({required Object n});

  /// sources.connect_all
  ///
  /// In en, this message translates to:
  /// **'Connect all'**
  String get sourcesConnectAll;

  /// sources.delete
  ///
  /// In en, this message translates to:
  /// **'Delete source'**
  String get sourcesDelete;

  /// sources.disable
  ///
  /// In en, this message translates to:
  /// **'Disable source'**
  String get sourcesDisable;

  /// sources.disconnect_all
  ///
  /// In en, this message translates to:
  /// **'Disconnect all'**
  String get sourcesDisconnectAll;

  /// sources.disconnect_one
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get sourcesDisconnectOne;

  /// sources.drag_handle
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder'**
  String get sourcesDragHandle;

  /// sources.drag_priority_hint
  ///
  /// In en, this message translates to:
  /// **'Drag to set FDSN priority'**
  String get sourcesDragPriorityHint;

  /// sources.edit_title
  ///
  /// In en, this message translates to:
  /// **'Edit data source'**
  String get sourcesEditTitle;

  /// sources.enable
  ///
  /// In en, this message translates to:
  /// **'Enable source'**
  String get sourcesEnable;

  /// sources.enabled
  ///
  /// In en, this message translates to:
  /// **'Enable this source'**
  String get sourcesEnabled;

  /// sources.enabled_count
  ///
  /// In en, this message translates to:
  /// **'{n} sources enabled'**
  String sourcesEnabledCount({required Object n});

  /// sources.enabled_hint
  ///
  /// In en, this message translates to:
  /// **'When off, settings are saved without connecting right now'**
  String get sourcesEnabledHint;

  /// sources.endpoint_fdsn
  ///
  /// In en, this message translates to:
  /// **'FDSN base URL (without /fdsnws)'**
  String get sourcesEndpointFdsn;

  /// sources.endpoint_host
  ///
  /// In en, this message translates to:
  /// **'Server address (host:port)'**
  String get sourcesEndpointHost;

  /// sources.filter
  ///
  /// In en, this message translates to:
  /// **'Channel filter (optional)'**
  String get sourcesFilter;

  /// sources.filter_hint
  ///
  /// In en, this message translates to:
  /// **'Comma-separated NSLC wildcards (*, ?), e.g. TW.*.*.BH?, IU.TATO.00.BH?. Leave empty for auto-discovery.'**
  String get sourcesFilterHint;

  /// sources.intro
  ///
  /// In en, this message translates to:
  /// **'Enable multiple SeedLink, FDSN, Winston, or Earthworm sources simultaneously.'**
  String get sourcesIntro;

  /// sources.manage
  ///
  /// In en, this message translates to:
  /// **'Manage data sources…'**
  String get sourcesManage;

  /// sources.name
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sourcesName;

  /// sources.name_placeholder
  ///
  /// In en, this message translates to:
  /// **'GEOFON / Local SeedLink'**
  String get sourcesNamePlaceholder;

  /// sources.no_match
  ///
  /// In en, this message translates to:
  /// **'No station matches the search.'**
  String get sourcesNoMatch;

  /// sources.no_stations
  ///
  /// In en, this message translates to:
  /// **'No stations yet. Connect to a source or refresh stations.'**
  String get sourcesNoStations;

  /// sources.none_enabled
  ///
  /// In en, this message translates to:
  /// **'No sources enabled'**
  String get sourcesNoneEnabled;

  /// sources.paired_fdsn
  ///
  /// In en, this message translates to:
  /// **'Paired FDSN URL (optional, for station metadata & backfill)'**
  String get sourcesPairedFdsn;

  /// sources.poll_secs
  ///
  /// In en, this message translates to:
  /// **'Live poll interval (seconds)'**
  String get sourcesPollSecs;

  /// sources.presets
  ///
  /// In en, this message translates to:
  /// **'Quick-add public / local presets'**
  String get sourcesPresets;

  /// sources.proto_earthworm
  ///
  /// In en, this message translates to:
  /// **'Earthworm WaveServerV'**
  String get sourcesProtoEarthworm;

  /// sources.proto_fdsn
  ///
  /// In en, this message translates to:
  /// **'FDSN Web Services'**
  String get sourcesProtoFdsn;

  /// sources.proto_seedlink
  ///
  /// In en, this message translates to:
  /// **'SeedLink v3/v4'**
  String get sourcesProtoSeedlink;

  /// sources.proto_winston
  ///
  /// In en, this message translates to:
  /// **'Winston Wave Server (WWS)'**
  String get sourcesProtoWinston;

  /// sources.protocol
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get sourcesProtocol;

  /// sources.refresh_fdsn
  ///
  /// In en, this message translates to:
  /// **'Force refresh FDSN'**
  String get sourcesRefreshFdsn;

  /// sources.refresh_fdsn_done
  ///
  /// In en, this message translates to:
  /// **'Cleared cache and refreshed FDSN metadata & backfill for this source'**
  String get sourcesRefreshFdsnDone;

  /// sources.refreshing_fdsn
  ///
  /// In en, this message translates to:
  /// **'Refreshing…'**
  String get sourcesRefreshingFdsn;

  /// sources.save_item
  ///
  /// In en, this message translates to:
  /// **'Save source'**
  String get sourcesSaveItem;

  /// sources.search_hint
  ///
  /// In en, this message translates to:
  /// **'Search stations, names, channels'**
  String get sourcesSearchHint;

  /// sources.section_disabled
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get sourcesSectionDisabled;

  /// sources.section_enabled
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get sourcesSectionEnabled;

  /// sources.server_matches
  ///
  /// In en, this message translates to:
  /// **'Server streams'**
  String get sourcesServerMatches;

  /// sources.show_channel
  ///
  /// In en, this message translates to:
  /// **'Show in waves'**
  String get sourcesShowChannel;

  /// sources.subscribe_station
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get sourcesSubscribeStation;

  /// sources.subscribed_of_total
  ///
  /// In en, this message translates to:
  /// **'{stations}/{total} sta · {channels} ch subscribed'**
  String sourcesSubscribedOfTotal({
    required Object channels,
    required Object stations,
    required Object total,
  });

  /// sources.subscribed_summary
  ///
  /// In en, this message translates to:
  /// **'{stations} sta · {channels} ch subscribed'**
  String sourcesSubscribedSummary({
    required Object channels,
    required Object stations,
  });

  /// sources.test
  ///
  /// In en, this message translates to:
  /// **'Test connection'**
  String get sourcesTest;

  /// sources.testing
  ///
  /// In en, this message translates to:
  /// **'Testing…'**
  String get sourcesTesting;

  /// sources.transport_hint
  ///
  /// In en, this message translates to:
  /// **'Toggle SeedLink and FDSN independently (cannot disable both; use − to disable the source)'**
  String get sourcesTransportHint;

  /// station.add_three
  ///
  /// In en, this message translates to:
  /// **'Add three components'**
  String get stationAddThree;

  /// station.add_vertical
  ///
  /// In en, this message translates to:
  /// **'Add vertical'**
  String get stationAddVertical;

  /// station.open_analysis_band
  ///
  /// In en, this message translates to:
  /// **'Ground-motion & intensity analysis ({band})'**
  String stationOpenAnalysisBand({required Object band});

  /// station.remove_all
  ///
  /// In en, this message translates to:
  /// **'Hide from waveforms'**
  String get stationRemoveAll;

  /// station.remove_imported
  ///
  /// In en, this message translates to:
  /// **'Remove station from workspace'**
  String get stationRemoveImported;

  /// station.remove_imported_band
  ///
  /// In en, this message translates to:
  /// **'Remove {band} from workspace'**
  String stationRemoveImportedBand({required Object band});

  /// station.show_helicorder
  ///
  /// In en, this message translates to:
  /// **'Show in helicorder'**
  String get stationShowHelicorder;

  /// station.show_map
  ///
  /// In en, this message translates to:
  /// **'Show on map'**
  String get stationShowMap;

  /// station.unsubscribe
  ///
  /// In en, this message translates to:
  /// **'Unsubscribe station'**
  String get stationUnsubscribe;

  /// station.unsubscribe_band
  ///
  /// In en, this message translates to:
  /// **'Unsubscribe {band}'**
  String stationUnsubscribeBand({required Object band});

  /// status.counts
  ///
  /// In en, this message translates to:
  /// **'counts'**
  String get statusCounts;

  /// status.latency
  ///
  /// In en, this message translates to:
  /// **'latency {t}'**
  String statusLatency({required Object t});

  /// status.origin
  ///
  /// In en, this message translates to:
  /// **'{lat}N {lon}E {depth}'**
  String statusOrigin({
    required Object depth,
    required Object lat,
    required Object lon,
  });

  /// status.packets
  ///
  /// In en, this message translates to:
  /// **'{n} packets/s'**
  String statusPackets({required Object n});

  /// status.problems_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Engine problems; tap to open the log'**
  String get statusProblemsTip;

  /// status.s_minus_p
  ///
  /// In en, this message translates to:
  /// **'S−P {s} s ≈ {km} km'**
  String statusSMinusP({required Object km, required Object s});

  /// tables3d.auto (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Build tables automatically'**
  String get tables3dAuto;

  /// tables3d.auto_hint (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Builds the 3-D travel-time tables of stations with picks one by one, at most {n} until the app is closed. Each takes 6–25 s on a computer and maybe longer on a phone, which gets warm and needs at least 300 MB more memory meanwhile. A finished station takes about 8 MB of memory and storage. A location made before the tables were ready is not made again: tap Relocate.'**
  String tables3dAutoHint({required Object n});

  /// top.goto
  ///
  /// In en, this message translates to:
  /// **'Go to time'**
  String get topGoto;

  /// top.goto_apply
  ///
  /// In en, this message translates to:
  /// **'Go'**
  String get topGotoApply;

  /// top.goto_end
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get topGotoEnd;

  /// top.goto_future
  ///
  /// In en, this message translates to:
  /// **'Cannot select a future time'**
  String get topGotoFuture;

  /// top.goto_invalid
  ///
  /// In en, this message translates to:
  /// **'Unrecognised time. Try 2026-11-10 03:43, 03:43:20, -10m or now.'**
  String get topGotoInvalid;

  /// top.goto_mid
  ///
  /// In en, this message translates to:
  /// **'Mid'**
  String get topGotoMid;

  /// top.goto_out_of_range
  ///
  /// In en, this message translates to:
  /// **'Outside loaded data range'**
  String get topGotoOutOfRange;

  /// top.goto_range
  ///
  /// In en, this message translates to:
  /// **'Loaded data range'**
  String get topGotoRange;

  /// top.goto_snap
  ///
  /// In en, this message translates to:
  /// **'Snap to edge'**
  String get topGotoSnap;

  /// top.goto_start
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get topGotoStart;

  /// top.goto_time
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get topGotoTime;

  /// top.problems (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'{n} unread problems; tap to open the log'**
  String topProblems({required Object n});

  /// top.shortcuts
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get topShortcuts;

  /// touch.box_zoom_hint (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Long-press a trace, then drag to zoom into that time'**
  String get touchBoxZoomHint;

  /// touch.menu_hint (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Long-press for the menu'**
  String get touchMenuHint;

  /// touch.readout_hint (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Hold a trace to read its values at that time'**
  String get touchReadoutHint;

  /// update.check
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get updateCheck;

  /// update.checking
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get updateChecking;

  /// update.downloading
  ///
  /// In en, this message translates to:
  /// **'Downloading…'**
  String get updateDownloading;

  /// update.downloading_pct
  ///
  /// In en, this message translates to:
  /// **'Downloading {pct}%'**
  String updateDownloadingPct({required Object pct});

  /// update.failed
  ///
  /// In en, this message translates to:
  /// **'Update check failed: {detail}'**
  String updateFailed({required Object detail});

  /// update.ready_tip
  ///
  /// In en, this message translates to:
  /// **'QuakeNeko {version} is downloaded. Click to restart and install now, or it will install on next launch.'**
  String updateReadyTip({required Object version});

  /// update.restart_button
  ///
  /// In en, this message translates to:
  /// **'Restart to update ({version})'**
  String updateRestartButton({required Object version});

  /// update.staged_note
  ///
  /// In en, this message translates to:
  /// **'{version} downloaded — installs automatically on next launch.'**
  String updateStagedNote({required Object version});

  /// update.up_to_date
  ///
  /// In en, this message translates to:
  /// **'Up to date.'**
  String get updateUpToDate;

  /// velocity.model.ak135
  ///
  /// In en, this message translates to:
  /// **'AK135'**
  String get velocityModelAk135;

  /// velocity.model.ak135_depth_phases
  ///
  /// In en, this message translates to:
  /// **'AK135 depth phases'**
  String get velocityModelAk135DepthPhases;

  /// velocity.model.iasp91
  ///
  /// In en, this message translates to:
  /// **'IASP91'**
  String get velocityModelIasp91;

  /// velocity.model.jma2001
  ///
  /// In en, this message translates to:
  /// **'JMA2001'**
  String get velocityModelJma2001;

  /// velocity.model.jma2020a
  ///
  /// In en, this message translates to:
  /// **'JMA2020A Tohoku offshore'**
  String get velocityModelJma2020a;

  /// velocity.model.jma2020b
  ///
  /// In en, this message translates to:
  /// **'JMA2020B Tohoku outer rise'**
  String get velocityModelJma2020b;

  /// velocity.model.jma2020c
  ///
  /// In en, this message translates to:
  /// **'JMA2020C Nankai Trough'**
  String get velocityModelJma2020c;

  /// velocity.model.ncs_chamoli
  ///
  /// In en, this message translates to:
  /// **'NCS Chamoli'**
  String get velocityModelNcsChamoli;

  /// velocity.model.ncs_delhi
  ///
  /// In en, this message translates to:
  /// **'NCS Delhi'**
  String get velocityModelNcsDelhi;

  /// velocity.model.ncs_india
  ///
  /// In en, this message translates to:
  /// **'NCS India'**
  String get velocityModelNcsIndia;

  /// velocity.model.neic_cia
  ///
  /// In en, this message translates to:
  /// **'NEIC Central Apennines'**
  String get velocityModelNeicCia;

  /// velocity.model.neic_cus
  ///
  /// In en, this message translates to:
  /// **'NEIC Central US'**
  String get velocityModelNeicCus;

  /// velocity.model.neic_ogs
  ///
  /// In en, this message translates to:
  /// **'NEIC Oklahoma'**
  String get velocityModelNeicOgs;

  /// velocity.model.neic_wus
  ///
  /// In en, this message translates to:
  /// **'NEIC Western US'**
  String get velocityModelNeicWus;

  /// velocity.model.scsn_hk
  ///
  /// In en, this message translates to:
  /// **'SCSN Hadley–Kanamori'**
  String get velocityModelScsnHk;

  /// velocity.model.swarm_default
  ///
  /// In en, this message translates to:
  /// **'Swarm default'**
  String get velocityModelSwarmDefault;

  /// velocity.model.taiwan_1d
  ///
  /// In en, this message translates to:
  /// **'Taiwan 1-D'**
  String get velocityModelTaiwan1d;

  /// velocity.model.taiwan_h14_1d
  ///
  /// In en, this message translates to:
  /// **'Taiwan H14 1-D'**
  String get velocityModelTaiwanH141d;

  /// velocity.model.tw_ps_h14
  ///
  /// In en, this message translates to:
  /// **'TW-PS-H14 3-D'**
  String get velocityModelTwPsH14;

  /// wave.all_channels
  ///
  /// In en, this message translates to:
  /// **'All channels'**
  String get waveAllChannels;

  /// wave.all_channels_empty
  ///
  /// In en, this message translates to:
  /// **'No station channels loaded'**
  String get waveAllChannelsEmpty;

  /// wave.all_channels_only_z
  ///
  /// In en, this message translates to:
  /// **'Vertical Z'**
  String get waveAllChannelsOnlyZ;

  /// wave.axis_frequency
  ///
  /// In en, this message translates to:
  /// **'Frequency (Hz)'**
  String get waveAxisFrequency;

  /// wave.back (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Previous window'**
  String get waveBack;

  /// wave.back_empty
  ///
  /// In en, this message translates to:
  /// **'No previous window'**
  String get waveBackEmpty;

  /// wave.back_to_live_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Back to live'**
  String get waveBackToLiveTip;

  /// wave.channel_action_heli
  ///
  /// In en, this message translates to:
  /// **'Helicorder'**
  String get waveChannelActionHeli;

  /// wave.channel_action_map
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get waveChannelActionMap;

  /// wave.channel_details_menu
  ///
  /// In en, this message translates to:
  /// **'Channel details…'**
  String get waveChannelDetailsMenu;

  /// wave.channel_presets_tip
  ///
  /// In en, this message translates to:
  /// **'Switch displayed channel combination or clear all'**
  String get waveChannelPresetsTip;

  /// wave.channel_settings_customized
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get waveChannelSettingsCustomized;

  /// wave.channel_settings_menu
  ///
  /// In en, this message translates to:
  /// **'Channel settings…'**
  String get waveChannelSettingsMenu;

  /// wave.channel_settings_reset
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get waveChannelSettingsReset;

  /// wave.channel_settings_tip
  ///
  /// In en, this message translates to:
  /// **'Open channel settings for {channel} (view, window size & dB range)'**
  String waveChannelSettingsTip({required Object channel});

  /// wave.channels_none
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get waveChannelsNone;

  /// wave.channels_shown
  ///
  /// In en, this message translates to:
  /// **'Channels ({n})'**
  String waveChannelsShown({required Object n});

  /// wave.delete_pick
  ///
  /// In en, this message translates to:
  /// **'Delete pick'**
  String get waveDeletePick;

  /// wave.filter (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get waveFilter;

  /// wave.filter_apply
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get waveFilterApply;

  /// wave.filter_bad_filter_order
  ///
  /// In en, this message translates to:
  /// **'Order must be an integer from 1 to 20'**
  String get waveFilterBadFilterOrder;

  /// wave.filter_bad_number
  ///
  /// In en, this message translates to:
  /// **'Enter a number above 0'**
  String get waveFilterBadNumber;

  /// wave.filter_bad_order
  ///
  /// In en, this message translates to:
  /// **'Low must be below high'**
  String get waveFilterBadOrder;

  /// wave.filter_causal
  ///
  /// In en, this message translates to:
  /// **'One-way'**
  String get waveFilterCausal;

  /// wave.filter_custom
  ///
  /// In en, this message translates to:
  /// **'Custom…'**
  String get waveFilterCustom;

  /// wave.filter_direction
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get waveFilterDirection;

  /// wave.filter_empty
  ///
  /// In en, this message translates to:
  /// **'Enter at least one corner'**
  String get waveFilterEmpty;

  /// wave.filter_high
  ///
  /// In en, this message translates to:
  /// **'High Hz'**
  String get waveFilterHigh;

  /// wave.filter_low
  ///
  /// In en, this message translates to:
  /// **'Low Hz'**
  String get waveFilterLow;

  /// wave.filter_order
  ///
  /// In en, this message translates to:
  /// **'Order (Butterworth)'**
  String get waveFilterOrder;

  /// wave.filter_type
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get waveFilterType;

  /// wave.filter_type_bandpass
  ///
  /// In en, this message translates to:
  /// **'Band-pass'**
  String get waveFilterTypeBandpass;

  /// wave.filter_type_highpass
  ///
  /// In en, this message translates to:
  /// **'High-pass'**
  String get waveFilterTypeHighpass;

  /// wave.filter_type_lowpass
  ///
  /// In en, this message translates to:
  /// **'Low-pass'**
  String get waveFilterTypeLowpass;

  /// wave.filter_zero_phase
  ///
  /// In en, this message translates to:
  /// **'Two-way'**
  String get waveFilterZeroPhase;

  /// wave.filter_zero_phase_static_only
  ///
  /// In en, this message translates to:
  /// **'Two-way zero-phase is only available in historical / static views'**
  String get waveFilterZeroPhaseStaticOnly;

  /// wave.filter_zero_phase_tip
  ///
  /// In en, this message translates to:
  /// **'Two-way zero-phase (forward + backward, no phase shift)'**
  String get waveFilterZeroPhaseTip;

  /// wave.kind_particle
  ///
  /// In en, this message translates to:
  /// **'Particle motion'**
  String get waveKindParticle;

  /// wave.kind_spectra
  ///
  /// In en, this message translates to:
  /// **'Spectra'**
  String get waveKindSpectra;

  /// wave.kind_spectrogram
  ///
  /// In en, this message translates to:
  /// **'Spectrogram'**
  String get waveKindSpectrogram;

  /// wave.kind_wave
  ///
  /// In en, this message translates to:
  /// **'Wave'**
  String get waveKindWave;

  /// wave.label_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Tap to select or deselect; double-tap shows it in the helicorder; long-press for more'**
  String get waveLabelTip;

  /// wave.legend_pred_p
  ///
  /// In en, this message translates to:
  /// **'Pred P'**
  String get waveLegendPredP;

  /// wave.legend_pred_s
  ///
  /// In en, this message translates to:
  /// **'Pred S'**
  String get waveLegendPredS;

  /// wave.legend_tip
  ///
  /// In en, this message translates to:
  /// **'Solid: picked arrivals (P / S) · Gray dashed: unassociated picks · Colored dashed: theoretical arrivals (Pred P / Pred S)'**
  String get waveLegendTip;

  /// wave.live_tip
  ///
  /// In en, this message translates to:
  /// **'Following now'**
  String get waveLiveTip;

  /// wave.move_down
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get waveMoveDown;

  /// wave.move_up
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get waveMoveUp;

  /// wave.no_time
  ///
  /// In en, this message translates to:
  /// **'This row has no time axis'**
  String get waveNoTime;

  /// wave.open_analysis (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Ground-motion & intensity analysis'**
  String get waveOpenAnalysis;

  /// wave.pan_back (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Earlier by 20%'**
  String get wavePanBack;

  /// wave.pan_forward (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Later by 20%'**
  String get wavePanForward;

  /// wave.pan_forward_live
  ///
  /// In en, this message translates to:
  /// **'Live already shows now'**
  String get wavePanForwardLive;

  /// wave.phase
  ///
  /// In en, this message translates to:
  /// **'Phase'**
  String get wavePhase;

  /// wave.picks
  ///
  /// In en, this message translates to:
  /// **'Picks'**
  String get wavePicks;

  /// wave.picks_all
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get wavePicksAll;

  /// wave.picks_current
  ///
  /// In en, this message translates to:
  /// **'Current event'**
  String get wavePicksCurrent;

  /// wave.picks_show
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get wavePicksShow;

  /// wave.picks_tip
  ///
  /// In en, this message translates to:
  /// **'Picks: the current event\'\'s only, or all'**
  String get wavePicksTip;

  /// wave.place_p
  ///
  /// In en, this message translates to:
  /// **'Pick P here'**
  String get wavePlaceP;

  /// wave.place_s
  ///
  /// In en, this message translates to:
  /// **'Pick S here'**
  String get wavePlaceS;

  /// wave.polarity
  ///
  /// In en, this message translates to:
  /// **'Polarity'**
  String get wavePolarity;

  /// wave.polarity_down
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get wavePolarityDown;

  /// wave.polarity_unknown
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get wavePolarityUnknown;

  /// wave.polarity_up
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get wavePolarityUp;

  /// wave.preset_clear_short
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get wavePresetClearShort;

  /// wave.preset_group_band
  ///
  /// In en, this message translates to:
  /// **'Band'**
  String get wavePresetGroupBand;

  /// wave.preset_group_component
  ///
  /// In en, this message translates to:
  /// **'Component'**
  String get wavePresetGroupComponent;

  /// wave.preset_group_instrument
  ///
  /// In en, this message translates to:
  /// **'Instruments'**
  String get wavePresetGroupInstrument;

  /// wave.preset_group_scope
  ///
  /// In en, this message translates to:
  /// **'Scope'**
  String get wavePresetGroupScope;

  /// wave.preset_group_sensor
  ///
  /// In en, this message translates to:
  /// **'Sensor'**
  String get wavePresetGroupSensor;

  /// wave.preset_opt_accel
  ///
  /// In en, this message translates to:
  /// **'Accel (N/L)'**
  String get wavePresetOptAccel;

  /// wave.preset_opt_all
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get wavePresetOptAll;

  /// wave.preset_opt_all_instruments
  ///
  /// In en, this message translates to:
  /// **'All instruments'**
  String get wavePresetOptAllInstruments;

  /// wave.preset_opt_band_b
  ///
  /// In en, this message translates to:
  /// **'Broadband (B)'**
  String get wavePresetOptBandB;

  /// wave.preset_opt_band_h
  ///
  /// In en, this message translates to:
  /// **'High-rate (H)'**
  String get wavePresetOptBandH;

  /// wave.preset_opt_band_s
  ///
  /// In en, this message translates to:
  /// **'Short-period (S/E)'**
  String get wavePresetOptBandS;

  /// wave.preset_opt_horizontal
  ///
  /// In en, this message translates to:
  /// **'Horizontal (N/E)'**
  String get wavePresetOptHorizontal;

  /// wave.preset_opt_primary_only
  ///
  /// In en, this message translates to:
  /// **'Primary per station'**
  String get wavePresetOptPrimaryOnly;

  /// wave.preset_opt_velocity
  ///
  /// In en, this message translates to:
  /// **'Velocity (H)'**
  String get wavePresetOptVelocity;

  /// wave.preset_opt_z
  ///
  /// In en, this message translates to:
  /// **'Vertical (Z)'**
  String get wavePresetOptZ;

  /// wave.preset_scope_shown
  ///
  /// In en, this message translates to:
  /// **'Shown stations'**
  String get wavePresetScopeShown;

  /// wave.preset_shown_of_total
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} / {total} ch'**
  String wavePresetShownOfTotal({required Object shown, required Object total});

  /// wave.presets_all_stations
  ///
  /// In en, this message translates to:
  /// **'All stations'**
  String get wavePresetsAllStations;

  /// wave.reason_anomaly
  ///
  /// In en, this message translates to:
  /// **'anomaly'**
  String get waveReasonAnomaly;

  /// wave.reason_incomplete_data
  ///
  /// In en, this message translates to:
  /// **'gaps'**
  String get waveReasonIncompleteData;

  /// wave.reason_low_sample_rate
  ///
  /// In en, this message translates to:
  /// **'low rate'**
  String get waveReasonLowSampleRate;

  /// wave.reason_missing_channels
  ///
  /// In en, this message translates to:
  /// **'no 3-C'**
  String get waveReasonMissingChannels;

  /// wave.reason_missing_response
  ///
  /// In en, this message translates to:
  /// **'no resp'**
  String get waveReasonMissingResponse;

  /// wave.reason_no_data
  ///
  /// In en, this message translates to:
  /// **'no data'**
  String get waveReasonNoData;

  /// wave.reason_no_location
  ///
  /// In en, this message translates to:
  /// **'no coords'**
  String get waveReasonNoLocation;

  /// wave.reason_teleseismic
  ///
  /// In en, this message translates to:
  /// **'teleseismic'**
  String get waveReasonTeleseismic;

  /// wave.reason_vertical_only
  ///
  /// In en, this message translates to:
  /// **'vertical'**
  String get waveReasonVerticalOnly;

  /// wave.remove_row
  ///
  /// In en, this message translates to:
  /// **'Remove this row'**
  String get waveRemoveRow;

  /// wave.row_height
  ///
  /// In en, this message translates to:
  /// **'Row height'**
  String get waveRowHeight;

  /// wave.row_height_auto
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get waveRowHeightAuto;

  /// wave.row_height_auto_tip
  ///
  /// In en, this message translates to:
  /// **'Fit rows evenly to the pane height'**
  String get waveRowHeightAutoTip;

  /// wave.row_height_decrease
  ///
  /// In en, this message translates to:
  /// **'Decrease row height'**
  String get waveRowHeightDecrease;

  /// wave.row_height_increase
  ///
  /// In en, this message translates to:
  /// **'Increase row height'**
  String get waveRowHeightIncrease;

  /// wave.row_height_resize_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Drag to resize the rows; double-tap to reset to Auto'**
  String get waveRowHeightResizeTip;

  /// wave.row_height_tip
  ///
  /// In en, this message translates to:
  /// **'Adjust the row height (48–360 px or auto-fit)'**
  String get waveRowHeightTip;

  /// wave.seconds
  ///
  /// In en, this message translates to:
  /// **'{n} s'**
  String waveSeconds({required Object n});

  /// wave.show_helicorder
  ///
  /// In en, this message translates to:
  /// **'Show in helicorder'**
  String get waveShowHelicorder;

  /// wave.show_map
  ///
  /// In en, this message translates to:
  /// **'Show on map'**
  String get waveShowMap;

  /// wave.sort
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get waveSort;

  /// wave.sort_distance
  ///
  /// In en, this message translates to:
  /// **'Epicentral distance'**
  String get waveSortDistance;

  /// wave.sort_need_origin
  ///
  /// In en, this message translates to:
  /// **'Needs a location or a catalogue reference'**
  String get waveSortNeedOrigin;

  /// wave.sort_p
  ///
  /// In en, this message translates to:
  /// **'P arrival'**
  String get waveSortP;

  /// wave.sort_station
  ///
  /// In en, this message translates to:
  /// **'Station code'**
  String get waveSortStation;

  /// wave.span
  ///
  /// In en, this message translates to:
  /// **'Time span'**
  String get waveSpan;

  /// wave.spectro_db
  ///
  /// In en, this message translates to:
  /// **'Spectrogram parameters (window & dB)'**
  String get waveSpectroDb;

  /// wave.spectro_db_auto
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get waveSpectroDbAuto;

  /// wave.spectro_db_button_auto
  ///
  /// In en, this message translates to:
  /// **'dB Auto'**
  String get waveSpectroDbButtonAuto;

  /// wave.spectro_db_capture
  ///
  /// In en, this message translates to:
  /// **'Use current'**
  String get waveSpectroDbCapture;

  /// wave.spectro_db_capture_tip
  ///
  /// In en, this message translates to:
  /// **'Seed manual bounds from the visible spectrogram auto range'**
  String get waveSpectroDbCaptureTip;

  /// wave.spectro_db_channel_custom
  ///
  /// In en, this message translates to:
  /// **'Solo'**
  String get waveSpectroDbChannelCustom;

  /// wave.spectro_db_channel_global
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get waveSpectroDbChannelGlobal;

  /// wave.spectro_db_custom_count
  ///
  /// In en, this message translates to:
  /// **'{n} per-channel overrides'**
  String waveSpectroDbCustomCount({required Object n});

  /// wave.spectro_db_follow_global
  ///
  /// In en, this message translates to:
  /// **'Follow global'**
  String get waveSpectroDbFollowGlobal;

  /// wave.spectro_db_global_hint
  ///
  /// In en, this message translates to:
  /// **'Global Auto and Manual are mutually exclusive and apply to channels without a solo override.'**
  String get waveSpectroDbGlobalHint;

  /// wave.spectro_db_manage_solo
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get waveSpectroDbManageSolo;

  /// wave.spectro_db_manual
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get waveSpectroDbManual;

  /// wave.spectro_db_max
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get waveSpectroDbMax;

  /// wave.spectro_db_min
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get waveSpectroDbMin;

  /// wave.spectro_db_offscreen
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get waveSpectroDbOffscreen;

  /// wave.spectro_db_range
  ///
  /// In en, this message translates to:
  /// **'{min}–{max} dB'**
  String waveSpectroDbRange({required Object max, required Object min});

  /// wave.spectro_db_ref
  ///
  /// In en, this message translates to:
  /// **'dB re 1 count²/Hz'**
  String get waveSpectroDbRef;

  /// wave.spectro_db_reset_channels
  ///
  /// In en, this message translates to:
  /// **'Reset all'**
  String get waveSpectroDbResetChannels;

  /// wave.spectro_db_short
  ///
  /// In en, this message translates to:
  /// **'dB range'**
  String get waveSpectroDbShort;

  /// wave.spectro_db_solo
  ///
  /// In en, this message translates to:
  /// **'Per-channel'**
  String get waveSpectroDbSolo;

  /// wave.spectro_db_solo_auto
  ///
  /// In en, this message translates to:
  /// **'Solo Auto'**
  String get waveSpectroDbSoloAuto;

  /// wave.spectro_db_solo_badge
  ///
  /// In en, this message translates to:
  /// **'Solo'**
  String get waveSpectroDbSoloBadge;

  /// wave.spectro_db_solo_empty
  ///
  /// In en, this message translates to:
  /// **'No spectrogram channels are currently shown.'**
  String get waveSpectroDbSoloEmpty;

  /// wave.spectro_db_solo_hint
  ///
  /// In en, this message translates to:
  /// **'Per-channel settings override Global (window size & dB) and display a badge beside the channel.'**
  String get waveSpectroDbSoloHint;

  /// wave.spectro_db_solo_manual
  ///
  /// In en, this message translates to:
  /// **'Solo Manual'**
  String get waveSpectroDbSoloManual;

  /// wave.spectro_db_tip
  ///
  /// In en, this message translates to:
  /// **'Adjust spectrogram STFT window length (default 5s) and dB color scale, globally or per channel'**
  String get waveSpectroDbTip;

  /// wave.spectro_window
  ///
  /// In en, this message translates to:
  /// **'Window size'**
  String get waveSpectroWindow;

  /// wave.stale_banner (Pocket only)
  ///
  /// In en, this message translates to:
  /// **'Data interrupted: showing data from {age} ago'**
  String waveStaleBanner({required Object age});

  /// wave.status_anomaly
  ///
  /// In en, this message translates to:
  /// **'Anomaly (QC)'**
  String get waveStatusAnomaly;

  /// wave.status_desc_anomaly
  ///
  /// In en, this message translates to:
  /// **'Dead/flat, clipped, or severe baseline drift; excluded from picking, location, and magnitudes'**
  String get waveStatusDescAnomaly;

  /// wave.status_desc_incomplete_data
  ///
  /// In en, this message translates to:
  /// **'Waveform has gaps, interruptions, or pending segments in view'**
  String get waveStatusDescIncompleteData;

  /// wave.status_desc_low_sample_rate
  ///
  /// In en, this message translates to:
  /// **'Sample rate below 20 Hz; AI picking unavailable (manual/observation only)'**
  String get waveStatusDescLowSampleRate;

  /// wave.status_desc_missing_channels
  ///
  /// In en, this message translates to:
  /// **'Incomplete 3-component triplet (missing Z or horizontals)'**
  String get waveStatusDescMissingChannels;

  /// wave.status_desc_missing_response
  ///
  /// In en, this message translates to:
  /// **'No valid instrument response or epoch out of range; cannot deconvolve or compute magnitudes'**
  String get waveStatusDescMissingResponse;

  /// wave.status_desc_no_data
  ///
  /// In en, this message translates to:
  /// **'No waveform samples in current view (awaiting stream, empty, or read failed)'**
  String get waveStatusDescNoData;

  /// wave.status_desc_no_location
  ///
  /// In en, this message translates to:
  /// **'Station coordinates missing; cannot locate or plot on map'**
  String get waveStatusDescNoLocation;

  /// wave.status_desc_ready
  ///
  /// In en, this message translates to:
  /// **'All checks passed; ready for picking, location, magnitudes, and intensity analysis'**
  String get waveStatusDescReady;

  /// wave.status_desc_teleseismic
  ///
  /// In en, this message translates to:
  /// **'A distant large earthquake\'\'s long-period waves swing the baseline; the instrument is healthy and stays in picking, location, and magnitudes'**
  String get waveStatusDescTeleseismic;

  /// wave.status_desc_vertical_only
  ///
  /// In en, this message translates to:
  /// **'The station lists a vertical component alone, so nothing is missing; its P serves location and the teleseismic magnitudes'**
  String get waveStatusDescVerticalOnly;

  /// wave.status_incomplete_data
  ///
  /// In en, this message translates to:
  /// **'Incomplete data'**
  String get waveStatusIncompleteData;

  /// wave.status_line
  ///
  /// In en, this message translates to:
  /// **'{status}: {detail}'**
  String waveStatusLine({required Object detail, required Object status});

  /// wave.status_low_sample_rate
  ///
  /// In en, this message translates to:
  /// **'Low sample rate'**
  String get waveStatusLowSampleRate;

  /// wave.status_missing_channels
  ///
  /// In en, this message translates to:
  /// **'Missing components'**
  String get waveStatusMissingChannels;

  /// wave.status_missing_response
  ///
  /// In en, this message translates to:
  /// **'Missing response'**
  String get waveStatusMissingResponse;

  /// wave.status_no_data
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get waveStatusNoData;

  /// wave.status_no_location
  ///
  /// In en, this message translates to:
  /// **'Missing location'**
  String get waveStatusNoLocation;

  /// wave.status_note
  ///
  /// In en, this message translates to:
  /// **'{status} ({note})'**
  String waveStatusNote({required Object note, required Object status});

  /// wave.status_ready
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get waveStatusReady;

  /// wave.status_sub_gaps
  ///
  /// In en, this message translates to:
  /// **'Waveform gaps'**
  String get waveStatusSubGaps;

  /// wave.status_teleseismic
  ///
  /// In en, this message translates to:
  /// **'Teleseismic'**
  String get waveStatusTeleseismic;

  /// wave.status_vertical_only
  ///
  /// In en, this message translates to:
  /// **'Vertical only'**
  String get waveStatusVerticalOnly;

  /// wave.toolbar
  ///
  /// In en, this message translates to:
  /// **'Wave toolbar'**
  String get waveToolbar;

  /// wave.toolbar.channels
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get waveToolbarChannels;

  /// wave.toolbar.filter
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get waveToolbarFilter;

  /// wave.toolbar.more
  ///
  /// In en, this message translates to:
  /// **'More tools'**
  String get waveToolbarMore;

  /// wave.toolbar.pick_tools
  ///
  /// In en, this message translates to:
  /// **'Pick tools'**
  String get waveToolbarPickTools;

  /// wave.toolbar.view_scope
  ///
  /// In en, this message translates to:
  /// **'Applies to'**
  String get waveToolbarViewScope;

  /// wave.view
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get waveView;

  /// wave.view_apply_all
  ///
  /// In en, this message translates to:
  /// **'Apply view to all channels'**
  String get waveViewApplyAll;

  /// wave.view_mixed (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Mixed view modes; tap W/S/G/O to unify'**
  String get waveViewMixed;

  /// wave.view_need_rows
  ///
  /// In en, this message translates to:
  /// **'No wave rows loaded'**
  String get waveViewNeedRows;

  /// wave.view_scope_all
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get waveViewScopeAll;

  /// wave.view_scope_all_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'W/S/G/O applies to all channels; tap a row label or here to target a single channel'**
  String get waveViewScopeAllTip;

  /// wave.view_scope_selected
  ///
  /// In en, this message translates to:
  /// **'{n} sel'**
  String waveViewScopeSelected({required Object n});

  /// wave.view_scope_selected_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'W/S/G/O applies only to selected channel(s); tap to clear selection and apply to all'**
  String get waveViewScopeSelectedTip;

  /// wave.waiting
  ///
  /// In en, this message translates to:
  /// **'Waiting for data…'**
  String get waveWaiting;

  /// wave.weight
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get waveWeight;

  /// wave.with_key
  ///
  /// In en, this message translates to:
  /// **'{label} ({key})'**
  String waveWithKey({required Object key, required Object label});

  /// wave.zoom_in (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Half the time span'**
  String get waveZoomIn;

  /// wave.zoom_out (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Twice the time span'**
  String get waveZoomOut;

  /// waves.archive_empty
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get wavesArchiveEmpty;

  /// waves.archive_loading
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get wavesArchiveLoading;

  /// waves.arm_tip (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'The next tap on a row places this phase (tap this button again to cancel)'**
  String get wavesArmTip;

  /// waves.back_to_live
  ///
  /// In en, this message translates to:
  /// **'Back to live'**
  String get wavesBackToLive;

  /// waves.empty (Pocket wording)
  ///
  /// In en, this message translates to:
  /// **'Tap a component under Stations on the left, or a station on the map, to add waveforms.'**
  String get wavesEmpty;

  /// waves.failed
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get wavesFailed;

  /// waves.live
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get wavesLive;

  /// xy.baz
  ///
  /// In en, this message translates to:
  /// **'BAZ {deg}°'**
  String xyBaz({required Object deg});

  /// xy.end
  ///
  /// In en, this message translates to:
  /// **'end'**
  String get xyEnd;

  /// xy.event_bearing
  ///
  /// In en, this message translates to:
  /// **'event BAZ {deg}° · Δ {km} km'**
  String xyEventBearing({required Object deg, required Object km});

  /// xy.missing
  ///
  /// In en, this message translates to:
  /// **'Missing components: {channels}'**
  String xyMissing({required Object channels});

  /// xy.no_samples
  ///
  /// In en, this message translates to:
  /// **'Not enough samples'**
  String get xyNoSamples;

  /// xy.peak
  ///
  /// In en, this message translates to:
  /// **'Peak {freq} Hz · {db} dB'**
  String xyPeak({required Object db, required Object freq});

  /// xy.readout_reference
  ///
  /// In en, this message translates to:
  /// **'{name} {db} dB'**
  String xyReadoutReference({required Object db, required Object name});

  /// xy.readout_spectra
  ///
  /// In en, this message translates to:
  /// **'{freq} Hz ({period} s)  {db} dB'**
  String xyReadoutSpectra({
    required Object db,
    required Object freq,
    required Object period,
  });

  /// xy.response_missing
  ///
  /// In en, this message translates to:
  /// **'counts: no instrument response, so no NLNM/NHNM'**
  String get xyResponseMissing;

  /// xy.response_out_of_range
  ///
  /// In en, this message translates to:
  /// **'counts: no instrument response covers this window, so no NLNM/NHNM'**
  String get xyResponseOutOfRange;

  /// xy.response_removed
  ///
  /// In en, this message translates to:
  /// **'response removed'**
  String get xyResponseRemoved;

  /// xy.response_unsupported
  ///
  /// In en, this message translates to:
  /// **'counts: the instrument response gives no acceleration, so no NLNM/NHNM'**
  String get xyResponseUnsupported;

  /// xy.start
  ///
  /// In en, this message translates to:
  /// **'start'**
  String get xyStart;

  /// xy.welch
  ///
  /// In en, this message translates to:
  /// **'Welch, Hann {seconds} s × {segments}, {overlap}% overlap'**
  String xyWelch({
    required Object overlap,
    required Object seconds,
    required Object segments,
  });
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'ko', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
