// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get a11yBack => '뒤로';

  @override
  String get a11yClearSearch => '검색 지우기';

  @override
  String a11yCrosshair({required Object time}) {
    return '십자선 위치 $time';
  }

  @override
  String a11yEventMarker({required Object magnitude, required Object time}) {
    return '지진 $magnitude, $time';
  }

  @override
  String get a11yMapZoomIn => '지도 확대';

  @override
  String get a11yMapZoomOut => '지도 축소';

  @override
  String get a11yMore => '옵션 더보기';

  @override
  String get a11yPanelTabs => '패널 탭';

  @override
  String a11yPickMarker({
    required Object phase,
    required Object station,
    required Object time,
  }) {
    return '$station의 $phase 피킹, $time';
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
    return '관측소 $station, $status';
  }

  @override
  String a11yUnread({required Object n}) {
    return '읽지 않음 $n개';
  }

  @override
  String get aboutVersion => '버전';

  @override
  String get actionClose => '닫기';

  @override
  String get actionConnect => '연결';

  @override
  String get actionDisconnect => '연결 해제';

  @override
  String get actionDone => '완료';

  @override
  String get actionNext => '다음';

  @override
  String get actionQuit => '종료';

  @override
  String get actionRestart => '다시 시작';

  @override
  String get actionSettings => '설정';

  @override
  String get analysisAcc => '가속도';

  @override
  String get analysisAriasIntensity => 'Arias 강도 (Iₐ)';

  @override
  String get analysisAvailableEpochs => '라이브러리 내 사용 가능한 기간';

  @override
  String get analysisAxisAriasPercent => 'Arias 강도 (%)';

  @override
  String get analysisAxisFourierAmplitude => '푸리에 진폭';

  @override
  String get analysisAxisJmaIntensity => 'JMA 진도';

  @override
  String get analysisBadge1comp => '1성분';

  @override
  String get analysisBadge3comp => '3성분';

  @override
  String get analysisBracketedDuration => '유효 지속시간 (Bracketed)';

  @override
  String get analysisCalAuto => '자동 응답 보정 (DB / FDSN)';

  @override
  String get analysisCalGdms => 'GDMS 사전 보정 (10⁴ counts/gal)';

  @override
  String get analysisCalibrationMode => '보정 모드';

  @override
  String get analysisColStandard => '기준 / 지표';

  @override
  String get analysisColVector => '3D 벡터';

  @override
  String get analysisComputing => '기기 응답 제거 및 진도 계산 중…';

  @override
  String analysisDeconvParams({
    required Object preFilt,
    required Object waterLevel,
  }) {
    return 'pre_filt = [$preFilt] Hz · water_level = $waterLevel dB';
  }

  @override
  String get analysisDisp => '변위';

  @override
  String get analysisDominantFreq => '우세 주파수';

  @override
  String get analysisDropNoResponse =>
      '파일 중 기기 응답 파일(SEED RESP, SeisComP XML, StationXML)이 없습니다';

  @override
  String get analysisDropRelease => '놓아서 응답 파일을 추가한 뒤 임시 사용 또는 저장을 선택하세요';

  @override
  String get analysisDurationTableTitle => '진도 계급별 지속시간 (CWA / JMA)';

  @override
  String get analysisEngTableTitle => '공학 지반운동 지표';

  @override
  String get analysisFourierTitle => '푸리에 진폭 스펙트럼';

  @override
  String get analysisGmTableTitle => '최대 지반운동 비교';

  @override
  String get analysisHorizontal => '수평';

  @override
  String get analysisHusidTitle => 'Husid 정규화 에너지 (Arias)';

  @override
  String get analysisHvsrNeed3comp => 'H/V 계산에는 3성분이 필요합니다';

  @override
  String get analysisHvsrTitle => 'H/V 스펙트럼 비 (HVSR)';

  @override
  String get analysisJmaRtTitle => 'JMA 실시간 진도 (참고)';

  @override
  String analysisLpgmClass({required Object n}) {
    return '계급 $n';
  }

  @override
  String analysisMetaDamping({required Object h}) {
    return '감쇠 h = $h';
  }

  @override
  String analysisMetaWindow({
    required Object dur,
    required Object end,
    required Object start,
  }) {
    return '구간 $start–$end ($dur s)';
  }

  @override
  String get analysisMissingRespDesc =>
      '파형 시각에 해당하는 유효한 기기 응답이 이 채널에 없습니다. 잘못된 진도와 물리 단위를 방지하기 위해 분석을 건너뛰었습니다.';

  @override
  String get analysisMissingRespDropHint =>
      '이 페이지에 응답 파일을 끌어다 놓거나, 기기 응답 설정에서 SEED RESP, SeisComP XML, StationXML 파일 또는 폴더를 가져오세요. 가져오면 분석이 다시 실행됩니다.';

  @override
  String get analysisMissingRespGdmsHint =>
      '이 파형이 이미 GDMS 사전 보정(10⁴ counts/gal)된 경우 도구 모음에서 GDMS 모드로 전환하세요.';

  @override
  String get analysisMissingRespTitle => '기기 응답 필요';

  @override
  String get analysisOutOfRangeTitle => '기기 응답 유효 기간 범위 초과';

  @override
  String get analysisParzenSmoothing => '0.4 Hz Parzen 스무딩';

  @override
  String get analysisPgaSeriesTitle => 'PGA (3D 벡터) · CWA PGA 계급';

  @override
  String analysisPgaSingleAxis({required Object pga}) {
    return '단일 성분 PGA $pga gal';
  }

  @override
  String get analysisPgvNoteUnder80 => 'PGA < 80 gal: CWA 계급은 PGA 기준 사용';

  @override
  String get analysisPgvSeriesTitle =>
      'PGV (3D 벡터) · CWA PGV 계급 (PGA ≥ 80 gal)';

  @override
  String get analysisRateTooLow => '샘플링률 너무 낮음';

  @override
  String get analysisRespColAxis => '축';

  @override
  String get analysisRespColEpoch => '유효 기간';

  @override
  String get analysisRespColFile => '응답 파일';

  @override
  String get analysisRespColSensitivity => '감도';

  @override
  String get analysisRespColStatus => '상태';

  @override
  String get analysisRespColUnits => '단위';

  @override
  String analysisRespFileStages({
    required Object file,
    required Object format,
    required Object n,
  }) {
    return '$file ($format, $n단계)';
  }

  @override
  String get analysisRespTableTitle => '기기 응답 디컨볼루션 점검';

  @override
  String get analysisResponseSpectraHeading => '응답 스펙트럼 (0.05–20 s)';

  @override
  String get analysisRmsAcc => 'RMS 가속도 (D₅₋₉₅)';

  @override
  String get analysisSaTitle => '유사 가속도 응답 스펙트럼 (Sa)';

  @override
  String analysisSampleCount({required Object n}) {
    return '$n개 샘플';
  }

  @override
  String get analysisScaleCsis => '중국 CSIS';

  @override
  String get analysisScaleCwa => '대만 CWA 2020';

  @override
  String get analysisScaleCwaOld => 'CWA 2020 이전';

  @override
  String get analysisScaleJma => '일본 JMA';

  @override
  String get analysisScaleLpgm => '일본 LPGM';

  @override
  String get analysisScaleMmi => 'USGS MMI';

  @override
  String get analysisShareBtn => '이미지 공유';

  @override
  String get analysisShareCopied => '2400×1760 상세 분석 PNG를 클립보드에 복사했습니다.';

  @override
  String get analysisShareTitle => '상세 지반운동 및 진도 보고서';

  @override
  String get analysisShareWatermark => 'QuakeNeko 지반운동 및 진도 보고서';

  @override
  String get analysisStatusCalibrated => '기기 응답 제거됨';

  @override
  String get analysisStatusUncalibrated =>
      '유효한 응답 기간 미적용 (RESP / SeisComP XML / StationXML 파일을 가져오세요)';

  @override
  String get analysisSvTitle => '상대 속도 응답 스펙트럼 (Sv)';

  @override
  String get analysisTabHusid => 'Arias / Husid';

  @override
  String get analysisTabHvsr => 'HVSR';

  @override
  String get analysisTabLpgm => 'LPGM';

  @override
  String get analysisVel => '속도';

  @override
  String get analysisWaveformTime => '파형 구간';

  @override
  String get analysisWindowFull => '전체 버퍼';

  @override
  String get analysisWindowTitle => '지반운동 분석';

  @override
  String get analysisWindowViewport => '현재 보기';

  @override
  String get appName => 'QuakeNeko Pocket';

  @override
  String armCancel({required Object phase}) {
    return '$phase 표시 취소';
  }

  @override
  String armHint({required Object phase}) {
    return '파형을 탭하여 $phase를 표시하세요. 누르고 있으면 시각을 먼저 볼 수 있고, 손을 떼면 표시됩니다';
  }

  @override
  String armRelease({required Object phase}) {
    return '손을 떼면 $phase 표시';
  }

  @override
  String get axisEastCounts => '동서 (counts)';

  @override
  String get axisFrequencyHz => '주파수 (Hz)';

  @override
  String get axisH1Counts => '수평 1 (counts)';

  @override
  String get axisH2Counts => '수평 2 (counts)';

  @override
  String get axisNorthCounts => '남북 (counts)';

  @override
  String get axisPeriodS => '주기 (s)';

  @override
  String get axisPsdAcceleration => 'PSD (dB re 1 (m/s²)²/Hz)';

  @override
  String get axisPsdCounts => 'PSD (dB re 1 count²/Hz)';

  @override
  String get backgroundBlocked =>
      'QuakeNeko 또는 백그라운드 감시의 알림이 꺼져 있어 앱을 벗어나면 감시가 멈춥니다. 여기 또는 시스템 설정에서 허용하세요.';

  @override
  String get backgroundChannel => '백그라운드 감시';

  @override
  String get backgroundDenied =>
      '백그라운드 감시는 알림을 표시해야 하는데 시스템에서 허용되지 않아 꺼진 상태입니다. 여기에서 알림을 허용하세요. 전에 거부했다면 시스템 설정에서 허용하세요.';

  @override
  String get backgroundIosNote =>
      'iOS에서는 앱이 백그라운드에서 감시를 계속할 수 없습니다. 앱을 벗어나거나 화면을 잠그면 자동 감시가 멈추고 알림도 보내지 않습니다.';

  @override
  String get backgroundKeep => '백그라운드에서도 계속 감시';

  @override
  String get backgroundKeepTip =>
      '앱을 벗어나거나 화면을 잠가도 데이터를 계속 받아 지진을 찾습니다. 배터리와 모바일 데이터를 더 쓰며, 감시하는 동안 알림이 계속 표시됩니다. 알림에서 멈출 수 있습니다.';

  @override
  String get backgroundMonitorNote =>
      '자동 감시는 앱이 열려 있을 때만 작동합니다. 백그라운드로 전환하거나 화면을 잠그면 멈추며 알림도 보내지 않습니다.';

  @override
  String get backgroundMonitorNoteKept =>
      '자동 감시는 백그라운드에서도, 화면을 잠가도 계속됩니다. 최근 앱 목록에서 앱을 밀어 없애면 끝납니다.';

  @override
  String get backgroundNoticeError => '자동 감시에 오류가 발생함';

  @override
  String get backgroundNoticeErrorBody => '앱을 열어 로그를 확인하세요.';

  @override
  String get backgroundNoticeNoData => '관측소가 부족해 지진 위치를 구할 수 없음';

  @override
  String get backgroundNoticeOffline => '관측소에 연결되지 않음';

  @override
  String get backgroundNoticeOfflineBody => '데이터가 다시 들어올 때까지 지진을 감지할 수 없습니다.';

  @override
  String get backgroundNoticeRunning => '자동 감시 작동 중';

  @override
  String get backgroundRefused =>
      '시스템이 QuakeNeko의 백그라운드 실행을 허용하지 않아 앱을 벗어나면 감시가 멈춥니다.';

  @override
  String get backgroundRestricted =>
      '시스템이 QuakeNeko의 배터리 사용을 제한하고 있어 앱을 벗어나면 감시가 멈춥니다. 시스템 설정에서 이 앱의 배터리 항목을 바꾸세요.';

  @override
  String backgroundStations({required Object live, required Object total}) {
    return '관측소 $total곳 중 $live곳이 실시간 데이터를 보내는 중';
  }

  @override
  String get backgroundStop => '감시 중지';

  @override
  String backupApplied({required Object n}) {
    return '가져온 섹션: $n';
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
    return '적용 ($n)';
  }

  @override
  String get backupCancel => '취소';

  @override
  String backupChangesFor({required Object mode}) {
    return '$mode 기준 변경 사항';
  }

  @override
  String get backupExpired => '미리 보기가 만료되었습니다. 파일을 다시 가져오세요.';

  @override
  String get backupExport => '내보내기…';

  @override
  String get backupExportHint =>
      '선택한 섹션을 .json.gz 파일로 저장합니다. 창 위치와 기기 응답은 직접 선택하지 않으면 제외됩니다.';

  @override
  String get backupExportTitle => '설정 내보내기';

  @override
  String backupExported({required Object path, required Object size}) {
    return '$path ($size)에 저장됨';
  }

  @override
  String backupFailed({required Object detail}) {
    return '백업 실패: $detail';
  }

  @override
  String backupFileMeta({required Object created, required Object version}) {
    return 'QuakeNeko $version에서 저장됨 · $created';
  }

  @override
  String get backupImport => '가져오기…';

  @override
  String get backupImportHint =>
      '설정 파일을 열어 변경될 내용을 미리 보여줍니다. 적용하기 전에는 아무것도 바뀌지 않습니다.';

  @override
  String get backupImportTitle => '설정 가져오기';

  @override
  String get backupIncludeDownloaded => '다운로드된 응답 포함';

  @override
  String backupIncludeDownloadedCount({
    required Object items,
    required Object size,
  }) {
    return '$items개 기간 · $size';
  }

  @override
  String get backupLoading => '설정을 읽는 중…';

  @override
  String get backupMode => '가져오기 모드';

  @override
  String get backupModeMerge => '병합';

  @override
  String get backupModeOverwrite => '덮어쓰기';

  @override
  String get backupModeSkip => '건너뛰기';

  @override
  String get backupNoChange => '변경 없음';

  @override
  String get backupProblemAppliesOnRestart => '다시 시작한 후 적용됩니다';

  @override
  String get backupProblemCorruptGzip => '압축 파일이 손상되었습니다';

  @override
  String get backupProblemDroppedReference => '참조가 제거됩니다';

  @override
  String get backupProblemDuplicateKey => '중복된 항목입니다';

  @override
  String get backupProblemInvalidJson => '올바른 JSON 파일이 아닙니다';

  @override
  String get backupProblemInvalidSection => '섹션 형식이 올바르지 않습니다';

  @override
  String get backupProblemInvalidValue => '잘못된 값입니다';

  @override
  String get backupProblemMissingField => '필수 필드가 누락되었습니다';

  @override
  String get backupProblemNewerSchema => '더 새로운 버전의 QuakeNeko에서 저장되었습니다';

  @override
  String get backupProblemNotAnArchive => 'QuakeNeko 설정 파일이 아닙니다';

  @override
  String get backupProblemNotGzipOrJson => 'gzip 또는 JSON 파일이 아닙니다';

  @override
  String get backupProblemTooLarge => '파일이 너무 큽니다';

  @override
  String get backupProblemUnknownSection => '이 버전에서 알 수 없는 항목입니다';

  @override
  String get backupProblemUnsupportedVersion => '이 버전에서 읽을 수 없는 형식으로 저장되었습니다';

  @override
  String get backupReadOnly => '더 새로운 버전의 QuakeNeko에서 저장되어 내보낼 수 없습니다';

  @override
  String backupRedacted({required Object ids}) {
    return '다음 URL에서 로그인 정보가 제거되었습니다: $ids';
  }

  @override
  String get backupRestartNeeded => '일부 가져온 설정은 다시 시작한 후 적용됩니다.';

  @override
  String get backupSectionChannelPrefs => '채널별 표시';

  @override
  String get backupSectionDisplay => '표시';

  @override
  String get backupSectionGeneral => '일반';

  @override
  String get backupSectionKeybindings => '단축키';

  @override
  String get backupSectionLocate => '피킹 및 진원 결정';

  @override
  String get backupSectionMap => '지도';

  @override
  String get backupSectionMonitor => '자동 감시';

  @override
  String get backupSectionResponses => '기기 응답';

  @override
  String get backupSectionSources => '데이터 소스';

  @override
  String get backupSectionStations => '관측소 선택';

  @override
  String get backupSectionSubscriptions => '구독 채널';

  @override
  String get backupSectionTime => '시간 서버';

  @override
  String get backupSectionWindow => '창 위치';

  @override
  String get backupSectionWorkspace => '메인 창 레이아웃';

  @override
  String backupSummaryChannelPrefsOne({required Object count}) {
    return '채널 $count개';
  }

  @override
  String backupSummaryChannelPrefsOther({required Object count}) {
    return '채널 $count개';
  }

  @override
  String backupSummaryDisplay({
    required Object density,
    required Object palette,
    required Object picks,
    required Object window,
  }) {
    return '$density 밀도, 피킹: $picks, $palette 색상표, 스펙트로그램 창 $window s';
  }

  @override
  String get backupSummaryEmpty => '—';

  @override
  String backupSummaryGeneral({
    required Object locale,
    required Object theme,
    required Object timezone,
  }) {
    return '$locale, $timezone, $theme 테마';
  }

  @override
  String backupSummaryKeybindingsOne({required Object count}) {
    return '변경된 단축키 $count개';
  }

  @override
  String backupSummaryKeybindingsOther({required Object count}) {
    return '변경된 단축키 $count개';
  }

  @override
  String backupSummaryLocate({required Object model, required Object terms}) {
    return '$model, $terms';
  }

  @override
  String backupSummaryMap({required Object base_}) {
    return '$base_ 배경 지도';
  }

  @override
  String backupSummaryMonitor({
    required Object magnitude,
    required Object step,
    required Object window,
  }) {
    return '$window s 범위에서 $step s마다, M$magnitude 알림';
  }

  @override
  String backupSummaryNewerSchema({required Object schema}) {
    return '더 새로운 버전의 QuakeNeko에서 저장됨 (스키마 $schema)';
  }

  @override
  String get backupSummaryNtpBuiltIn => '내장 NTP 서버';

  @override
  String backupSummaryNtpServer({required Object host}) {
    return 'NTP 서버 $host';
  }

  @override
  String backupSummaryResponsesOne({
    required Object count,
    required Object downloaded,
    required Object imported,
    required Object stations,
  }) {
    return '응답 기간 $count개 (가져옴 $imported, 다운로드됨 $downloaded), 관측소: $stations';
  }

  @override
  String backupSummaryResponsesOther({
    required Object count,
    required Object downloaded,
    required Object imported,
    required Object stations,
  }) {
    return '응답 기간 $count개 (가져옴 $imported, 다운로드됨 $downloaded), 관측소: $stations';
  }

  @override
  String get backupSummarySeparator => ', ';

  @override
  String backupSummarySourcesOne({
    required Object count,
    required Object names,
  }) {
    return '소스 $count개: $names';
  }

  @override
  String backupSummarySourcesOther({
    required Object count,
    required Object names,
  }) {
    return '소스 $count개: $names';
  }

  @override
  String get backupSummaryStationTermsOff => '관측소 보정 끔';

  @override
  String get backupSummaryStationTermsOn => '관측소 보정 켬';

  @override
  String backupSummaryStationsOne({
    required Object count,
    required Object picker,
  }) {
    return '이력 관측소 $count개, $picker 피커';
  }

  @override
  String backupSummaryStationsOther({
    required Object count,
    required Object picker,
  }) {
    return '이력 관측소 $count개, $picker 피커';
  }

  @override
  String backupSummarySubscriptions({
    required Object pinned,
    required Object unpinned,
  }) {
    return '채널: 고정 $pinned, 비고정 $unpinned';
  }

  @override
  String backupSummaryWindowOne({required Object count}) {
    return '창 $count개';
  }

  @override
  String backupSummaryWindowOther({required Object count}) {
    return '창 $count개';
  }

  @override
  String backupSummaryWorkspaceOne({required Object count}) {
    return '채널 행 $count개';
  }

  @override
  String backupSummaryWorkspaceOther({required Object count}) {
    return '채널 행 $count개';
  }

  @override
  String backupWhyError({required Object reason}) {
    return '가져올 수 없음: $reason';
  }

  @override
  String get backupWhyUnknown => '이 버전에서 알 수 없는 항목이므로 무시됩니다';

  @override
  String catalogDepth({required Object km}) {
    return '깊이 $km km';
  }

  @override
  String catalogFetchFailed({required Object text}) {
    return '목록을 업데이트하지 못했습니다: $text';
  }

  @override
  String get catalogLoading => '목록 불러오는 중…';

  @override
  String get catalogNone => '최근 7일간 M3+ 지진이 없습니다';

  @override
  String get catalogRefresh => '새로고침';

  @override
  String get catalogRetry => '다시 시도';

  @override
  String get catalogSource => 'USGS · 대만 인근 · 7일 · M≥3';

  @override
  String catalogUpdatedAt({required Object time}) {
    return '$time 업데이트됨';
  }

  @override
  String get cdBufferSpan => '버퍼 구간';

  @override
  String get cdColorLegendPriority => '우선순위 높은 순';

  @override
  String get cdColorLegendTitle => '상태 막대 색상 범례';

  @override
  String get cdCoords => '좌표 (위도 / 경도)';

  @override
  String get cdCopyAll => '상세 복사';

  @override
  String get cdDuration => '버퍼 길이';

  @override
  String get cdElev => '고도';

  @override
  String get cdEndpoint => '엔드포인트';

  @override
  String get cdEvDistAz => '거리 / 방위각';

  @override
  String get cdEvLocate => '진원 결정';

  @override
  String get cdEvMagnitudes => '규모';

  @override
  String get cdEvNoOrigin => '현재 이벤트가 아직 결정되지 않았습니다';

  @override
  String get cdEvNone => '없음';

  @override
  String get cdEvNotUsed => '미사용';

  @override
  String get cdEvUsed => '사용됨';

  @override
  String get cdEvent => '현재 이벤트';

  @override
  String get cdLatency => '실시간 지연';

  @override
  String get cdLoading => '채널 상세 조회 중…';

  @override
  String get cdMode => '모드';

  @override
  String get cdModeFile => '로컬 파일';

  @override
  String get cdModeHistory => '이력 조회';

  @override
  String get cdModeLive => '실시간 스트림';

  @override
  String get cdNoData => '데이터 없음';

  @override
  String get cdOrientation => '방위각 / 경사각';

  @override
  String get cdProtocol => '프로토콜';

  @override
  String get cdQcClippedPct => '레일 클리핑';

  @override
  String get cdQcDrift10s => '10초 기준선 드리프트 (90%)';

  @override
  String get cdQcDriftIqr => '2초 기준선 드리프트 (IQR)';

  @override
  String get cdQcDriftP95 => '2초 기준선 드리프트 (90%)';

  @override
  String get cdQcEncoding => '샘플 형식';

  @override
  String get cdQcFloat => '부동소수점';

  @override
  String get cdQcInteger => '정수 ADC';

  @override
  String get cdQcLocalAc => '2초 배경 AC';

  @override
  String get cdQcMean => '평균 (DC 오프셋)';

  @override
  String get cdQcMinMax => '최소 / 최대';

  @override
  String get cdQcNoSamples => '조회 구간에 사용 가능한 파형 샘플이 없습니다.';

  @override
  String get cdQcP2p => '피크 대 피크';

  @override
  String get cdQcPass => '통과';

  @override
  String get cdQcSamePct => '연속 동일 샘플';

  @override
  String get cdQcStationExcluded => '채널 정상 · 관측소 제외됨';

  @override
  String get cdQcStatus => 'QC 상태';

  @override
  String get cdQcWindow => 'QC 구간';

  @override
  String get cdRefresh => '새로고침';

  @override
  String get cdRespEpoch => '유효 기간';

  @override
  String get cdRespFormat => '형식 및 출처';

  @override
  String get cdRespMatchedDb => '라이브러리 일치';

  @override
  String get cdRespMatchedMetadata => '메타데이터 일치';

  @override
  String get cdRespMissing => '응답 없음';

  @override
  String get cdRespMissingHint =>
      '이 채널의 기기 응답을 찾을 수 없습니다. 설정에서 SEED RESP, SeisComP XML 또는 StationXML을 가져오세요.';

  @override
  String get cdRespOpenEnd => '현재';

  @override
  String get cdRespOutOfRange => '기간 범위 초과';

  @override
  String get cdRespOutOfRangeHint => '이 채널에 저장된 응답이 있지만 파형 시각을 포함하는 항목이 없습니다:';

  @override
  String get cdRespScalarOnly => '스칼라 감도만 있음 (PAZ 없음)';

  @override
  String get cdRespSensitivity => '전체 감도';

  @override
  String get cdRespStages => '단계';

  @override
  String get cdRespUnits => '입력 단위';

  @override
  String get cdResponse => '응답';

  @override
  String get cdSampleRate => '샘플링률';

  @override
  String get cdSamplesGaps => '샘플 / 구간 / 결측';

  @override
  String cdSamplesGapsFmt({
    required Object gaps,
    required Object samples,
    required Object segments,
  }) {
    return '$samples · $segments개 구간 · 결측 $gaps';
  }

  @override
  String get cdSecEvent => '현재 이벤트';

  @override
  String get cdSecIdentity => '관측소 및 채널';

  @override
  String get cdSecQc => '파형 QC';

  @override
  String get cdSecResponse => '기기 응답';

  @override
  String get cdSecSource => '소스 및 버퍼';

  @override
  String get cdSecStatus => '채널 상태';

  @override
  String get cdSiblings => '관측소 채널';

  @override
  String get cdSource => '소스';

  @override
  String get cdSourceName => '소스 이름';

  @override
  String get cdStation => '관측소';

  @override
  String cdStationQcBanner({required Object reason}) {
    return '참고: 이 관측소의 모든 수직 채널이 QC를 통과하지 못해($reason) 자동 피킹 및 규모 계산에서 제외되었습니다.';
  }

  @override
  String cdStatusDetailGaps({required Object n}) {
    return '버퍼에 파형 결측 $n개';
  }

  @override
  String cdStatusDetailLowRate({required Object hz}) {
    return '샘플링률 $hz Hz (20 Hz 미만, AI 피커 사용 불가)';
  }

  @override
  String get cdStatusDetailRespOutOfRange =>
      '응답 유효 기간이 이 파형 구간을 포함하지 않습니다. 가져온 응답 날짜를 확인하세요';

  @override
  String get cdTitle => '채널 상세';

  @override
  String get cdUnknown => '알 수 없음';

  @override
  String channelsStationCount({required Object n}) {
    return '$n개 관측소';
  }

  @override
  String get clockLocal => '로컬';

  @override
  String get clockNtp => 'NTP';

  @override
  String get clockUtc => 'UTC';

  @override
  String confirmAutopickBody({required Object n}) {
    return '수동 피킹이 $n개 있습니다. 자동 피킹을 실행하면 모든 수동 피킹을 지우고 처음부터 다시 피킹합니다. 계속할까요?';
  }

  @override
  String get confirmAutopickConfirm => '지우고 자동 피킹';

  @override
  String get confirmAutopickTitle => '수동 피킹 지우기';

  @override
  String get confirmCancel => '취소';

  @override
  String get confirmDiscard => '버리기';

  @override
  String get confirmSaveContinue => '저장 후 계속';

  @override
  String get confirmSeparator => ', ';

  @override
  String get confirmTitle => '저장되지 않은 변경 사항';

  @override
  String confirmUnsavedMany({required Object events}) {
    return '이벤트 $events에 저장되지 않은 변경 사항이 있습니다.';
  }

  @override
  String confirmUnsavedOne({required Object events}) {
    return '이벤트 $events에 저장되지 않은 변경 사항이 있습니다.';
  }

  @override
  String get crashReload => '다시 불러오기';

  @override
  String get crashTitle => 'QuakeNeko 인터페이스에 오류가 발생했습니다';

  @override
  String desksFull({required Object n}) {
    return '검토 창은 동시에 $n개까지 열 수 있습니다. 닫을 창을 선택하면 계속 진행됩니다.';
  }

  @override
  String get desksFullTitle => '검토 창이 한도에 도달함';

  @override
  String get desksNew => '새 검토 창';

  @override
  String get desksSwitch => '검토 창 전환';

  @override
  String desksUnsavedClose({required Object desk}) {
    return '“$desk” 창을 닫으면 이 변경 사항이 사라집니다.';
  }

  @override
  String get discordAdd => 'webhook 추가';

  @override
  String discordAddMax({required Object max}) {
    return 'webhook은 최대 $max개까지';
  }

  @override
  String get discordDelete => 'webhook 삭제';

  @override
  String get discordEmpty => '아직 webhook이 없습니다';

  @override
  String get discordEnabled => '사용';

  @override
  String get discordErrorDuplicate => '이 webhook은 이미 목록에 있습니다';

  @override
  String discordErrorLabel({required Object max}) {
    return '이름은 최대 $max자입니다';
  }

  @override
  String discordErrorMagnitude({required Object max, required Object min}) {
    return '임계값은 $min~$max 사이여야 합니다';
  }

  @override
  String get discordErrorUrl =>
      'Discord webhook URL이 아닙니다(https://discord.com/api/webhooks/…)';

  @override
  String get discordImageTheme => '보고서 이미지 색상';

  @override
  String get discordIntro => '자동 보고는 활성화되어 있고 규모가 임계값에 도달한 모든 webhook으로 전송됩니다.';

  @override
  String get discordLabel => '이름';

  @override
  String get discordLabelPlaceholder => '이름(선택)';

  @override
  String get discordMinMagnitude => '규모 임계값';

  @override
  String get discordMinMagnitudeTip => '규모가 이 값에 도달하면 이 webhook으로 전송합니다';

  @override
  String get discordModeEdit => '메시지 하나 편집';

  @override
  String get discordModeEditHint => '지진마다 메시지 하나를 후속 보고로 수정합니다. 최소 10초 간격';

  @override
  String get discordModeNew => '보고마다 새 메시지';

  @override
  String get discordModeNewHint => '각 보고를 새 메시지로 보냅니다. 후속 보고는 최소 30초 간격';

  @override
  String get discordSecretHint =>
      'Webhook URL은 비밀 정보입니다. 이 기기에만 저장되며 설정 내보내기에 포함되지 않습니다.';

  @override
  String get discordTest => '테스트';

  @override
  String get discordTestOk => '테스트 메시지를 보냈습니다. Discord 채널을 확인하세요';

  @override
  String get discordTestTip => '이 webhook으로 테스트 메시지를 보냅니다';

  @override
  String get discordTestingHint => '테스트 메시지를 보내는 중입니다(최대 90초 소요)';

  @override
  String get discordUpdateMode => '업데이트 방식';

  @override
  String get discordUrl => 'Webhook URL';

  @override
  String get discordUrlHide => 'URL 숨기기';

  @override
  String get discordUrlPlaceholder => 'https://discord.com/api/webhooks/…';

  @override
  String get discordUrlShow => 'URL 표시';

  @override
  String get discordWebhooks => 'Webhook';

  @override
  String engineVersion({required Object version}) {
    return '엔진 $version';
  }

  @override
  String get eventAddGlobalStations => '전 지구 관측소 추가';

  @override
  String get eventAddGlobalStationsTip =>
      'FDSN 관측소 서비스에서 진앙으로부터 2°–100° 범위의 전 지구 광대역 네트워크(IU, II, IC, CU, GT) 수직 채널을 조회해 방위각 분포에 따라 최대 30개소를 추가하고 규모를 계산합니다. 피킹이나 재결정은 수행하지 않습니다.';

  @override
  String eventAutoLocateIn({required Object seconds}) {
    return '$seconds s 후 진원 결정';
  }

  @override
  String get eventAutoLocating => '진원 결정 중…';

  @override
  String eventAutoRelocateIn({required Object seconds}) {
    return '$seconds s 후 재결정';
  }

  @override
  String eventAutoResult({
    required Object associated,
    required Object events,
    required Object unassociated,
  }) {
    return '이벤트 $events개 · 연관 $associated개 · 미연관 $unassociated개';
  }

  @override
  String eventAutoResultMissing({
    required Object associated,
    required Object channels,
    required Object events,
    required Object unassociated,
  }) {
    return '이벤트 $events개 · 연관 $associated개 · 미연관 $unassociated개. 데이터 없음: $channels';
  }

  @override
  String eventAutopickHint({required Object rows}) {
    return '화면의 파형 행 $rows개와 시간 구간에 대해 자동 피킹합니다';
  }

  @override
  String get eventAutopickNoClock => '엔진 시계를 기다리는 중…';

  @override
  String get eventAutopickNoRows => '파형 행이 없습니다. 왼쪽 관측소 목록에서 먼저 채널을 추가하세요';

  @override
  String eventBuildingTables({required Object queued}) {
    return '3D 주시표 생성 중 ($queued개 대기)';
  }

  @override
  String get eventBusy => '현재 단계가 끝날 때까지 기다려 주세요';

  @override
  String get eventCancelled => '취소되었습니다. 피킹과 진원은 변경되지 않았습니다.';

  @override
  String get eventCmtAxesTip => 'P축(압축)과 T축(인장)의 방위각 / 경사각';

  @override
  String get eventCmtComponents => '성분';

  @override
  String get eventCmtQuality => '품질';

  @override
  String eventCmtReasonLowSnrDetail({
    required Object band,
    required Object min,
    required Object n,
  }) {
    return '낮은 장주기 SNR ($band, $n/$min개소)';
  }

  @override
  String get eventCmtReasonMagDisagreement => 'Mw*가 참고 규모와 불일치';

  @override
  String eventCmtReasonMagDisagreementDetail({required Object detail}) {
    return '규모 불일치 ($detail)';
  }

  @override
  String get eventCmtReasonNoOrigin => '단층면해와 파형 적합을 역산하려면 먼저 진원을 결정하세요.';

  @override
  String get eventCmtReasonNotRun => 'CMT 역산이 아직 실행되지 않았습니다 (재결정 시 계산됨).';

  @override
  String get eventCmtReasonOutOfRange => '광대역 관측소가 그린 함수 거리 범위를 벗어남';

  @override
  String eventCmtReasonOutOfRangeDetail({required Object range}) {
    return '거리 범위($range) 내에 조건을 충족하는 광대역 관측소가 없습니다';
  }

  @override
  String get eventColAzimuth => '방위각';

  @override
  String get eventColDistance => '거리';

  @override
  String get eventColPhase => '위상';

  @override
  String get eventColPolarity => '극성';

  @override
  String get eventColResidual => '잔차';

  @override
  String get eventColStation => '관측소';

  @override
  String get eventColStations => '관측소';

  @override
  String get eventColTime => '시각';

  @override
  String get eventColType => '유형';

  @override
  String get eventColValue => '값';

  @override
  String get eventColWeight => '가중치';

  @override
  String get eventDepthPhasesAmbiguous => '깊이 위상: 판정 불가 (가능한 깊이가 여러 개)';

  @override
  String get eventDepthPhasesNoPeak => '깊이 위상: 판정 불가 (뚜렷한 피크 없음)';

  @override
  String eventDepthPhasesResolved({
    required Object count,
    required Object depth,
  }) {
    return '깊이 위상: 관측소 $count개소에서 $depth km';
  }

  @override
  String eventDepthPhasesTooFew({required Object count, required Object min}) {
    return '깊이 위상: 판정 불가 (사용 가능한 관측소 부족, $count/$min)';
  }

  @override
  String get eventDepthPhasesUnavailable => '깊이 위상: 판정 불가 (깊이 위상 주시표 없음)';

  @override
  String get eventDepthPhasesUnpaired => '깊이 위상: 판정 불가 (pP와 sP가 짝을 이루지 않음)';

  @override
  String get eventDepthPhasesUnstable => '깊이 위상: 판정 불가 (결과 불안정)';

  @override
  String get eventEmptyPicks =>
      '도구 모음에서 P 또는 S를 탭한 다음 파형의 도달 지점을 탭하거나 자동 피킹을 사용하세요.';

  @override
  String get eventEmptyPicksManual =>
      '도구 모음에서 P 또는 S를 탭한 다음 파형의 도달 지점을 탭하여 피킹을 표시하세요.';

  @override
  String eventError({required Object text}) {
    return '오류: $text';
  }

  @override
  String eventExportFailed({required Object format, required Object text}) {
    return '$format 내보내기 실패: $text';
  }

  @override
  String eventExported({required Object format, required Object path}) {
    return '$format 내보냄: $path';
  }

  @override
  String get eventFallback1d => '3D 주시표가 준비되지 않아 1D 모델로 진원을 결정했습니다';

  @override
  String eventFarPicksRelocated({
    required Object model,
    required Object picked,
  }) {
    return '원거리 관측소 $picked개소에서 P파 피킹; $model로 재결정';
  }

  @override
  String eventFarPicksRelocatedAgain({
    required Object again,
    required Object model,
    required Object picked,
  }) {
    return '원거리 관측소 $picked개소에서 P파 피킹 (새 진원 기준 2차 피킹 $again개소); $model로 재결정';
  }

  @override
  String get eventFocalMechanismTitle => '단층면해';

  @override
  String get eventFocalMechanismUnavailable => '단층면해 해 없음';

  @override
  String eventGlobalModel({
    required Object misfit,
    required Object model,
    required Object regional,
    required Object regionalMisfit,
  }) {
    return '피킹 적합도가 더 좋은 전 지구 주시표 $model로 결정했습니다: 오차 $misfit s ($regional $regionalMisfit s)';
  }

  @override
  String eventGlobalModelOnly({required Object misfit, required Object model}) {
    return '전 지구 주시표 $model로 결정했습니다: 오차 $misfit s (지역 모델에서 해를 찾지 못함)';
  }

  @override
  String eventGlobalModelOutside({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '관측소가 $chosenModel 및 다른 모든 지역 모델 영역 밖에 있어 전 지구 주시표 $model로 결정했습니다 (오차 $misfit s)';
  }

  @override
  String eventGlobalStationsAdded({
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object of_,
  }) {
    return '전 지구 관측소 $count개소 추가 ($min°–$max°), 방위각 피복 $bins/$of_';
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
    return '전 지구 관측소 $count개소 추가 ($min°–$max°), 방위각 피복 $bins/$of_; 데이터 없음 $missing개소';
  }

  @override
  String get eventGlobalStationsAllInScope =>
      '찾은 모든 전 지구 관측소가 이미 범위에 포함되어 있습니다';

  @override
  String eventGlobalStationsFailed({required Object text}) {
    return 'FDSN 관측소 서비스에 연결할 수 없습니다: $text';
  }

  @override
  String eventGlobalStationsFetchFailed({required Object text}) {
    return '전 지구 관측소 파형을 다운로드하지 못했습니다: $text';
  }

  @override
  String get eventGlobalStationsNoData => '선택한 전 지구 관측소에 이 이벤트의 파형이 없습니다';

  @override
  String get eventGlobalStationsNoFdsn =>
      'FDSN 관측소 서비스가 없습니다. FDSN 소스에서 이력을 조회하거나 설정에서 활성화하세요';

  @override
  String eventGlobalStationsNone({required Object services}) {
    return 'FDSN 관측소 서비스($services)에 진앙으로부터 2°–100° 범위의 전 지구 광대역 관측소가 없습니다';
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
    return '전 지구 관측소 $count개소 추가 ($min°–$max°), 방위각 피복 $bins/$of_; P파 피킹 $picked개소, $model로 재결정';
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
    return '전 지구 관측소 $count개소 추가 ($min°–$max°), 방위각 피복 $bins/$of_; P파 피킹 $picked개소 (새 진원 기준 2차 피킹 $again개소), $model로 재결정';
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
    return '전 지구 관측소 $count개소 추가 ($min°–$max°), 방위각 피복 $bins/$of_; 데이터 없음 $missing개소; P파 피킹 $picked개소, $model로 재결정';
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
    return '전 지구 관측소 $count개소 추가 ($min°–$max°), 방위각 피복 $bins/$of_; 데이터 없음 $missing개소; P파 피킹 $picked개소 (새 진원 기준 2차 피킹 $again개소), $model로 재결정';
  }

  @override
  String get eventGlobalStationsSuggest =>
      '전 지구 주시표로 결정되었습니다. 원거리 규모 계산의 방위각 피복을 위해 전 지구 관측소를 추가하세요';

  @override
  String get eventLoading => '이 구간의 데이터를 불러오는 중…';

  @override
  String get eventLocateFirst => '먼저 진원을 결정하세요';

  @override
  String eventLocatedFar({
    required Object far,
    required Object misfit,
    required Object model,
  }) {
    return '1000 km 이상 도달 $far개(피킹 단독 가중치)를 포함하여 $model로 결정했습니다 (오차 $misfit s)';
  }

  @override
  String get eventMagBoundCornerBelowBand =>
      '하한값: 적합 코너 주파수가 사용 가능한 대역의 하한(최저 사용 가능 주파수의 2배 이하)에 있습니다';

  @override
  String get eventMagBoundMbBbSaturation =>
      '하한값: 광대역 P파 속도는 mB_BB 8.0 이상에서 포화됩니다';

  @override
  String get eventMagBoundMbSaturation => '하한값: 단주기 P파 진폭은 mb 6.0 이상에서 포화됩니다';

  @override
  String get eventMagBoundMjSaturation => '하한값: 5초 변위 진폭은 Mj 8.0 이상에서 포화됩니다';

  @override
  String get eventMagBoundMlSaturation =>
      '하한값: Wood-Anderson 진폭은 6.5 이상에서 포화됩니다';

  @override
  String get eventMagBoundMs20Saturation =>
      '하한값: 20초 표면파 진폭은 Ms_20 8.0 이상에서 포화됩니다';

  @override
  String get eventMagBoundMsBbSaturation =>
      '하한값: 광대역 표면파 속도는 Ms_BB 8.0 이상에서 포화됩니다';

  @override
  String get eventMagBoundMwpSaturation => '하한값: 적분 P파 변위는 Mwp 7.5 이상에서 포화됩니다';

  @override
  String get eventMagBoundPdSaturation =>
      '하한값: 3초 P파 최대 변위(Pd)는 Mpd 6.0 이상에서 포화됩니다';

  @override
  String get eventMagBoundPlateauBelowBand =>
      '하한값: 대부분 관측소의 최저 적합 주파수가 0.2 Hz 하한에 있고 이 규모 지진의 Brune 코너가 하한의 2배보다 낮아 스펙트럼 평탄부가 대역 아래에 있습니다';

  @override
  String get eventMagBoundSpectralSaturation =>
      '하한값: Brune 스펙트럼 Mw는 6.0 이상에서 포화됩니다';

  @override
  String get eventMagBoundStressDropImplausible =>
      '하한값: 적합 코너 주파수에서 계산된 응력 강하가 100 MPa를 초과해 코너가 진원의 것이 아니며 스펙트럼 평탄부가 대역 아래에 있습니다';

  @override
  String get eventMagDeepSource =>
      '진원 깊이가 60 km보다 깊습니다. Mj 공식은 천발 지진용이므로 참고용으로만 사용하세요.';

  @override
  String get eventMagLowerBound => '하한값: 이 규모는 대지진에서 포화되므로 실제 규모는 더 클 수 있습니다';

  @override
  String get eventMagLowerBoundNote =>
      '≥ 표시는 하한값을 의미합니다. 계산 방식이 포화되어 실제 규모가 더 클 수 있습니다.';

  @override
  String get eventMagMbBbNote =>
      'mB_BB는 IASPEI (2013) 광대역 실체파 규모로, 20°–100° 거리 관측소의 수직 광대역 기록에서 최대 P파 지반 속도(0.2–30 s)를 사용합니다.';

  @override
  String get eventMagMbNote =>
      'mb는 IASPEI (2013) 단주기 실체파 규모로, 20°–100° 거리 관측소의 모의 WWSSN 단주기 수직 지진계에서 주기 3초 미만의 최대 P파 진폭을 사용하며 6 부근에서 포화됩니다.';

  @override
  String get eventMagMdNote => 'Md는 코다 지속시간으로 측정하며 기기 응답이 필요하지 않습니다.';

  @override
  String get eventMagMjNote =>
      'Mj는 JMA 변위 규모(Tsuboi 1954)로, 모의 5초 변위 지진계의 수평 최대 진폭을 사용하며 일본 2000 km 이내 천발 지진에 대해 보정되었습니다.';

  @override
  String get eventMagMs20Note =>
      'Ms_20은 IASPEI (2013) 20초 표면파 규모로, 20°–160° 거리 및 깊이 60 km 이내 지진에 대해 모의 WWSSN 장주기 수직 지진계의 18–22초 레일리파 진폭을 사용합니다.';

  @override
  String get eventMagMsBbNote =>
      'Ms_BB는 IASPEI (2013) 광대역 표면파 규모로, 2°–160° 거리 및 깊이 60 km 이내 지진에 대해 수직 광대역 기록의 최대 레일리파 지반 속도(3–60 s)를 사용합니다.';

  @override
  String get eventMagMwpNote =>
      'Mwp는 P파 모멘트 규모(Tsuboi et al. 1995)로, INGV Early-est 방식과 같이 5°–105° 거리 광대역 수직 기록에서 P파 후 120초 이내(S파 이전) 적분 P파 변위의 최댓값에 Bernardi et al. (2015) 거리 보정을 적용합니다(최소 4개소 중앙값). 약 7.5 이상에서는 과소평가됩니다.';

  @override
  String get eventMagMwpdNote =>
      'Mwpd는 지속시간-진폭 모멘트 규모(Lomax & Michelini 2009)로, INGV Early-est 방식과 같이 1–5 Hz P파 포락선에서 각 관측소의 진원 지속시간 T0를 구하고, 5°–90° 거리에서 T0까지(S파 이전) 수직 P파 변위의 양/음 면적 중 큰 값으로 모멘트를 계산하며 Bernardi et al. (2015) 거리 보정, 깊이 보정, 중앙값 T0 > 90 s일 때의 대지진 보정을 적용합니다(최소 4개소 중앙값). Early-est는 Mwp와 Mwpd가 모두 약 7.0에 도달할 때만 사용하며 7.2 이상에서 우선합니다.';

  @override
  String get eventMagMwwNote =>
      'Mww는 W위상 모멘트 규모(Kanamori & Rivera 2008)로, USGS 및 Duputel et al. (2012) 방식과 같이 5°–90° 거리 수직 광대역 기록의 W위상(P ~ P + 15 s/° × 거리)을 IRIS Syngine (PREM) 그린 함수로 역산해 편차 모멘트 텐서와 단층면해를 구합니다(최소 5개소). 장주기 W위상은 거의 포화되지 않아 USGS는 규모 6 이상 대부분의 지진에 Mww를 보고합니다.';

  @override
  String get eventMagOutOfRegion =>
      '진앙이 ML 공식이 보정된 대만 영역 밖에 있습니다. ML / ML*는 참고용으로만 사용하세요.';

  @override
  String get eventMagOutOfRegionMj =>
      '진앙이 Mj 공식(Tsuboi)이 보정된 일본 영역 밖에 있습니다. Mj는 참고용으로만 사용하세요.';

  @override
  String get eventMagReasonClipped => '파형 클리핑';

  @override
  String get eventMagReasonGreensFailed => '그린 함수 사용 불가 (IRIS Syngine)';

  @override
  String get eventMagReasonInsufficientWaveform => '파형 부족';

  @override
  String get eventMagReasonLowSnr => '낮은 SNR';

  @override
  String get eventMagReasonMissingBroadband3c => '광대역 3성분 없음';

  @override
  String get eventMagReasonMissingHorizontal => '수평 성분 누락';

  @override
  String get eventMagReasonNoDataInWindow => '측정 구간 이전에 기록 종료';

  @override
  String eventMagReasonNoDataInWindowDetail({required Object minutes}) {
    return '측정 구간 이전에 기록 종료: 진원시 이후 $minutes분까지 필요';
  }

  @override
  String get eventMagReasonNoGf => '그린 함수 없음';

  @override
  String get eventMagReasonNoPPicks => 'P파 피킹 없음';

  @override
  String get eventMagReasonNoResponse => '응답 없음';

  @override
  String get eventMagReasonNoWaveforms => '파형 없음';

  @override
  String get eventMagReasonOutOfRange => '공식의 거리 범위를 벗어난 관측소';

  @override
  String eventMagReasonOutOfRangeDetail({required Object range}) {
    return '공식의 거리 범위를 벗어난 관측소 ($range 필요)';
  }

  @override
  String get eventMagReasonPeriodOutOfRange => '계급 범위를 벗어난 주기';

  @override
  String eventMagReasonPeriodOutOfRangeDetail({required Object range}) {
    return '계급 범위를 벗어난 주기 ($range)';
  }

  @override
  String eventMagReasonPoorFit({required Object misfit}) {
    return 'W위상 적합 불량 (오차 $misfit)';
  }

  @override
  String get eventMagReasonQualityFailed => '기준 미달 적합도';

  @override
  String get eventMagReasonRecordEndsEarly => '신호 종료 전에 기록 종료';

  @override
  String get eventMagReasonRecordEndsEarlyCoda => '코다 종료 전에 기록 종료';

  @override
  String get eventMagReasonRecordEndsEarlyPeak => '최대 진폭 이전에 기록 종료';

  @override
  String get eventMagReasonRecordStartsLate => '기록 시작이 너무 늦음 (트리거 기록)';

  @override
  String eventMagReasonRecordStartsLateDetail({required Object need}) {
    return '기록 시작이 너무 늦음 (트리거 기록): P파 이전 $need 필요';
  }

  @override
  String eventMagReasonRecordTooShort({required Object time}) {
    return '$time 이후 데이터 충분';
  }

  @override
  String get eventMagReasonSaturated => '포화 또는 기록 길이 제한';

  @override
  String get eventMagReasonSaturatedAboveLimit => '포화 (Md 4.5 초과, 미사용)';

  @override
  String get eventMagReasonSaturatedRecordLimited =>
      '기록 길이 제한 (코다가 기록보다 길어 미사용)';

  @override
  String get eventMagReasonTooDeep => '표면파 규모에 비해 진원이 너무 깊음';

  @override
  String eventMagReasonTooDeepDetail({required Object limit}) {
    return '표면파 규모에 비해 진원이 너무 깊음 ($limit 이내 필요)';
  }

  @override
  String eventMagReasonTooFewStations({
    required Object min,
    required Object n,
  }) {
    return '관측소 부족 ($n/$min)';
  }

  @override
  String get eventMagReasonUnavailable => '계산되지 않음';

  @override
  String eventMagReasonWithStations({
    required Object reason,
    required Object stations,
  }) {
    return '$reason: $stations';
  }

  @override
  String get eventMagReasonWrongBand => '사용 가능한 수직 지진계 없음 (대역 또는 계기 불일치)';

  @override
  String eventMagWarningBelowLowerBound({
    required Object bound,
    required Object diff,
    required Object scale,
  }) {
    return '$scale 하한값 $bound보다 $diff 낮습니다';
  }

  @override
  String eventMagWarningFewStations({required Object n}) {
    return '관측소 수 부족: $n개소';
  }

  @override
  String eventMagWarningMomentMismatch({
    required Object count,
    required Object diff,
    required Object median,
  }) {
    return '다른 모멘트 규모 $count개의 중앙값 $median과 $diff만큼 차이납니다';
  }

  @override
  String eventMagWarningNearRupture({
    required Object length,
    required Object magnitude,
    required Object n,
    required Object near,
  }) {
    return '$n개소 중 $near개소가 진앙으로부터 단층 파열 길이 1배 이내(규모 $magnitude 기준 $length km)에 있습니다';
  }

  @override
  String eventMagWarningScatter({required Object n, required Object sigma}) {
    return '관측소 산포가 큼: $n개소 기준 σ $sigma';
  }

  @override
  String eventMagWarningShortWindow({
    required Object duration,
    required Object n,
    required Object short,
  }) {
    return '근거리 Mw: $n개소 중 $short개소에서 S파 구간이 진원 지속시간($duration s)보다 짧습니다';
  }

  @override
  String get eventMagWarningUnknown => '이 값은 부정확할 수 있습니다';

  @override
  String eventMagWarningLabel({required Object reasons}) {
    return '부정확할 수 있음: $reasons';
  }

  @override
  String get eventMagWarningNote => '부정확할 수 있음: 탭하여 사유 확인';

  @override
  String get eventMagWarningSep => '; ';

  @override
  String get eventMagWarningTitle => '부정확할 수 있음';

  @override
  String get eventMagnitudesStale => '진원 또는 피킹이 변경되어 규모가 최신이 아닐 수 있습니다';

  @override
  String get eventMethodAi => 'AI 피커';

  @override
  String get eventMethodManual => '수동';

  @override
  String eventModelInRegion({required Object model, required Object region}) {
    return '$model ($region)';
  }

  @override
  String eventModelWithFar({required Object farModel, required Object model}) {
    return '$model (1000 km 이상: $farModel)';
  }

  @override
  String eventModelWithTerms({required Object model}) {
    return '$model + 관측소 보정';
  }

  @override
  String eventMwwSkipClipped({required Object n}) {
    return '클리핑된 관측소 $n개소';
  }

  @override
  String eventMwwSkipGaps({required Object n}) {
    return '결측이 있는 관측소 $n개소';
  }

  @override
  String eventMwwSkipGreensFailed({required Object n}) {
    return '그린 함수 없는 관측소 $n개소';
  }

  @override
  String eventMwwSkipMedianScreen({required Object n}) {
    return '진폭이 중앙값에서 크게 벗어난 관측소 $n개소';
  }

  @override
  String eventMwwSkipMisfitScreen({required Object n}) {
    return '적합도가 낮은 관측소 $n개소';
  }

  @override
  String eventMwwSkipNoPTime({required Object n}) {
    return 'P파 시각 없는 관측소 $n개소';
  }

  @override
  String eventMwwSkipNoPolesZeros({required Object n}) {
    return '극점/영점 없는 관측소 $n개소 (감도만 있음)';
  }

  @override
  String eventMwwSkipNoResponse({required Object n}) {
    return '응답 없는 관측소 $n개소';
  }

  @override
  String eventMwwSkipOutOfRange({required Object n}) {
    return '5°–90° 범위를 벗어난 관측소 $n개소';
  }

  @override
  String eventMwwSkipRecordStartsLate({required Object n}) {
    return '기록 시작이 너무 늦은 관측소 $n개소';
  }

  @override
  String eventMwwSkipRecordTooShort({required Object n}) {
    return '기록이 너무 짧은 관측소 $n개소';
  }

  @override
  String get eventMwwSkipSeparator => '; ';

  @override
  String eventMwwSkipWrongBand({required Object n}) {
    return '광대역 지진계가 아닌 관측소 $n개소';
  }

  @override
  String eventNeedPicks({required Object picks, required Object stations}) {
    return '진원 결정에는 최소 3개 관측소에서 4개 이상의 피킹이 필요합니다 (현재 $stations개 관측소, $picks개)';
  }

  @override
  String get eventNoChannels => '이 이벤트에는 채널이 없습니다';

  @override
  String eventNoData({required Object channels}) {
    return '데이터 없음: $channels';
  }

  @override
  String eventNoEarthquake({required Object rejected}) {
    return '이 구간에서 지진이 감지되지 않았습니다 (미연관 피킹 $rejected개)';
  }

  @override
  String eventNoEarthquakeMissing({
    required Object channels,
    required Object rejected,
  }) {
    return '이 구간에서 지진이 감지되지 않았습니다 (미연관 피킹 $rejected개). 데이터 없음: $channels';
  }

  @override
  String get eventNoEventsDir => '이벤트 폴더가 설정되지 않아 이벤트를 저장하거나 열 수 없습니다';

  @override
  String get eventNoMagnitude => '규모 없음: 관측소 응답 또는 진폭이 누락되었습니다';

  @override
  String get eventNoStationCoordinates => '관측소 좌표가 없어 진원을 결정할 수 없습니다';

  @override
  String get eventNoStationsForTables => '주시표를 생성할 관측소가 없습니다';

  @override
  String eventNoSuchEvent({required Object id}) {
    return '해당 이벤트가 없습니다: $id';
  }

  @override
  String get eventNoSuchPick => '해당 피킹이 더 이상 존재하지 않습니다';

  @override
  String get eventNothingToRedo => '다시 실행할 작업이 없습니다';

  @override
  String get eventNothingToUndo => '실행 취소할 작업이 없습니다';

  @override
  String get eventOpenAnalyzeWindow => '먼저 분석 창을 여세요';

  @override
  String eventOpenFailed({required Object name, required Object text}) {
    return '$name 열기 실패: $text';
  }

  @override
  String eventOpened({required Object name}) {
    return '$name 열림';
  }

  @override
  String get eventOriginStale => '피킹이 변경되어 결과가 최신이 아닐 수 있습니다';

  @override
  String eventOtherModel({
    required Object chosenMisfit,
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '피킹 적합도가 더 좋은 다른 지역 모델 $model로 결정했습니다: 오차 $misfit s ($chosenModel $chosenMisfit s)';
  }

  @override
  String eventOtherModelOnly({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '다른 지역 모델 $model로 결정했습니다: 오차 $misfit s ($chosenModel에서 해를 찾지 못함)';
  }

  @override
  String eventOtherModelOutside({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '관측소가 $chosenModel 영역 밖에 있어 해당 지역 모델 $model로 결정했습니다 (오차 $misfit s)';
  }

  @override
  String eventPickerModel({required Object path, required Object text}) {
    return '피커 모델을 불러올 수 없습니다 ($path): $text';
  }

  @override
  String get eventPickerNotBuilt => '피커가 아직 준비되지 않았습니다';

  @override
  String eventPolarityCycle({required Object value}) {
    return '극성 $value. 탭하여 ▲ ▼ ? 순환';
  }

  @override
  String get eventRegionGeneric => '공용';

  @override
  String get eventRegionGlobal => '전 지구';

  @override
  String get eventRegionIndia => '인도';

  @override
  String get eventRegionItaly => '이탈리아';

  @override
  String get eventRegionJapan => '일본';

  @override
  String get eventRegionTaiwan => '대만';

  @override
  String get eventRegionUsa => '미국';

  @override
  String get eventRelocate => '재결정';

  @override
  String eventSaveFailed({required Object text}) {
    return '저장 실패: $text';
  }

  @override
  String eventSaved({required Object path}) {
    return '저장됨: $path';
  }

  @override
  String get eventTablesBuild => '생성';

  @override
  String eventUnknownCatalogId({required Object id}) {
    return '목록에 없는 이벤트입니다 ($id)';
  }

  @override
  String eventUnknownModel({required Object name}) {
    return '알 수 없는 속도 모델: $name';
  }

  @override
  String get eventWaveformFitCcTip =>
      '관측과 합성의 상관관계 (CC): 0.6 이상 ✓, 0.3 이상 ⚠, 0.3 미만 ✕';

  @override
  String eventWaveformFitMeta({required Object hi, required Object lo}) {
    return '변위, 관측소별 진폭 정규화 · $lo–$hi Hz';
  }

  @override
  String get eventWaveformFitNotSaved =>
      '이 이벤트에 파형 적합 결과가 저장되지 않았습니다. 재결정하여 생성하세요.';

  @override
  String get eventWaveformFitObs => '관측';

  @override
  String eventWaveformFitRowTip({
    required Object az,
    required Object dist,
    required Object shift,
    required Object station,
  }) {
    return '$station: 거리 $dist km, 방위각 $az°, 시간 이동 $shift s';
  }

  @override
  String get eventWaveformFitSyn => '합성';

  @override
  String get eventWaveformFitTitle => '파형 적합';

  @override
  String get eventWaveformFitUnavailable => '파형 적합 결과 없음';

  @override
  String eventWeightCycle({required Object value}) {
    return '가중치 $value. 탭하여 0–4 순환';
  }

  @override
  String eventWphaseCentroidDepth({required Object depth}) {
    return '중심 깊이 $depth km';
  }

  @override
  String get eventWphaseLabel => 'W위상';

  @override
  String get eventWphaseMisfit => '오차';

  @override
  String eventpanelBeachballLabel({
    required Object dip,
    required Object rake,
    required Object strike,
  }) {
    return '단층면해 NP1 $strike/$dip/$rake';
  }

  @override
  String get eventpanelCollapse => '이벤트 패널 접기';

  @override
  String eventpanelCopyPhases({
    required Object n,
    required Object p,
    required Object s,
  }) {
    return '${p}P/${s}S ($n개소)';
  }

  @override
  String eventpanelDepth({required Object depth}) {
    return '깊이 $depth';
  }

  @override
  String eventpanelDepthFixed({required Object depth}) {
    return '$depth (고정)';
  }

  @override
  String get eventpanelDepthFixedHint => '관측소가 진앙에서 너무 멀어 깊이를 분해할 수 없어 고정했습니다';

  @override
  String get eventpanelDepthFixedShort => '고정';

  @override
  String eventpanelDepthPhases({required Object depth}) {
    return '$depth (깊이 위상)';
  }

  @override
  String get eventpanelDepthPhasesHint => '원거리 관측소의 pP·sP 깊이 위상으로 구한 깊이입니다';

  @override
  String eventpanelDepthPhasesMeasuredHint({
    required Object count,
    required Object error,
  }) {
    return '원거리 관측소 $count개소의 pP·sP 깊이 위상으로 구한 깊이, ±$error km';
  }

  @override
  String get eventpanelDepthPhasesShort => '깊이 위상';

  @override
  String eventpanelDepthPrior({required Object depth}) {
    return '$depth (지역 과거 지진 깊이)';
  }

  @override
  String get eventpanelDepthPriorHint =>
      '관측소가 진앙에서 너무 멀어 도달 시간으로 깊이를 구할 수 없어, 이 지역 과거 지진 깊이의 중앙값을 사용했습니다(ISC 기본 깊이 방법)';

  @override
  String get eventpanelDepthPriorShort => '지역 과거 지진 깊이';

  @override
  String eventpanelDepthUser({required Object depth}) {
    return '$depth (수동 고정)';
  }

  @override
  String get eventpanelDepthUserHint => '깊이를 수동으로 고정했습니다';

  @override
  String get eventpanelDepthUserShort => '수동 고정';

  @override
  String get eventpanelDetails => '매개변수';

  @override
  String get eventpanelEmpty => '비어 있음';

  @override
  String get eventpanelExit => '이벤트 나가기';

  @override
  String get eventpanelExitTip => '현재 이벤트를 나가고 이전 채널로 복원합니다';

  @override
  String get eventpanelExpand => '이벤트 패널 펼치기';

  @override
  String get eventpanelExport => '내보내기';

  @override
  String get eventpanelMenu => '이벤트 메뉴';

  @override
  String get eventpanelNew => '새 이벤트';

  @override
  String get eventpanelNoMagnitudeYet => '규모 없음';

  @override
  String get eventpanelOpenSaved => '저장된 파일 열기…';

  @override
  String get eventpanelReference => '목록 참고값';

  @override
  String get eventpanelSave => '저장';

  @override
  String get eventpanelSaved => '저장됨';

  @override
  String get eventpanelSettings => '솔버';

  @override
  String get eventpanelTabArrivals => '도달 시각';

  @override
  String get eventpanelTabOverview => '개요';

  @override
  String get eventpanelTabPicks => '피킹';

  @override
  String get eventpanelTitle => '이벤트';

  @override
  String get eventpanelUnsaved => '저장 안 됨';

  @override
  String get eventsAssociateAll => '모두 연관';

  @override
  String get eventsAuto => '자동';

  @override
  String get eventsBusy => '작업 실행 중';

  @override
  String get eventsCatalog => '목록';

  @override
  String get eventsChipStale => '오래됨';

  @override
  String get eventsChipUnlocated => '미결정';

  @override
  String get eventsClear => '작업 공간 비우기';

  @override
  String get eventsColMethod => '방법';

  @override
  String get eventsColProbability => '확률';

  @override
  String get eventsDeleteUnassociated => '모든 미연관 피킹 삭제';

  @override
  String get eventsDetected => '감지됨';

  @override
  String get eventsDetectedNone =>
      '아직 감지된 지진이 없습니다. 파형을 조회하거나 가져온 뒤 자동 피킹을 탭하세요.';

  @override
  String get eventsFitAll => '전체 범위';

  @override
  String get eventsFocusWave => '이 이벤트로 파형 확대';

  @override
  String get eventsList => '이벤트';

  @override
  String eventsListSummary({required Object events}) {
    return '이벤트 $events개';
  }

  @override
  String get eventsMenu => '이벤트 목록 메뉴';

  @override
  String eventsMultiCount({required Object n}) {
    return '이벤트 $n개';
  }

  @override
  String get eventsNextEvent => '다음 이벤트';

  @override
  String eventsPicksTip({required Object picks, required Object stations}) {
    return '피킹 $picks개 · 관측소 $stations개소';
  }

  @override
  String get eventsPrevEvent => '이전 이벤트';

  @override
  String get eventsRemoveAll => '이벤트와 피킹 모두 삭제';

  @override
  String get eventsRemoveKeep => '이벤트만 삭제 (피킹은 미연관으로 유지)';

  @override
  String get eventsRowMenu => '이벤트 메뉴';

  @override
  String get eventsSaved => '저장됨';

  @override
  String get eventsSavedLoading => '이벤트 폴더 읽는 중…';

  @override
  String get eventsSavedNone => '저장된 이벤트가 아직 없습니다.';

  @override
  String eventsSavedPicks({required Object n}) {
    return '피킹 $n개';
  }

  @override
  String get eventsSavedRefresh => '이벤트 폴더 새로고침';

  @override
  String eventsUnassociated({required Object count}) {
    return '미연관 피킹 $count개';
  }

  @override
  String get eventsUnassociatedNone => '미연관 피킹 없음';

  @override
  String get fileAppend => '파일 추가';

  @override
  String get fileAppendTip =>
      '파형 파일(MiniSEED, SAC, SEG-Y, SU, JMA CSV, NIED CSV, TXT, CSV)을 추가로 가져와 현재 데이터에 병합합니다';

  @override
  String get fileEmptyHint =>
      'MiniSEED (.mseed/.seed), SAC (바이너리 및 ASCII), SEG-Y / SU, JMA 강진 CSV (UTF-8 / Shift-JIS), NIED K-NET/KiK-net CSV, ObsPy ASCII, CWA / GDMS TXT, CSV를 지원합니다. 여러 파일을 한 번에 선택하거나 다른 앱에서 끌어다 놓을 수 있습니다.';

  @override
  String get fileFitRange => '전체 범위';

  @override
  String get fileFitRangeTip => '가져온 파형의 전체 시간 범위로 돌아갑니다';

  @override
  String get fileImport => '파형 가져오기';

  @override
  String get fileImportTip =>
      '로컬 지진 파일(MiniSEED, SAC, SEG-Y, SU, JMA CSV, NIED CSV, TXT, CSV)을 열어 조회, 피킹, 진원 결정, 분석합니다';

  @override
  String fileLoadedSummary({required Object channels, required Object files}) {
    return '$files개 파일 · $channels채널';
  }

  @override
  String get fileReplace => '교체';

  @override
  String get fileReplaceTip => '현재 파형을 비우고 새 로컬 지진 파일을 엽니다';

  @override
  String get filesChoose => '파일 선택…';

  @override
  String filesPickerFailed({required Object error}) {
    return '파일 선택기를 열 수 없음: $error';
  }

  @override
  String filesReadFailed({required Object error, required Object name}) {
    return '$name을(를) 읽을 수 없음: $error';
  }

  @override
  String get filesReading => '파일 읽는 중…';

  @override
  String get filesSaveToDevice => '기기에 저장…';

  @override
  String filesSaved({required Object name}) {
    return '$name 저장됨';
  }

  @override
  String get filesShare => '파일 공유…';

  @override
  String filesShareFailed({required Object error}) {
    return '공유할 수 없음: $error';
  }

  @override
  String get filesShareImage => '이미지 공유…';

  @override
  String get filesShareLog => '로그 파일 공유…';

  @override
  String filterBandpassHz({required Object high, required Object low}) {
    return '대역 통과 $low–$high Hz';
  }

  @override
  String get filterCausalShort => '단방향';

  @override
  String filterHighpassHz({required Object low}) {
    return '고역 통과 $low Hz';
  }

  @override
  String filterLowpassHz({required Object high}) {
    return '저역 통과 $high Hz';
  }

  @override
  String get filterNone => '필터 없음';

  @override
  String filterOrderShort({required Object n}) {
    return 'O$n';
  }

  @override
  String get filterZeroPhaseShort => '양방향';

  @override
  String get gestureArm => 'P 또는 S를 탭한 다음 파형 탭';

  @override
  String get gestureArmDoes => '피킹 표시';

  @override
  String get gestureBox => '길게 누른 뒤 드래그';

  @override
  String get gestureBoxDoes => '드래그한 시간 범위 확대';

  @override
  String get gestureDoubleTapLabel => '행 레이블 두 번 탭';

  @override
  String get gestureDoubleTapLabelDoes => '헬리코더에 표시';

  @override
  String get gestureDragPick => '선택한 피킹 표시 드래그';

  @override
  String get gestureDragPickDoes => '도달 시각 이동';

  @override
  String get gestureHold => '한 손가락으로 누르고 있기';

  @override
  String get gestureHoldDoes => '십자선과 값이 손가락을 따라감';

  @override
  String get gestureLongPress => '움직이지 않고 길게 누르기';

  @override
  String get gestureLongPressDoes => '행, 피킹, 관측소의 메뉴 열기';

  @override
  String get gesturePan => '한 손가락으로 좌우로 드래그';

  @override
  String get gesturePanDoes => '시간 앞뒤로 이동';

  @override
  String get gesturePinch => '두 손가락으로 오므리거나 벌리기';

  @override
  String get gesturePinchDoes => '손가락 중심을 기준으로 시간 확대·축소';

  @override
  String get gestureScroll => '한 손가락으로 위아래로 드래그';

  @override
  String get gestureScrollDoes => '파형 행 스크롤';

  @override
  String get gestureTapLabel => '행 레이블 탭';

  @override
  String get gestureTapLabelDoes => '행 선택 또는 해제';

  @override
  String get gestureTapPick => '피킹 표시 탭';

  @override
  String get gestureTapPickDoes => '피킹을 선택하고 작업 막대 표시';

  @override
  String get gestureTapPlot => '파형 탭';

  @override
  String get gestureTapPlotDoes => '그 행만 선택하고 십자선을 그 시각에 유지';

  @override
  String get gestureTitle => '제스처 목록';

  @override
  String heliAnalyzeSelection({required Object time}) {
    return '$time 수동 모드에서 분석';
  }

  @override
  String get heliAtNow => '이미 최신 시각입니다';

  @override
  String get heliAxisMinutes => '분';

  @override
  String get heliBack => '범위의 1/4만큼 이전';

  @override
  String get heliChannel => '채널';

  @override
  String get heliChannelNone => '채널 선택';

  @override
  String get heliClickHint => '탭으로 시각 표시 · 두 번 탭하여 수동 모드에서 분석';

  @override
  String get heliFilter => '헬리코더 필터 (파형 패널과 별도)';

  @override
  String get heliFollow => '선택한 행 따라가기';

  @override
  String get heliFollowTip => '켜면 첫 번째로 선택된 파형 행의 채널을 따릅니다';

  @override
  String get heliForward => '범위의 1/4만큼 이후';

  @override
  String heliHeaderAmplitude({
    required Object clip,
    required Object half,
    required Object unit,
  }) {
    return '행당 진폭 ±$half $unit, ±$clip에서 제한됨';
  }

  @override
  String heliHeaderLine({required Object n}) {
    return '행당 $n분';
  }

  @override
  String heliHours({required Object n}) {
    return '$n시간';
  }

  @override
  String get heliLineLength => '행 길이';

  @override
  String heliMinutes({required Object n}) {
    return '$n분';
  }

  @override
  String heliNoData({required Object channel}) {
    return '이 구간에 $channel 데이터가 없습니다';
  }

  @override
  String get heliNow => '현재';

  @override
  String get heliNowTip => '현재로 돌아가기';

  @override
  String get heliSpan => '전체 범위';

  @override
  String get heliWaiting => '채널을 선택하세요.';

  @override
  String get historyAgo12h => '12시간 전';

  @override
  String get historyAgo15m => '15분 전';

  @override
  String get historyAgo1h => '1시간 전';

  @override
  String get historyAgo24h => '24시간 전';

  @override
  String get historyAgo30m => '30분 전';

  @override
  String get historyAgo3h => '3시간 전';

  @override
  String get historyDuration => '기간';

  @override
  String get historyEtaEstimating => '남은 시간 계산 중…';

  @override
  String historyEtaMinutes({required Object m, required Object s}) {
    return '약 $m분 $s초 남음';
  }

  @override
  String historyEtaSeconds({required Object s}) {
    return '약 $s초 남음';
  }

  @override
  String get historyEtaSoon => '곧 완료';

  @override
  String get historyFetch => '조회';

  @override
  String get historyFitRangeTip => '조회한 전체 이력 시간 범위로 돌아갑니다';

  @override
  String historyLoadedSummary({required Object channels}) {
    return '이력 · $channels채널';
  }

  @override
  String get historyLoading => 'FDSN에서 이력 파형 조회 중…';

  @override
  String get historyLoadingShort => '조회 중…';

  @override
  String get historyMapBoxSelect => '영역 선택';

  @override
  String get historyMapBoxTip => '지도에서 사각형을 드래그해 여러 관측소를 선택합니다';

  @override
  String get historyMapHintBox =>
      '사각형을 드래그해 안의 관측소를 선택하세요. 영역 선택을 다시 탭하면 지도를 이동합니다';

  @override
  String get historyMapHintClick => '관측소를 탭해 선택을 전환하거나 영역 선택을 탭한 뒤 드래그하세요';

  @override
  String get historyMapLegendSelected => '선택됨';

  @override
  String historyMapLegendVerified({required Object n}) {
    return '사용 가능 ($n)';
  }

  @override
  String get historyMapResetView => '대만';

  @override
  String get historyMapScanNone => '이 영역과 시간에 사용 가능한 파형이 없습니다';

  @override
  String get historyMapScanning => '스캔 중…';

  @override
  String historyMapSelectAvailable({required Object n}) {
    return '사용 가능 모두 선택 ($n)';
  }

  @override
  String get historyMapViewJapan => '일본';

  @override
  String get historyMapZoomInHint => '파형이 있는 관측소를 보려면 지역(예: 대만, 일본)으로 확대하세요';

  @override
  String get historyNoneLoaded => '조회된 이력 데이터가 없습니다';

  @override
  String get historyPickerList => '목록';

  @override
  String get historyPickerMap => '지도';

  @override
  String get historyPickerMode => '선택 모드';

  @override
  String get historyReasonEmpty => '구간 내 샘플 없음';

  @override
  String get historyReasonError => '오류';

  @override
  String historyReasonHttp({required Object status}) {
    return 'HTTP $status';
  }

  @override
  String get historyReasonNoChannels => '관측소 서비스에 사용 가능한 채널 없음';

  @override
  String get historyReasonNoData => '데이터 없음';

  @override
  String historyReasonNoDataStatus({required Object status}) {
    return '데이터 없음 (HTTP $status)';
  }

  @override
  String get historyReasonOk => '데이터 있음';

  @override
  String get historyReasonTimeout => '시간 초과';

  @override
  String get historyReasonTransport => '연결 실패';

  @override
  String historyReportFallback({required Object n}) {
    return '다른 소스에서 불러옴 $n개소';
  }

  @override
  String historyReportMissing({required Object n}) {
    return '데이터 없음 $n개소';
  }

  @override
  String get historyReportNone => '데이터 없음';

  @override
  String get historyReportTip => '관측소별로 시도한 소스와 실패 사유';

  @override
  String historyReportTitle({
    required Object loaded,
    required Object requested,
  }) {
    return '조회 결과 · $loaded/$requested개소 데이터 있음';
  }

  @override
  String historyReportVia({required Object source}) {
    return '$source에서 대신 불러옴';
  }

  @override
  String get historySpan10m => '10분';

  @override
  String get historySpan1h => '1시간';

  @override
  String get historySpan2h => '2시간';

  @override
  String get historySpan30m => '30분';

  @override
  String get historySpan5m => '5분';

  @override
  String get historySpan6h => '6시간';

  @override
  String get historyStageDiscovering => '관측소 및 채널 목록 조회 중…';

  @override
  String get historyStageFallback => '데이터가 없는 관측소를 다른 소스에서 시도 중…';

  @override
  String get historyStageResponses => '기기 응답 가져오는 중…';

  @override
  String get historyStartTime => '이력 시작 시각';

  @override
  String historyStationsBtn({required Object n}) {
    return '관측소 · $n';
  }

  @override
  String get historyStationsClear => '비우기';

  @override
  String get historyStationsEmpty => '일치하는 관측소가 없습니다';

  @override
  String get historyStationsNone => '관측소 선택';

  @override
  String get historyStationsRefresh => '관측소 목록 새로고침';

  @override
  String get historyStationsSearch => '소스, 관측소, 이름 검색…';

  @override
  String get historyStationsSelectAll => '모두 선택';

  @override
  String historyStationsSelectedSummary({
    required Object sources,
    required Object stations,
  }) {
    return '$sources개 소스에서 $stations개 관측소 선택됨';
  }

  @override
  String get historyTimeQuick => '빠른 이동';

  @override
  String get historyTimeStepNext => '구간을 앞으로 이동';

  @override
  String get historyTimeStepPrev => '구간을 뒤로 이동';

  @override
  String get inputKeyboardOnly => '단축키는 이 기기에 연결한 외장 키보드에서 사용합니다.';

  @override
  String get inspectorBuildTables => '3D 주시표 생성';

  @override
  String get inspectorCopied => '복사됨';

  @override
  String get inspectorCopySummary => '요약 복사';

  @override
  String get inspectorDepth => '깊이';

  @override
  String get inspectorDmin => 'DMIN (최단 거리)';

  @override
  String get inspectorErh => 'ERH (수평 오차)';

  @override
  String get inspectorErz => 'ERZ (깊이 오차)';

  @override
  String get inspectorGap => 'GAP (방위각 공백)';

  @override
  String get inspectorModel => '속도 모델';

  @override
  String get inspectorPhases => '위상';

  @override
  String get inspectorPickAuto => '자동';

  @override
  String get inspectorPickDelete => '피킹 삭제';

  @override
  String get inspectorQuality => '품질';

  @override
  String inspectorResultOrigin({
    required Object depth,
    required Object lat,
    required Object lon,
  }) {
    return '$lat N $lon E · 깊이 $depth';
  }

  @override
  String inspectorResultPicks({
    required Object picks,
    required Object stations,
  }) {
    return '피킹 $picks개 · 관측소 $stations개소';
  }

  @override
  String get inspectorRms => 'RMS 잔차';

  @override
  String get inspectorRunAuto => '자동 피킹';

  @override
  String get inspectorShowOnMap => '지도에서 보기';

  @override
  String get inspectorStationTerms => '관측소 보정';

  @override
  String get inspectorStations => '관측소';

  @override
  String get inspectorStepLocate => '진원 결정';

  @override
  String get inspectorStepMagnitude => '규모';

  @override
  String get inspectorStepPick => '피킹';

  @override
  String inspectorTablesFailed({required Object failed}) {
    return '$failed개 실패';
  }

  @override
  String get inspectorTablesNeeded => '주시표가 없어 1D 모델로 결정합니다';

  @override
  String inspectorTablesProgress({
    required Object ready,
    required Object requested,
  }) {
    return '주시표: $requested개소 중 $ready개소 준비됨';
  }

  @override
  String get inspectorUnreliableErrors => '신뢰할 수 없는 진원: 오차 미정';

  @override
  String get inspectorUnreliableRms => '신뢰할 수 없는 진원: RMS 너무 큼';

  @override
  String get inspectorVelocityModel => '속도 모델';

  @override
  String get intakeDeskRelease =>
      '놓아서 파형 파일을 불러오세요. 응답 파일은 이어서 임시 사용 또는 저장을 선택합니다';

  @override
  String intakeFailed({required Object error}) {
    return '파일을 받을 수 없음: $error';
  }

  @override
  String intakeFolderUnreadable({required Object name}) {
    return '끌어다 놓은 폴더 $name을(를) 읽을 수 없습니다. 안에 있는 파일을 끌어다 놓으세요';
  }

  @override
  String intakeTooMuch({required Object files, required Object megabytes}) {
    return '파일이 너무 많거나 커서 가져오지 않았습니다. 한 번에 최대 $files개, 총 $megabytes MB까지 가능합니다.';
  }

  @override
  String get jobAssociating => '피킹 연관 분석 중';

  @override
  String get jobCancel => '취소';

  @override
  String get jobCentroid => '중심 깊이 탐색 중';

  @override
  String jobChannels({required Object done, required Object total}) {
    return '$done / $total 채널';
  }

  @override
  String get jobDepthPhases => '깊이 위상 중합 중';

  @override
  String get jobFarPicking => '원거리 관측소 피킹 중';

  @override
  String get jobFarRepicking => '원거리 관측소 재피킹 중';

  @override
  String get jobGlobalAdding => '전 지구 관측소 추가 중';

  @override
  String get jobGlobalQuery => '전 지구 관측소 조회 중';

  @override
  String get jobGreens => '그린 함수';

  @override
  String get jobLoading => '파형 불러오는 중';

  @override
  String get jobLocating => '진원 결정 중';

  @override
  String get jobMagnitudes => '규모 계산 중';

  @override
  String get jobModel => '피커 모델 불러오는 중';

  @override
  String get jobPicking => '자동 피킹 중';

  @override
  String jobStations({required Object done, required Object total}) {
    return '$done / $total 관측소';
  }

  @override
  String get keysAssociate => '강조된 피킹을 현재 이벤트에 추가';

  @override
  String get keysBack => '이전 이력';

  @override
  String get keysClickToRecord => '클릭하여 새 단축키 녹화';

  @override
  String keysConflict({required Object action, required Object key}) {
    return '\"$key\"는 이미 \"$action\"에 지정되어 있습니다. 다른 키를 선택하세요.';
  }

  @override
  String get keysCustomised => '사용자 지정';

  @override
  String get keysDelete => '강조된 피킹 삭제';

  @override
  String get keysEscape => '메뉴/대화상자 닫기 → 드래그 취소 → P/S 해제 → 선택 비우기';

  @override
  String get keysFilter => '필터 켜기 / 끄기';

  @override
  String get keysGoto => '시각으로 이동';

  @override
  String get keysGroupGlobal => '전역';

  @override
  String get keysGroupHelicorder => '헬리코더';

  @override
  String get keysGroupWave => '파형 패널';

  @override
  String get keysHeliNow => '현재로 돌아가기';

  @override
  String get keysHeliScrollLeft => '1/4 범위 이전으로 스크롤';

  @override
  String get keysHeliScrollRight => '1/4 범위 이후로 스크롤';

  @override
  String get keysKindParticle => '선택한 행: 입자 운동';

  @override
  String get keysKindSpectra => '선택한 행: 스펙트럼';

  @override
  String get keysKindSpectrogram => '선택한 행: 스펙트로그램';

  @override
  String get keysKindWave => '선택한 행: 파형';

  @override
  String get keysLive => '실시간으로 돌아가기';

  @override
  String get keysNew => '새 빈 이벤트를 만들고 현재로 지정';

  @override
  String get keysPanLeft => '20% 이전으로 이동';

  @override
  String get keysPanRight => '20% 이후로 이동';

  @override
  String get keysPickP => '십자선 위치에 P 피킹';

  @override
  String get keysPickS => '십자선 위치에 S 피킹';

  @override
  String get keysPolarityDown => '강조된 피킹 극성: 하향 ▼';

  @override
  String get keysPolarityUnknown => '강조된 피킹 극성: 알 수 없음 ?';

  @override
  String get keysPolarityUp => '강조된 피킹 극성: 상향 ▲';

  @override
  String get keysRecordHint => '단축키 상자를 클릭해 새 키를 녹화하세요. 취소하려면 Esc를 누르세요.';

  @override
  String get keysRecording => '키를 누르세요…';

  @override
  String get keysRecordingTip => '새 키 조합을 누르거나 Esc를 눌러 취소하세요';

  @override
  String get keysRedo => '다시 실행';

  @override
  String get keysResetAll => '모든 기본값으로 재설정';

  @override
  String get keysResetOne => '기본값으로 재설정';

  @override
  String get keysSave => '이벤트 저장';

  @override
  String get keysSelectAll => '모든 행 선택';

  @override
  String get keysSelectDown => '다음 행 선택';

  @override
  String get keysSelectUp => '이전 행 선택';

  @override
  String get keysSettings => '설정';

  @override
  String get keysShortcuts => '단축키';

  @override
  String get keysUnassociate => '강조된 피킹을 이벤트에서 제외';

  @override
  String get keysUndo => '실행 취소 (피킹, 진원, 규모)';

  @override
  String get keysWeight => '강조된 피킹 가중치 0–4';

  @override
  String get keysZoomIn => '중심 기준 2배 확대';

  @override
  String get keysZoomOut => '중심 기준 2배 축소';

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
  String get liveAlertLabel => '지진 알림';

  @override
  String liveAlertMoreTip({required Object n}) {
    return '알림 $n개가 더 있습니다. 이 알림을 닫으면 다음 알림이 표시됩니다';
  }

  @override
  String get liveAlertReview => '검토';

  @override
  String get liveAlertReviewTip => '검토 창에서 이 이벤트 열기';

  @override
  String get liveEventsDetails => '상세';

  @override
  String get liveEventsFilter => '이벤트 출처';

  @override
  String liveEventsGroupError({required Object group, required Object text}) {
    return '$group: $text';
  }

  @override
  String get liveEventsGroupSaved => '저장됨';

  @override
  String get liveEventsNoneSelected => '목록에서 이벤트를 탭해 요약을 확인하세요';

  @override
  String get liveEventsReview => '검토';

  @override
  String get liveEventsReviewTip => '검토 창에서 이 이벤트 열기';

  @override
  String get liveEventsReviewed => '검토됨';

  @override
  String get liveEventsReviewedTip => '검토됨: 이 자동 이벤트가 검토 및 저장되었습니다';

  @override
  String get liveHealthClearTip => '다시 탭하여 모든 관측소 표시';

  @override
  String get liveHealthDanger => '오류';

  @override
  String liveHealthFilterTip({required Object state}) {
    return '다음 상태의 관측소만 표시: $state';
  }

  @override
  String get liveHealthLabel => '관측소 상태';

  @override
  String liveHealthLag({required Object s}) {
    return '지연 $s s';
  }

  @override
  String get liveHealthNone => '데이터 없음';

  @override
  String get liveHealthOk => '정상';

  @override
  String get liveHealthWarn => '저하';

  @override
  String get liveShellOpenReview => '검토 창 열기';

  @override
  String get liveShellOpenReviewTip =>
      '검토 창을 열어 이력 파형 조회나 파일 가져오기, 피킹, 진원 결정, 규모 계산을 수행합니다 (실시간 감시는 계속 실행됨)';

  @override
  String get liveShellRoleTip => '실시간 감시: 스트림, 자동 감시 및 알림. 편집은 검토 창에서 수행하세요';

  @override
  String get logAll => '전체';

  @override
  String get logAutoscroll => '자동 스크롤';

  @override
  String get logClear => '비우기';

  @override
  String get logCopied => '복사됨';

  @override
  String get logCopy => '복사';

  @override
  String get logEmpty => '메시지가 없습니다.';

  @override
  String logFailed({required Object error}) {
    return '로그를 가져올 수 없습니다: $error';
  }

  @override
  String get logHeader => '실행 로그';

  @override
  String get logHint => '줄을 길게 누르면 복사됩니다. 비밀번호와 토큰은 가려집니다.';

  @override
  String get logOpenFolder => '로그 폴더 열기';

  @override
  String get logSearch => '대상 또는 메시지 필터…';

  @override
  String get logShareNone => '아직 로그 파일이 없습니다';

  @override
  String get mapAutoHint => '탭하여 이 자동 이벤트 열기';

  @override
  String get mapBase => '배경 지도';

  @override
  String get mapBaseStandard => '표준';

  @override
  String get mapBaseStreets => '도로';

  @override
  String get mapBaseTerrain => '지형';

  @override
  String get mapCatalogHint => '탭하여 이 지진 불러오기';

  @override
  String get mapFitEvent => '이벤트';

  @override
  String get mapFitEventTip => '진원으로 이동합니다. 진원이 없으면 목록 참고 위치로 이동합니다';

  @override
  String get mapFitStations => '모든 관측소';

  @override
  String get mapFitStationsTip => '모든 관측소가 보이도록 확대/축소';

  @override
  String mapIntensityCaption({
    required Object end,
    required Object measured,
    required Object start,
    required Object total,
  }) {
    return '$start–$end · $measured/$total개소 측정됨';
  }

  @override
  String mapIntensityError({required Object error}) {
    return '진도를 읽을 수 없습니다: $error';
  }

  @override
  String mapIntensityProgress({required Object done, required Object total}) {
    return '관측소 읽는 중 $done/$total';
  }

  @override
  String get mapIntensityReading => '진도 읽는 중…';

  @override
  String get mapIntensityWindowTooLong => '구간이 30분을 초과합니다. 진도를 읽으려면 확대하세요';

  @override
  String get mapLegend => '범례';

  @override
  String get mapLegendAuto => '자동 이벤트: 확정, 진행 중';

  @override
  String get mapLegendAutoNewest => '최신 자동 이벤트';

  @override
  String mapLegendBelowScale({required Object step}) {
    return '$step 미만';
  }

  @override
  String get mapLegendCatalog => '목록';

  @override
  String get mapLegendCircleP => 'P파 도달 원';

  @override
  String get mapLegendCircleS => 'S파 도달 원';

  @override
  String get mapLegendErh => '수평 오차 (ERH)';

  @override
  String get mapLegendEvent => '현재 이벤트';

  @override
  String get mapLegendEvents => '이벤트';

  @override
  String get mapLegendReference => '목록 위치';

  @override
  String get mapLegendSize => '규모 (원 크기)';

  @override
  String get mapLegendSource => '현재 이벤트 출처';

  @override
  String get mapLegendStationHidden => '파형 행 없음';

  @override
  String get mapLegendStationMag => '규모 계산 사용';

  @override
  String get mapLegendStationShown => '파형 행 있음';

  @override
  String get mapLegendStationUsed => '진원 결정 사용';

  @override
  String get mapLegendStations => '관측소';

  @override
  String get mapLegendWorkspace => '다른 이벤트';

  @override
  String get mapMode => '지도 모드';

  @override
  String get mapModeIntensity => '진도';

  @override
  String get mapModeLocate => '진원';

  @override
  String get mapNoChannels => '채널 없음';

  @override
  String get mapNoEvent => '아직 진원 또는 목록 참고 위치가 없습니다';

  @override
  String get mapNoStations => '아직 관측소 위치가 없습니다';

  @override
  String get mapScale => '진도 계급';

  @override
  String get mapScaleCsis => '중국 CSIS';

  @override
  String get mapScaleCwa => '대만 CWA 2020';

  @override
  String get mapScaleCwaOld => 'CWA 2020 이전';

  @override
  String get mapScaleJma => '일본 JMA';

  @override
  String get mapScaleLpgm => '일본 LPGM';

  @override
  String get mapScaleMmi => 'USGS MMI';

  @override
  String get mapShareCopiedNotice => '1920×1080 진도 분포도 PNG를 클립보드에 복사했습니다.';

  @override
  String get mapShareHint =>
      '선택한 진도 계급으로 구간 내 각 관측소의 진도를 순수 Rust 헤드리스 벡터로 렌더링합니다.';

  @override
  String get mapShareIntensity => '진도 분포도 공유';

  @override
  String get mapShareIntensityEmpty => '이 구간에서 진도가 측정된 관측소가 없습니다';

  @override
  String get mapShareIntensityReading => '진도를 읽는 중입니다. 관측소가 측정되면 공유할 수 있습니다';

  @override
  String get mapShareIntensityTip => '표시된 진도 분포도를 1920×1080 이미지로 공유';

  @override
  String get mapShareRendering => '고해상도 진도 분포도 렌더링 중…';

  @override
  String get mapShareSavedNotice => '진도 분포도 이미지를 저장했습니다.';

  @override
  String get mapShareTitle => '진도 분포도 이미지 공유';

  @override
  String get mapShowCatalog => '목록';

  @override
  String get mapShowCircles => '진원 결정 원';

  @override
  String get mapShowLabels => '관측소 코드';

  @override
  String get mapStationAnomaly => '이상 (제외됨)';

  @override
  String get mapStationHint => '탭하여 수직 채널 추가/제거. 길게 눌러 더 보기';

  @override
  String get mapStationLocateUsed => '진원 결정 사용';

  @override
  String get mapStationMagUsed => '규모 계산 사용';

  @override
  String get mapStationUnused => '미사용';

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
    return '단일 성분 PGA $pga gal · PGV $pgv cm/s';
  }

  @override
  String mapTipSva({required Object value}) {
    return 'Sva $value cm/s';
  }

  @override
  String get mapWorkspaceCurrent => '현재 이벤트';

  @override
  String get mapWorkspaceHint => '탭하여 현재 이벤트로 전환';

  @override
  String get modeAnalyzeInManual => '수동 모드에서 재분석';

  @override
  String get modeAnalyzeWindowManual => '이 구간을 수동 모드에서 분석…';

  @override
  String get modeFile => '파일';

  @override
  String get modeHistory => '이력';

  @override
  String get modeManual => '수동';

  @override
  String get modeManualEmptyTitle => '수동 분석';

  @override
  String monitorAlertDepth({required Object km}) {
    return '깊이 $km km';
  }

  @override
  String monitorAlertTitle({required Object mag}) {
    return '$mag 자동 결정';
  }

  @override
  String get monitorControlTip => '자동 감시: 탭하여 상태 확인, 시작 또는 중지';

  @override
  String get monitorCycleMs => '주기 시간';

  @override
  String get monitorDelete => '자동 이벤트 삭제';

  @override
  String get monitorDeleteBody =>
      '이 자동 이벤트를 삭제할까요? 목록에서 제거되고 QuakeML XML 파일이 영구 삭제됩니다.';

  @override
  String get monitorDeleteConfirm => '삭제';

  @override
  String get monitorDeleteTitle => '자동 이벤트 삭제';

  @override
  String get monitorDepth => '깊이';

  @override
  String get monitorEventsToday => '오늘 이벤트';

  @override
  String get monitorInvalidInteger => '정수를 입력하세요';

  @override
  String get monitorInvalidNumber => '숫자를 입력하세요';

  @override
  String monitorInvalidRange({required Object max, required Object min}) {
    return '$min~$max 사이여야 합니다';
  }

  @override
  String monitorInvalidStation({required Object code}) {
    return '\"$code\"는 올바른 NET.STA 관측소 코드가 아닙니다';
  }

  @override
  String monitorInvalidWindowStep({required Object min}) {
    return '주기($min s)의 최소 2배 이상이어야 합니다';
  }

  @override
  String get monitorLabel => '자동 감시';

  @override
  String get monitorLag => '지연';

  @override
  String get monitorLastCycle => '최근 주기';

  @override
  String get monitorNone => '아직 자동 이벤트가 없습니다';

  @override
  String get monitorNoneHint => '상단 표시줄의 자동 감시에서 시작을 눌러 실시간 스트림으로 지진을 결정하세요.';

  @override
  String get monitorNotReported => '엔진이 아직 감시 상태를 보고하지 않았습니다';

  @override
  String get monitorOpenFolder => '자동 이벤트 폴더 열기';

  @override
  String get monitorOpenHint => '탭하여 현재 이벤트로 열기';

  @override
  String get monitorPicks10m => '피킹 (최근 10분)';

  @override
  String monitorPicksTip({required Object picks, required Object stations}) {
    return '피킹 $picks개 · 관측소 $stations개소';
  }

  @override
  String get monitorQuality => '결정 품질';

  @override
  String get monitorReplay => '재생 중';

  @override
  String get monitorReplayWindow => '재생 구간';

  @override
  String get monitorStart => '시작';

  @override
  String get monitorStateError => '오류';

  @override
  String get monitorStateNoData => '관측소 부족';

  @override
  String get monitorStateRunning => '실행 중';

  @override
  String get monitorStateStopped => '중지됨';

  @override
  String get monitorStations => '감시 관측소';

  @override
  String get monitorStatusFinal => '확정';

  @override
  String monitorStatusOpen({required Object revision}) {
    return '진행 중 r$revision';
  }

  @override
  String get monitorStatusWithdrawn => '철회됨';

  @override
  String get monitorStop => '중지';

  @override
  String get monitorToastClose => '닫기';

  @override
  String get monitorUnread => '마지막 확인 이후 변경됨';

  @override
  String get notifyGone => '자동 이벤트에 이 지진이 더 이상 없습니다. 삭제되었거나 보관 기간이 지났을 수 있습니다.';

  @override
  String get notifyNoAnswer => '엔진이 응답하지 않습니다. 잠시 후 자동 이벤트 목록에서 열어 보세요.';

  @override
  String get notifyOpenFailed => '이 지진을 열 수 없습니다';

  @override
  String get panelChannels => '관측소';

  @override
  String panelCloseNamed({required Object name}) {
    return '$name 패널 닫기';
  }

  @override
  String get panelCollapse => '패널 접기';

  @override
  String get panelExpand => '패널 펼치기';

  @override
  String get panelHelicorder => '헬리코더';

  @override
  String get panelLog => '로그';

  @override
  String get panelMap => '지도';

  @override
  String panelOpenNamed({required Object name}) {
    return '$name 패널 열기';
  }

  @override
  String get panelResize => '드래그하여 패널 너비 조절';

  @override
  String get panelTapToClose => '탭하여 패널 닫기';

  @override
  String get pickAssociate => '현재 이벤트에 추가';

  @override
  String pickEvent({required Object number}) {
    return '이벤트 #$number';
  }

  @override
  String pickSwitchEvent({required Object number}) {
    return '이벤트 #$number로 전환';
  }

  @override
  String pickTip({
    required Object method,
    required Object owner,
    required Object probability,
  }) {
    return '$owner · $method · 확률 $probability';
  }

  @override
  String get pickUnassociate => '이벤트에서 제외';

  @override
  String get pickUnassociated => '미연관';

  @override
  String get pickbarDeselect => '선택 해제';

  @override
  String get pickbarDragHint => '선택한 표시를 드래그하여 도달 시각을 옮길 수 있습니다';

  @override
  String pickbarEarlier({required Object step}) {
    return '$step초 앞당기기';
  }

  @override
  String pickbarLater({required Object step}) {
    return '$step초 늦추기';
  }

  @override
  String get pickbarSelectHint => '파형의 피킹 표시를 탭하면 수정할 수 있습니다';

  @override
  String pickbarSelected({
    required Object phase,
    required Object station,
    required Object time,
  }) {
    return '$station의 $phase 피킹 선택됨, $time';
  }

  @override
  String get pickbarTitle => '피킹 작업';

  @override
  String pickbarWeightValue({required Object n}) {
    return '가중치 $n';
  }

  @override
  String get qcReasonBaselineDrift => '장기 기준선 드리프트';

  @override
  String get qcReasonClipped => '레일 클리핑';

  @override
  String get qcReasonDeadChannel => '무신호 / 평탄 채널';

  @override
  String get qcReasonTeleseismic => '원거리 지진의 장주기파 (기기 정상)';

  @override
  String get responsesClear => '비우기';

  @override
  String get responsesClearConfirm => '비우기 확인';

  @override
  String get responsesDeleteEpoch => '기간 삭제';

  @override
  String get responsesDropHint => '응답 파일 또는 폴더를 끌어다 놓아 가져오기 (중복 기간은 덮어씀)';

  @override
  String get responsesEpochOpen => '현재';

  @override
  String get responsesImport => '파일 가져오기';

  @override
  String get responsesImportFolder => '폴더 가져오기';

  @override
  String responsesImportResult({
    required Object added,
    required Object files,
    required Object replaced,
  }) {
    return '가져옴: $files개 파일 · +$added 추가 · $replaced 덮어씀';
  }

  @override
  String responsesInventoryBadge({
    required Object epochs,
    required Object stations,
  }) {
    return '응답: $stations개소 · $epochs개 기간';
  }

  @override
  String responsesLastImport({
    required Object added,
    required Object files,
    required Object replaced,
  }) {
    return '최근 가져오기: $files개 파일 · +$added 추가 · $replaced 덮어씀';
  }

  @override
  String get responsesSearchEmpty => '일치하는 응답 기간이 없습니다';

  @override
  String get responsesSearchPlaceholder => '네트워크, 관측소, 채널 또는 출처 검색…';

  @override
  String get responsesSectionHint =>
      'SEED RESP, SeisComP XML, StationXML을 가져옵니다. 중복 (채널, 시작 시각) 기간은 자동으로 덮어씁니다.';

  @override
  String get responsesSectionTitle => '기기 응답 라이브러리';

  @override
  String responsesSummaryCounts({
    required Object channels,
    required Object epochs,
    required Object stations,
  }) {
    return '$stations개소 · $channels채널 · $epochs개 기간';
  }

  @override
  String get responsesTemporaryBadge => '임시';

  @override
  String responsesTemporaryCounts({required Object epochs}) {
    return '임시 기간 +$epochs';
  }

  @override
  String get responsesTemporaryRemove => '제거';

  @override
  String get responsesTemporaryRemoveAll => '모두 제거';

  @override
  String get responsesTemporaryResponse => '임시 응답';

  @override
  String get responsesTemporarySave => '저장';

  @override
  String get responsesTemporarySaveAll => '모두 저장';

  @override
  String get responsesTemporaryTitle => '현재 세션에서만 사용 (QuakeNeko 종료 시 제거됨)';

  @override
  String responsesUseFiles({required Object count, required Object names}) {
    return '응답 파일 $count개: $names';
  }

  @override
  String get responsesUseSaved => '응답 라이브러리에 저장';

  @override
  String get responsesUseSavedHint => '계속 사용됩니다. 설정 › 기기 응답에서 관리할 수 있습니다.';

  @override
  String get responsesUseTemporary => '이번만 임시 사용';

  @override
  String get responsesUseTemporaryHint =>
      'QuakeNeko를 종료할 때까지만 사용됩니다. 자동으로 제거되며 라이브러리에 기록되지 않습니다.';

  @override
  String get responsesUseTitle => '이 응답 파일을 어떻게 사용할까요?';

  @override
  String get reviewInspectorNoOrigin => '아직 진원이 결정되지 않았습니다';

  @override
  String get reviewInspectorSummary => '요약';

  @override
  String get reviewShellByDistance => '진앙 거리순';

  @override
  String get reviewShellDataTab => '데이터';

  @override
  String get reviewShellEmptyHint =>
      '왼쪽 데이터 탭에서 이력 파형을 조회하거나 MiniSEED, SAC, SEG-Y, TXT, CSV 파일을 가져오거나 끌어다 놓으세요.';

  @override
  String get reviewShellRole => '검토';

  @override
  String get reviewShellRoleReference =>
      '참고용 목록 규모입니다. 이 검토 창에는 아직 계산된 규모가 없습니다';

  @override
  String get reviewShellRoleTip =>
      '검토 창: 이벤트 데이터를 불러와 피킹, 진원 결정, 규모 계산, 저장을 수행합니다';

  @override
  String reviewShellScopeAuto({required Object id}) {
    return '자동 이벤트 $id';
  }

  @override
  String reviewShellScopeCatalog({required Object id}) {
    return '목록 지진 $id';
  }

  @override
  String get reviewShellScopeFailed => '조회 실패';

  @override
  String reviewShellScopeLoading({
    required Object done,
    required Object percent,
    required Object total,
  }) {
    return '조회 중 $done / $total · $percent%';
  }

  @override
  String get reviewShellScopeNone => '데이터 없음';

  @override
  String get reviewShellScopeQuery => '이력 조회';

  @override
  String reviewShellScopeSaved({required Object id}) {
    return '저장된 이벤트 $id';
  }

  @override
  String get reviewShellScopeTip => '이 검토 창에 불러온 항목. 탭하여 데이터 탭에서 조회하거나 가져오기';

  @override
  String get reviewDeskClose => '검토 창 닫기';

  @override
  String reviewDeskFailed({required Object error}) {
    return '엔진이 거부했습니다: $error';
  }

  @override
  String get reviewDeskFailedTitle => '검토 창을 사용할 수 없음';

  @override
  String get reviewDeskMapHint => '관측소를 탭하여 선택하고 다시 탭하면 해제됩니다';

  @override
  String get reviewDeskOpening => '검토 창을 여는 중…';

  @override
  String get reviewDeskProbeFailed => '응답한 데이터 소스가 없습니다. 연결을 확인하고 다시 시도하세요.';

  @override
  String get reviewDeskUnsavedClose => '검토 창을 닫으면 이 변경 사항이 사라집니다.';

  @override
  String get reviewDeskWindowAtNow => '시간 창이 이미 현재까지입니다';

  @override
  String get settingsAboutCommit => '커밋';

  @override
  String get settingsAboutData => '데이터, 모델, 글꼴';

  @override
  String get settingsAboutDataHint =>
      'QuakeNeko가 사용하는 자료와 각각의 이용 조건입니다. 누르면 출처를 엽니다.';

  @override
  String get settingsAboutEngine => '엔진';

  @override
  String get settingsAboutFonts => '보고서 이미지 글꼴';

  @override
  String get settingsAboutLicense =>
      'GNU Affero 일반 공중 사용 허가서 버전 3(AGPL-3.0-only)으로 배포되는 자유 소프트웨어입니다.';

  @override
  String get settingsAboutLicenseText => '라이선스 전문';

  @override
  String get settingsAboutLicenseTitle => '라이선스';

  @override
  String settingsAboutLinkFailed({required Object error}) {
    return '링크를 열 수 없습니다: $error';
  }

  @override
  String get settingsAboutMaps => '지도';

  @override
  String get settingsAboutPackages => '패키지 라이선스';

  @override
  String get settingsAboutPicking => '자동 결정과 깊이';

  @override
  String get settingsAboutSource => '소스 코드';

  @override
  String get settingsAboutVelocity => '속도 모델과 주시표';

  @override
  String get settingsBackgroundRun => '백그라운드 실행';

  @override
  String get settingsBackgroundRunLabel => '창을 닫을 때 트레이로 최소화';

  @override
  String get settingsBackgroundRunTip =>
      '메인 창을 닫아도 지진 감시를 백그라운드에서 계속 실행합니다. 트레이 아이콘에서 다시 열거나 종료할 수 있습니다.';

  @override
  String get settingsBackupNothingTicked => '먼저 항목을 하나 이상 선택하세요';

  @override
  String settingsBackupShared({required Object name, required Object size}) {
    return '$name 내보냄($size)';
  }

  @override
  String get settingsCatAbout => '정보';

  @override
  String get settingsCatBackup => '백업';

  @override
  String get settingsCatDiscord => 'Discord 알림';

  @override
  String get settingsCatDisplay => '표시';

  @override
  String get settingsCatGeneral => '일반';

  @override
  String get settingsCatMonitor => '자동 감시';

  @override
  String get settingsCatSources => '데이터 소스';

  @override
  String get settingsCatTime => '시간 및 네트워크';

  @override
  String get settingsDensity => '밀도';

  @override
  String get settingsDensityCompact => '조밀';

  @override
  String get settingsDensitySpacious => '넓음';

  @override
  String get settingsDensityStandard => '표준';

  @override
  String get settingsDensityTip =>
      '글자, 버튼, 목록 행, 파형 레이블 크기입니다. 조밀은 가장 많은 정보를 표시하고, 표준은 탭하기 쉬우며, 넓음은 태블릿이나 발표에 적합합니다';

  @override
  String get settingsEventFolder => '이벤트 폴더';

  @override
  String get settingsHardwareAcceleration => '하드웨어 가속';

  @override
  String get settingsHardwareAccelerationLabel => 'GPU 하드웨어 가속 사용';

  @override
  String get settingsHardwareAccelerationRestart =>
      '변경 사항을 완전히 적용하려면 다시 시작해야 합니다';

  @override
  String get settingsHardwareAccelerationTip =>
      '파형, 스펙트로그램, 지도 렌더링에 GPU를 사용합니다(기본값: 켜짐). 드라이버 오류나 화면 깨짐이 발생하면 끄세요.';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsLanguageSystem => '시스템 설정 따르기';

  @override
  String get settingsLogFolder => '로그 폴더';

  @override
  String get settingsLogRotationHint =>
      '매일 또는 10 MB마다 새 파일로 바꾸며 최근 7일간(최대 30개 파일) 보관합니다';

  @override
  String get settingsMonitor => '자동 감시';

  @override
  String get settingsMonitorAdvanced => '고급';

  @override
  String get settingsMonitorAutostart => '앱 시작 시 자동 실행';

  @override
  String get settingsMonitorExclude => '제외할 관측소';

  @override
  String get settingsMonitorExcludeHint =>
      '쉼표로 구분한 NET.STA 코드 (예: TW.NACB, IU.TATO)';

  @override
  String get settingsMonitorPopup => '자동 결정 시 시스템 알림 보내기';

  @override
  String get settingsMonitorPopupTip =>
      '새 지진이 알림 기준에 도달하면 시스템 알림을 보내 앱 밖에서도 볼 수 있습니다. 시스템이 먼저 권한을 묻습니다.';

  @override
  String get settingsMonitorSound => '알림음';

  @override
  String get settingsMonitorSoundTest => '테스트';

  @override
  String get settingsMonitorStep => '주기 (s)';

  @override
  String get settingsMonitorThreshold => '알림 기준';

  @override
  String get settingsMonitorThresholdTip => '규모가 이 값에 도달하면 알림 (ML 우선)';

  @override
  String get settingsMonitorWindow => '연관 창 (s)';

  @override
  String get settingsNotificationsAllow => '알림 허용';

  @override
  String get settingsNotificationsDenied =>
      '시스템에서 QuakeNeko의 알림을 허용하지 않고 있습니다. 여기에서 허용하거나, 이전에 거부했다면 시스템 설정에서 켜 주세요.';

  @override
  String get settingsNtp => 'NTP 서버';

  @override
  String get settingsNtpBuiltin => '내장 (time.exptech.com.tw)';

  @override
  String settingsNtpInUse({required Object server}) {
    return '사용 중: $server';
  }

  @override
  String get settingsNtpInvalid => '잘못된 서버 이름';

  @override
  String get settingsNtpSet => '설정';

  @override
  String settingsNtpSynced({required Object ms}) {
    return '동기화됨, 오프셋 $ms ms';
  }

  @override
  String get settingsNtpUnsynced => '동기화되지 않음';

  @override
  String get settingsPaletteGrayscale => '그레이스케일';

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
  String get settingsResponsesTab => '기기 응답';

  @override
  String get settingsSpectroPalette => '스펙트로그램 색상표';

  @override
  String get settingsSpectroPaletteTip => '모든 스펙트로그램 행과 dB 색상 막대에 즉시 반영됩니다';

  @override
  String get settingsStartupSpan => '기본 시작 시간 범위';

  @override
  String get settingsStartupSpanTip =>
      'QuakeNeko 시작 시 사용하는 실시간 파형 창 길이 (기본값: 10분)';

  @override
  String get settingsTheme => '테마';

  @override
  String get settingsThemeDark => '다크';

  @override
  String get settingsThemeLight => '라이트';

  @override
  String get settingsThemeSystem => '시스템';

  @override
  String get settingsTimezone => '시간대';

  @override
  String get settingsTimezoneTaipei => 'UTC+8 (타이베이)';

  @override
  String get settingsTimezoneUtc => 'UTC';

  @override
  String get shareButton => '진원 이미지 공유…';

  @override
  String get shareButtonShort => '공유';

  @override
  String get shareCopied => '복사됨';

  @override
  String get shareCopiedNotice => '1920×1080 진원 보고서 PNG를 클립보드에 복사했습니다.';

  @override
  String get shareCopy => '이미지 복사';

  @override
  String get shareCopyFailed => '이미지를 복사하지 못했습니다.';

  @override
  String get shareCopyUnsupported =>
      '여기서는 이미지 클립보드 복사를 사용할 수 없습니다. PNG 저장…을 사용하세요.';

  @override
  String get shareHint => '배경 지도, ERH 원, CMT, 파형을 순수 Rust 헤드리스 벡터로 렌더링합니다.';

  @override
  String get shareLocateFirst => '이미지를 공유하기 전에 먼저 진원을 결정하세요';

  @override
  String get shareRendering => '고해상도 진원 보고서 렌더링 중…';

  @override
  String get shareSave => 'PNG 저장…';

  @override
  String get shareSavedNotice => '진원 보고서 이미지를 저장했습니다.';

  @override
  String get shareTheme => '이미지 테마';

  @override
  String get shareThemeDark => '다크';

  @override
  String get shareThemeLight => '라이트';

  @override
  String get shareTitle => '진원 보고서 이미지 공유';

  @override
  String get sourceConnected => '연결됨';

  @override
  String get sourceConnecting => '연결 중…';

  @override
  String get sourceDisconnected => '연결 해제됨';

  @override
  String sourceError({required Object detail}) {
    return '오류: $detail';
  }

  @override
  String get sourceReconnecting => '다시 연결 중…';

  @override
  String get sourceStarting => '시작 중…';

  @override
  String get sourcesAdd => '소스 추가';

  @override
  String get sourcesAddTitle => '데이터 소스 추가';

  @override
  String get sourcesApply => '적용 및 연결';

  @override
  String get sourcesAutoConnect => '시작 시 자동 연결';

  @override
  String get sourcesAutoConnectHint => '끄면 앱 시작 시 이 소스에 자동으로 연결하지 않습니다';

  @override
  String get sourcesBrowseGlobal => '서버 관측소 찾아보기';

  @override
  String get sourcesBrowserApply => '구독 적용';

  @override
  String get sourcesBrowserAvailable => '사용 가능';

  @override
  String sourcesBrowserChannelCount({required Object n}) {
    return '$n채널';
  }

  @override
  String get sourcesBrowserEmpty => '연결된 SeedLink 서버 관측소가 없습니다.';

  @override
  String get sourcesBrowserFilterAll => '전체';

  @override
  String get sourcesBrowserFilterUnsubscribed => '미구독';

  @override
  String get sourcesBrowserFocusWorld => '세계';

  @override
  String get sourcesBrowserLoading => '서버 관측소 목록 불러오는 중…';

  @override
  String sourcesBrowserMapHint({required Object n}) {
    return '지도에 $n개 표시됨 · 탭하여 전환, 영역 선택을 탭한 뒤 드래그로 여러 개 선택';
  }

  @override
  String get sourcesBrowserSearchHint => '코드, 네트워크 또는 관측소 이름 검색…';

  @override
  String sourcesBrowserSelectedCount({required Object n}) {
    return '$n개 구독됨';
  }

  @override
  String get sourcesBrowserSubscribed => '구독됨';

  @override
  String sourcesBrowserSummary({
    required Object nets,
    required Object stations,
  }) {
    return '관측소 $stations개소 · 네트워크 $nets개';
  }

  @override
  String get sourcesBrowserTitle => '서버 관측소 찾아보기';

  @override
  String sourcesBrowserTruncated({required Object n}) {
    return '$n개 관측소가 추가로 숨겨져 있습니다. 검색어를 좁히거나 지도 보기로 전환하세요.';
  }

  @override
  String get sourcesBuiltin => '기본';

  @override
  String sourcesChannelCount({required Object n}) {
    return '$n채널';
  }

  @override
  String get sourcesConnectAll => '모두 연결';

  @override
  String get sourcesDelete => '소스 삭제';

  @override
  String get sourcesDisable => '소스 비활성화';

  @override
  String get sourcesDisconnectAll => '모두 연결 해제';

  @override
  String get sourcesDisconnectOne => '연결 해제';

  @override
  String get sourcesDragHandle => '드래그해 순서 변경';

  @override
  String get sourcesDragPriorityHint => '드래그해 FDSN 우선순위 지정';

  @override
  String get sourcesEditTitle => '데이터 소스 편집';

  @override
  String get sourcesEnable => '소스 활성화';

  @override
  String get sourcesEnabled => '이 소스 활성화';

  @override
  String sourcesEnabledCount({required Object n}) {
    return '소스 $n개 활성화됨';
  }

  @override
  String get sourcesEnabledHint => '끄면 지금 연결하지 않고 설정만 저장합니다';

  @override
  String get sourcesEndpointFdsn => 'FDSN 기본 URL (/fdsnws 제외)';

  @override
  String get sourcesEndpointHost => '서버 주소 (host:port)';

  @override
  String get sourcesFilter => '채널 필터 (선택 사항)';

  @override
  String get sourcesFilterHint =>
      '쉼표로 구분한 NSLC 와일드카드(*, ?), 예: TW.*.*.BH?, IU.TATO.00.BH?. 비워 두면 자동 탐색합니다.';

  @override
  String get sourcesIntro =>
      'SeedLink, FDSN, Winston, Earthworm 소스를 동시에 여러 개 활성화할 수 있습니다.';

  @override
  String get sourcesManage => '데이터 소스 관리…';

  @override
  String get sourcesName => '이름';

  @override
  String get sourcesNamePlaceholder => 'GEOFON / 로컬 SeedLink';

  @override
  String get sourcesNoMatch => '검색과 일치하는 관측소가 없습니다.';

  @override
  String get sourcesNoStations => '아직 관측소가 없습니다. 소스에 연결하거나 관측소를 새로고침하세요.';

  @override
  String get sourcesNoneEnabled => '활성화된 소스가 없습니다';

  @override
  String get sourcesPairedFdsn => '연동 FDSN URL (선택 사항, 관측소 메타데이터 및 백필용)';

  @override
  String get sourcesPollSecs => '실시간 폴링 간격 (초)';

  @override
  String get sourcesPresets => '공개 / 로컬 프리셋 빠른 추가';

  @override
  String get sourcesProtoEarthworm => 'Earthworm WaveServerV';

  @override
  String get sourcesProtoFdsn => 'FDSN Web Services';

  @override
  String get sourcesProtoSeedlink => 'SeedLink v3/v4';

  @override
  String get sourcesProtoWinston => 'Winston Wave Server (WWS)';

  @override
  String get sourcesProtocol => '프로토콜';

  @override
  String get sourcesRefreshFdsn => 'FDSN 강제 새로고침';

  @override
  String get sourcesRefreshFdsnDone => '캐시를 비우고 이 소스의 FDSN 메타데이터와 백필을 새로고침했습니다';

  @override
  String get sourcesRefreshingFdsn => '새로고침 중…';

  @override
  String get sourcesSaveItem => '소스 저장';

  @override
  String get sourcesSearchHint => '관측소, 이름, 채널 검색';

  @override
  String get sourcesSectionDisabled => '비활성화됨';

  @override
  String get sourcesSectionEnabled => '활성화됨';

  @override
  String get sourcesServerMatches => '서버 스트림';

  @override
  String get sourcesShowChannel => '파형에 표시';

  @override
  String get sourcesSubscribeStation => '구독';

  @override
  String sourcesSubscribedOfTotal({
    required Object channels,
    required Object stations,
    required Object total,
  }) {
    return '$stations/$total개소 · $channels채널 구독됨';
  }

  @override
  String sourcesSubscribedSummary({
    required Object channels,
    required Object stations,
  }) {
    return '$stations개소 · $channels채널 구독됨';
  }

  @override
  String get sourcesTest => '연결 테스트';

  @override
  String get sourcesTesting => '테스트 중…';

  @override
  String get sourcesTransportHint =>
      'SeedLink와 FDSN을 개별적으로 전환할 수 있습니다 (둘 다 끌 수 없음. − 버튼으로 소스를 비활성화하세요)';

  @override
  String get stationAddThree => '3성분 추가';

  @override
  String get stationAddVertical => '수직 성분 추가';

  @override
  String stationOpenAnalysisBand({required Object band}) {
    return '지반운동 및 진도 분석 ($band)';
  }

  @override
  String get stationRemoveAll => '파형에서 숨기기';

  @override
  String get stationRemoveImported => '작업 공간에서 관측소 제거';

  @override
  String stationRemoveImportedBand({required Object band}) {
    return '작업 공간에서 $band 제거';
  }

  @override
  String get stationShowHelicorder => '헬리코더에서 보기';

  @override
  String get stationShowMap => '지도에서 보기';

  @override
  String get stationUnsubscribe => '관측소 구독 해제';

  @override
  String stationUnsubscribeBand({required Object band}) {
    return '$band 구독 해제';
  }

  @override
  String get statusCounts => 'counts';

  @override
  String statusLatency({required Object t}) {
    return '지연 $t';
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
  String get statusProblemsTip => '엔진 문제 발생. 탭하여 로그 열기';

  @override
  String statusSMinusP({required Object km, required Object s}) {
    return 'S−P $s s ≈ $km km';
  }

  @override
  String get tables3dAuto => '주시표 자동 생성';

  @override
  String tables3dAutoHint({required Object n}) {
    return '피킹이 있는 관측소의 3D 주시표를 하나씩, 앱을 닫을 때까지 최대 $n개소 생성합니다. 개소당 컴퓨터에서 약 6~25초, 휴대전화에서는 더 오래 걸릴 수 있습니다. 그동안 기기가 뜨거워지고 메모리를 300 MB 이상 더 사용합니다. 완성된 관측소는 각각 약 8 MB의 메모리와 저장 공간을 차지합니다. 주시표가 완성되기 전에 결정한 진원은 자동으로 재결정되지 않으니 ‘재결정’을 탭하세요.';
  }

  @override
  String get topGoto => '시각으로 이동';

  @override
  String get topGotoApply => '이동';

  @override
  String get topGotoEnd => '끝';

  @override
  String get topGotoFuture => '미래 시각은 선택할 수 없습니다';

  @override
  String get topGotoInvalid =>
      '인식할 수 없는 시각입니다. 2026-11-10 03:43, 03:43:20, -10m 또는 now를 입력해 보세요.';

  @override
  String get topGotoMid => '중간';

  @override
  String get topGotoOutOfRange => '불러온 데이터 범위를 벗어났습니다';

  @override
  String get topGotoRange => '불러온 데이터 범위';

  @override
  String get topGotoSnap => '가장자리로 맞추기';

  @override
  String get topGotoStart => '시작';

  @override
  String get topGotoTime => '시각';

  @override
  String topProblems({required Object n}) {
    return '읽지 않은 문제 $n개. 탭하여 로그 열기';
  }

  @override
  String get topShortcuts => '단축키';

  @override
  String get touchBoxZoomHint => '파형을 길게 누른 뒤 드래그하면 그 시간 범위를 확대합니다';

  @override
  String get touchMenuHint => '길게 눌러 메뉴 열기';

  @override
  String get touchReadoutHint => '파형을 누르고 있으면 그 시각의 값을 볼 수 있습니다';

  @override
  String get updateCheck => '업데이트 확인';

  @override
  String get updateChecking => '확인 중…';

  @override
  String get updateDownloading => '다운로드 중…';

  @override
  String updateDownloadingPct({required Object pct}) {
    return '다운로드 중 $pct%';
  }

  @override
  String updateFailed({required Object detail}) {
    return '업데이트 확인 실패: $detail';
  }

  @override
  String updateReadyTip({required Object version}) {
    return 'QuakeNeko $version 다운로드 완료. 클릭하여 지금 다시 시작하고 설치하거나 다음 실행 시 자동 설치됩니다.';
  }

  @override
  String updateRestartButton({required Object version}) {
    return '다시 시작하여 업데이트 ($version)';
  }

  @override
  String updateStagedNote({required Object version}) {
    return '$version 다운로드됨 — 다음 실행 시 자동 설치됩니다.';
  }

  @override
  String get updateUpToDate => '최신 버전입니다.';

  @override
  String get velocityModelAk135 => 'AK135';

  @override
  String get velocityModelAk135DepthPhases => 'AK135 깊이 위상';

  @override
  String get velocityModelIasp91 => 'IASP91';

  @override
  String get velocityModelJma2001 => 'JMA2001';

  @override
  String get velocityModelJma2020a => 'JMA2020A 도호쿠 해역';

  @override
  String get velocityModelJma2020b => 'JMA2020B 도호쿠 외연융기대';

  @override
  String get velocityModelJma2020c => 'JMA2020C 난카이 해곡';

  @override
  String get velocityModelNcsChamoli => 'NCS 차몰리';

  @override
  String get velocityModelNcsDelhi => 'NCS 델리';

  @override
  String get velocityModelNcsIndia => 'NCS 인도';

  @override
  String get velocityModelNeicCia => 'NEIC 중부 아펜니노';

  @override
  String get velocityModelNeicCus => 'NEIC 미국 중부';

  @override
  String get velocityModelNeicOgs => 'NEIC 오클라호마';

  @override
  String get velocityModelNeicWus => 'NEIC 미국 서부';

  @override
  String get velocityModelScsnHk => 'SCSN Hadley–Kanamori';

  @override
  String get velocityModelSwarmDefault => 'Swarm 기본값';

  @override
  String get velocityModelTaiwan1d => '대만 1D';

  @override
  String get velocityModelTaiwanH141d => '대만 H14 1D';

  @override
  String get velocityModelTwPsH14 => 'TW-PS-H14 3D';

  @override
  String get waveAllChannels => '모든 채널';

  @override
  String get waveAllChannelsEmpty => '불러온 관측소 채널이 없습니다';

  @override
  String get waveAllChannelsOnlyZ => '수직 Z';

  @override
  String get waveAxisFrequency => '주파수 (Hz)';

  @override
  String get waveBack => '이전 구간';

  @override
  String get waveBackEmpty => '이전 구간 없음';

  @override
  String get waveBackToLiveTip => '실시간으로 돌아가기';

  @override
  String get waveChannelActionHeli => '헬리코더';

  @override
  String get waveChannelActionMap => '지도';

  @override
  String get waveChannelDetailsMenu => '채널 상세…';

  @override
  String get waveChannelPresetsTip => '표시할 채널 조합 전환 또는 모두 비우기';

  @override
  String get waveChannelSettingsCustomized => '사용자 지정';

  @override
  String get waveChannelSettingsMenu => '채널 설정…';

  @override
  String get waveChannelSettingsReset => '재설정';

  @override
  String waveChannelSettingsTip({required Object channel}) {
    return '$channel 채널 설정 열기 (보기, 창 크기 및 dB 범위)';
  }

  @override
  String get waveChannelsNone => '없음';

  @override
  String waveChannelsShown({required Object n}) {
    return '채널 ($n)';
  }

  @override
  String get waveDeletePick => '피킹 삭제';

  @override
  String get waveFilter => '필터';

  @override
  String get waveFilterApply => '적용';

  @override
  String get waveFilterBadFilterOrder => '차수는 1~20 사이의 정수여야 합니다';

  @override
  String get waveFilterBadNumber => '0보다 큰 숫자를 입력하세요';

  @override
  String get waveFilterBadOrder => '저주파는 고주파보다 낮아야 합니다';

  @override
  String get waveFilterCausal => '단방향';

  @override
  String get waveFilterCustom => '사용자 지정…';

  @override
  String get waveFilterDirection => '방향';

  @override
  String get waveFilterEmpty => '최소 하나의 코너 주파수를 입력하세요';

  @override
  String get waveFilterHigh => '고역 Hz';

  @override
  String get waveFilterLow => '저역 Hz';

  @override
  String get waveFilterOrder => '차수 (Butterworth)';

  @override
  String get waveFilterType => '유형';

  @override
  String get waveFilterTypeBandpass => '대역 통과';

  @override
  String get waveFilterTypeHighpass => '고역 통과';

  @override
  String get waveFilterTypeLowpass => '저역 통과';

  @override
  String get waveFilterZeroPhase => '양방향';

  @override
  String get waveFilterZeroPhaseStaticOnly =>
      '양방향 영위상은 이력 / 정적 보기에서만 사용할 수 있습니다';

  @override
  String get waveFilterZeroPhaseTip => '양방향 영위상 (정방향 + 역방향, 위상 지연 없음)';

  @override
  String get waveKindParticle => '입자 운동';

  @override
  String get waveKindSpectra => '스펙트럼';

  @override
  String get waveKindSpectrogram => '스펙트로그램';

  @override
  String get waveKindWave => '파형';

  @override
  String get waveLabelTip => '탭하여 선택 또는 해제. 두 번 탭하면 헬리코더에 표시. 길게 눌러 더 보기';

  @override
  String get waveLegendPredP => '이론 P';

  @override
  String get waveLegendPredS => '이론 S';

  @override
  String get waveLegendTip =>
      '실선: 피킹 도달 (P / S) · 회색 점선: 미연관 피킹 · 색상 점선: 이론 도달 (이론 P / 이론 S)';

  @override
  String get waveLiveTip => '현재 시각 추적 중';

  @override
  String get waveMoveDown => '아래로 이동';

  @override
  String get waveMoveUp => '위로 이동';

  @override
  String get waveNoTime => '이 행에는 시간축이 없습니다';

  @override
  String get waveOpenAnalysis => '지반운동 및 진도 분석';

  @override
  String get wavePanBack => '20% 이전으로';

  @override
  String get wavePanForward => '20% 이후로';

  @override
  String get wavePanForwardLive => '실시간은 이미 현재를 표시 중입니다';

  @override
  String get wavePhase => '위상';

  @override
  String get wavePicks => '피킹';

  @override
  String get wavePicksAll => '전체';

  @override
  String get wavePicksCurrent => '현재 이벤트';

  @override
  String get wavePicksShow => '표시';

  @override
  String get wavePicksTip => '피킹: 현재 이벤트만 또는 전체';

  @override
  String get wavePlaceP => '여기에 P 피킹';

  @override
  String get wavePlaceS => '여기에 S 피킹';

  @override
  String get wavePolarity => '극성';

  @override
  String get wavePolarityDown => '하향';

  @override
  String get wavePolarityUnknown => '알 수 없음';

  @override
  String get wavePolarityUp => '상향';

  @override
  String get wavePresetClearShort => '모두 지우기';

  @override
  String get wavePresetGroupBand => '대역';

  @override
  String get wavePresetGroupComponent => '성분';

  @override
  String get wavePresetGroupInstrument => '계기';

  @override
  String get wavePresetGroupScope => '범위';

  @override
  String get wavePresetGroupSensor => '센서';

  @override
  String get wavePresetOptAccel => '가속도 (N/L)';

  @override
  String get wavePresetOptAll => '전체';

  @override
  String get wavePresetOptAllInstruments => '모든 계기';

  @override
  String get wavePresetOptBandB => '광대역 (B)';

  @override
  String get wavePresetOptBandH => '고속 샘플링 (H)';

  @override
  String get wavePresetOptBandS => '단주기 (S/E)';

  @override
  String get wavePresetOptHorizontal => '수평 (N/E)';

  @override
  String get wavePresetOptPrimaryOnly => '관측소별 대표';

  @override
  String get wavePresetOptVelocity => '속도 (H)';

  @override
  String get wavePresetOptZ => '수직 (Z)';

  @override
  String get wavePresetScopeShown => '표시 중인 관측소';

  @override
  String wavePresetShownOfTotal({
    required Object shown,
    required Object total,
  }) {
    return '$shown / $total 채널 표시 중';
  }

  @override
  String get wavePresetsAllStations => '모든 관측소';

  @override
  String get waveReasonAnomaly => '이상';

  @override
  String get waveReasonIncompleteData => '결측';

  @override
  String get waveReasonLowSampleRate => '저속';

  @override
  String get waveReasonMissingChannels => '3성분 아님';

  @override
  String get waveReasonMissingResponse => '응답 없음';

  @override
  String get waveReasonNoData => '데이터 없음';

  @override
  String get waveReasonNoLocation => '좌표 없음';

  @override
  String get waveReasonTeleseismic => '원거리 지진';

  @override
  String get waveReasonVerticalOnly => '수직 전용';

  @override
  String get waveRemoveRow => '이 행 제거';

  @override
  String get waveRowHeight => '행 높이';

  @override
  String get waveRowHeightAuto => '자동';

  @override
  String get waveRowHeightAutoTip => '패널 높이에 맞춰 행을 균등하게 배치';

  @override
  String get waveRowHeightDecrease => '행 높이 줄이기';

  @override
  String get waveRowHeightIncrease => '행 높이 늘리기';

  @override
  String get waveRowHeightResizeTip => '드래그하여 행 높이 조절. 두 번 탭하면 자동 복귀';

  @override
  String get waveRowHeightTip => '행 높이 조절 (48–360 px 또는 자동 맞춤)';

  @override
  String waveSeconds({required Object n}) {
    return '$n s';
  }

  @override
  String get waveShowHelicorder => '헬리코더에서 보기';

  @override
  String get waveShowMap => '지도에서 보기';

  @override
  String get waveSort => '정렬';

  @override
  String get waveSortDistance => '진앙 거리';

  @override
  String get waveSortNeedOrigin => '진원 또는 목록 참고 위치가 필요합니다';

  @override
  String get waveSortP => 'P파 도달 시각';

  @override
  String get waveSortStation => '관측소 코드';

  @override
  String get waveSpan => '시간 범위';

  @override
  String get waveSpectroDb => '스펙트로그램 매개변수 (창 크기 및 dB)';

  @override
  String get waveSpectroDbAuto => '자동';

  @override
  String get waveSpectroDbButtonAuto => 'dB 자동';

  @override
  String get waveSpectroDbCapture => '현재 값 사용';

  @override
  String get waveSpectroDbCaptureTip => '현재 보이는 스펙트로그램 자동 범위로 수동 범위 초기화';

  @override
  String get waveSpectroDbChannelCustom => '개별';

  @override
  String get waveSpectroDbChannelGlobal => '전역';

  @override
  String waveSpectroDbCustomCount({required Object n}) {
    return '채널별 재정의 $n개';
  }

  @override
  String get waveSpectroDbFollowGlobal => '전역 따르기';

  @override
  String get waveSpectroDbGlobalHint =>
      '전역 자동과 수동은 상호 배타적이며 개별 설정이 없는 채널에 적용됩니다.';

  @override
  String get waveSpectroDbManageSolo => '관리';

  @override
  String get waveSpectroDbManual => '수동';

  @override
  String get waveSpectroDbMax => '최대';

  @override
  String get waveSpectroDbMin => '최소';

  @override
  String get waveSpectroDbOffscreen => '숨김';

  @override
  String waveSpectroDbRange({required Object max, required Object min}) {
    return '$min–$max dB';
  }

  @override
  String get waveSpectroDbRef => 'dB re 1 count²/Hz';

  @override
  String get waveSpectroDbResetChannels => '모두 재설정';

  @override
  String get waveSpectroDbShort => 'dB 범위';

  @override
  String get waveSpectroDbSolo => '채널별';

  @override
  String get waveSpectroDbSoloAuto => '개별 자동';

  @override
  String get waveSpectroDbSoloBadge => '개별';

  @override
  String get waveSpectroDbSoloEmpty => '현재 표시 중인 스펙트로그램 채널이 없습니다.';

  @override
  String get waveSpectroDbSoloHint =>
      '채널별 설정은 전역 설정(창 크기 및 dB)을 재정의하고 채널 옆에 배지를 표시합니다.';

  @override
  String get waveSpectroDbSoloManual => '개별 수동';

  @override
  String get waveSpectroDbTip =>
      '스펙트로그램 STFT 창 길이(기본 5s)와 dB 색상 범위를 전역 또는 채널별로 조정';

  @override
  String get waveSpectroWindow => '창 크기';

  @override
  String waveStaleBanner({required Object age}) {
    return '데이터 끊김: $age 전 데이터를 표시하고 있습니다';
  }

  @override
  String get waveStatusAnomaly => '이상 (QC)';

  @override
  String get waveStatusDescAnomaly =>
      '무신호/평탄, 클리핑 또는 심각한 기준선 드리프트로 피킹, 진원 결정, 규모 계산에서 제외됩니다';

  @override
  String get waveStatusDescIncompleteData =>
      '보이는 구간에 파형 결측, 중단 또는 불러오는 중인 구간이 있습니다';

  @override
  String get waveStatusDescLowSampleRate =>
      '샘플링률이 20 Hz 미만이어서 AI 피킹을 사용할 수 없습니다 (수동/관측 전용)';

  @override
  String get waveStatusDescMissingChannels => '3성분 조합이 불완전합니다 (수직 또는 수평 성분 누락)';

  @override
  String get waveStatusDescMissingResponse =>
      '유효한 기기 응답이 없거나 기간을 벗어나 디컨볼루션과 규모 계산을 할 수 없습니다';

  @override
  String get waveStatusDescNoData =>
      '현재 구간에 파형 샘플이 없습니다 (스트림 대기, 비어 있음 또는 읽기 실패)';

  @override
  String get waveStatusDescNoLocation => '관측소 좌표가 없어 진원 결정과 지도 표시를 할 수 없습니다';

  @override
  String get waveStatusDescReady =>
      '모든 검사 통과. 피킹, 진원 결정, 규모 및 진도 분석을 수행할 수 있습니다';

  @override
  String get waveStatusDescTeleseismic =>
      '원거리 대지진의 장주기파로 기준선이 흔들리지만 기기는 정상이며 피킹, 진원 결정, 규모 계산에 유지됩니다';

  @override
  String get waveStatusDescVerticalOnly =>
      '수직 성분만 등록된 관측소로 누락은 없습니다. P파로 진원 결정과 원거리 규모 계산에 참여합니다';

  @override
  String get waveStatusIncompleteData => '데이터 불완전';

  @override
  String waveStatusLine({required Object detail, required Object status}) {
    return '$status: $detail';
  }

  @override
  String get waveStatusLowSampleRate => '저샘플링률';

  @override
  String get waveStatusMissingChannels => '성분 누락';

  @override
  String get waveStatusMissingResponse => '응답 없음';

  @override
  String get waveStatusNoData => '데이터 없음';

  @override
  String get waveStatusNoLocation => '위치 정보 없음';

  @override
  String waveStatusNote({required Object note, required Object status}) {
    return '$status ($note)';
  }

  @override
  String get waveStatusReady => '준비됨';

  @override
  String get waveStatusSubGaps => '파형 결측';

  @override
  String get waveStatusTeleseismic => '원거리 지진';

  @override
  String get waveStatusVerticalOnly => '수직 전용';

  @override
  String get waveToolbar => '파형 도구 모음';

  @override
  String get waveToolbarChannels => '채널';

  @override
  String get waveToolbarFilter => '필터';

  @override
  String get waveToolbarMore => '추가 도구';

  @override
  String get waveToolbarPickTools => '피킹 도구';

  @override
  String get waveToolbarViewScope => '적용 대상';

  @override
  String get waveView => '보기';

  @override
  String get waveViewApplyAll => '모든 채널에 보기 적용';

  @override
  String get waveViewMixed => '혼합된 보기 모드. W/S/G/O를 탭해 통일하세요';

  @override
  String get waveViewNeedRows => '불러온 파형 행이 없습니다';

  @override
  String get waveViewScopeAll => '전체';

  @override
  String get waveViewScopeAllTip =>
      'W/S/G/O가 모든 채널에 적용됩니다. 행 레이블이나 여기를 탭해 단일 채널에 적용할 수 있습니다';

  @override
  String waveViewScopeSelected({required Object n}) {
    return '$n개 선택';
  }

  @override
  String get waveViewScopeSelectedTip =>
      'W/S/G/O가 선택한 채널에만 적용됩니다. 탭하면 선택을 해제하고 전체에 적용합니다';

  @override
  String get waveWaiting => '데이터 대기 중…';

  @override
  String get waveWeight => '가중치';

  @override
  String waveWithKey({required Object key, required Object label}) {
    return '$label ($key)';
  }

  @override
  String get waveZoomIn => '시간 범위 절반';

  @override
  String get waveZoomOut => '시간 범위 2배';

  @override
  String get wavesArchiveEmpty => '데이터 없음';

  @override
  String get wavesArchiveLoading => '불러오는 중…';

  @override
  String get wavesArmTip => '다음에 행을 탭하면 이 위상을 표시합니다 (이 버튼을 다시 탭하면 취소)';

  @override
  String get wavesBackToLive => '실시간으로 돌아가기';

  @override
  String get wavesEmpty => '왼쪽 관측소 목록의 성분이나 지도의 관측소를 탭하여 파형을 추가하세요.';

  @override
  String get wavesFailed => '실패';

  @override
  String get wavesLive => '실시간';

  @override
  String xyBaz({required Object deg}) {
    return 'BAZ $deg°';
  }

  @override
  String get xyEnd => '끝';

  @override
  String xyEventBearing({required Object deg, required Object km}) {
    return '이벤트 BAZ $deg° · Δ $km km';
  }

  @override
  String xyMissing({required Object channels}) {
    return '누락된 성분: $channels';
  }

  @override
  String get xyNoSamples => '샘플 부족';

  @override
  String xyPeak({required Object db, required Object freq}) {
    return '피크 $freq Hz · $db dB';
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
  String get xyResponseMissing => 'counts: 기기 응답 없음 (NLNM/NHNM 표시 불가)';

  @override
  String get xyResponseOutOfRange =>
      'counts: 이 구간에 해당하는 기기 응답 없음 (NLNM/NHNM 표시 불가)';

  @override
  String get xyResponseRemoved => '응답 제거됨';

  @override
  String get xyResponseUnsupported =>
      'counts: 가속도를 제공하지 않는 기기 응답 (NLNM/NHNM 표시 불가)';

  @override
  String get xyStart => '시작';

  @override
  String xyWelch({
    required Object overlap,
    required Object seconds,
    required Object segments,
  }) {
    return 'Welch, Hann $seconds s × $segments, $overlap% 겹침';
  }
}
