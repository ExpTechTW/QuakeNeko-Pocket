// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get a11yBack => '戻る';

  @override
  String get a11yClearSearch => '検索をクリア';

  @override
  String a11yCrosshair({required Object time}) {
    return '十字線の時刻 $time';
  }

  @override
  String a11yEventMarker({required Object magnitude, required Object time}) {
    return '地震 $magnitude、$time';
  }

  @override
  String get a11yMapZoomIn => '地図を拡大';

  @override
  String get a11yMapZoomOut => '地図を縮小';

  @override
  String get a11yMore => 'その他のオプション';

  @override
  String get a11yPanelTabs => 'パネルのタブ';

  @override
  String a11yPickMarker({
    required Object phase,
    required Object station,
    required Object time,
  }) {
    return '$station の $phase ピック、$time';
  }

  @override
  String a11yPlot({required Object channel, required Object kind}) {
    return '$channel：$kind';
  }

  @override
  String a11yRowLabel({required Object channel, required Object status}) {
    return '$channel、$status';
  }

  @override
  String a11yStationMarker({required Object station, required Object status}) {
    return '観測点 $station、$status';
  }

  @override
  String a11yUnread({required Object n}) {
    return '未読 $n 件';
  }

  @override
  String get aboutVersion => 'バージョン';

  @override
  String get actionClose => '閉じる';

  @override
  String get actionConnect => '接続';

  @override
  String get actionDisconnect => '切断';

  @override
  String get actionDone => '完了';

  @override
  String get actionNext => '次へ';

  @override
  String get actionQuit => '終了';

  @override
  String get actionRestart => '再起動';

  @override
  String get actionSettings => '設定';

  @override
  String get analysisAcc => '加速度';

  @override
  String get analysisAriasIntensity => 'アリアス強度 (Iₐ)';

  @override
  String get analysisAvailableEpochs => 'DB内の登録期間';

  @override
  String get analysisAxisAriasPercent => 'アリアス強度 (%)';

  @override
  String get analysisAxisFourierAmplitude => 'フーリエ振幅';

  @override
  String get analysisAxisJmaIntensity => 'JMA 計測震度';

  @override
  String get analysisBadge1comp => '1 成分';

  @override
  String get analysisBadge3comp => '3 成分合成';

  @override
  String get analysisBracketedDuration => 'ブラケット継続時間';

  @override
  String get analysisCalAuto => '自動応答除去（応答DB／FDSN）';

  @override
  String get analysisCalGdms => 'GDMS 較正済（10⁴ counts/gal）';

  @override
  String get analysisCalibrationMode => '較正モード';

  @override
  String get analysisColStandard => '規格 / 物理量';

  @override
  String get analysisColVector => '3 成分合成';

  @override
  String get analysisComputing => '計器応答を除去して地震動・各国震度を計算中…';

  @override
  String analysisDeconvParams({
    required Object preFilt,
    required Object waterLevel,
  }) {
    return 'プレフィルタ = [$preFilt] Hz · ウォーターレベル = $waterLevel dB';
  }

  @override
  String get analysisDisp => '変位';

  @override
  String get analysisDominantFreq => '卓越周波数';

  @override
  String get analysisDropNoResponse =>
      'ファイルの中に計器応答ファイル（SEED RESP・SeisComP XML・StationXML）がありません';

  @override
  String get analysisDropRelease => 'ドロップして応答ファイルを追加し、一時使用か保存かを選びます';

  @override
  String get analysisDurationTableTitle => '震度階級別継続時間 (CWA / JMA)';

  @override
  String get analysisEngTableTitle => '工学的地震動指標';

  @override
  String get analysisFourierTitle => 'フーリエ振幅スペクトル';

  @override
  String get analysisGmTableTitle => '各国規格 最大地震動比較';

  @override
  String get analysisHorizontal => '水平';

  @override
  String get analysisHusidTitle => 'Husid 累積正規化エネルギー (Arias)';

  @override
  String get analysisHvsrNeed3comp => 'H/V の計算には 3 成分が必要です';

  @override
  String get analysisHvsrTitle => 'H/V スペクトル比 (HVSR)';

  @override
  String get analysisJmaRtTitle => 'JMA リアルタイム震度（参考値）';

  @override
  String analysisLpgmClass({required Object n}) {
    return '階級$n';
  }

  @override
  String analysisMetaDamping({required Object h}) {
    return '減衰定数 h = $h';
  }

  @override
  String analysisMetaWindow({
    required Object dur,
    required Object end,
    required Object start,
  }) {
    return '区間 $start–$end ($dur s)';
  }

  @override
  String get analysisMissingRespDesc =>
      'このチャンネルの波形時刻に対応する計器応答がないため、誤った震度や物理量の計算を中止しました。';

  @override
  String get analysisMissingRespDropHint =>
      '応答ファイルをこのページにドロップするか、「計器応答」で SEED RESP・SeisComP XML・StationXML のファイルまたはフォルダをインポートすると、自動で再解析します。';

  @override
  String get analysisMissingRespGdmsHint =>
      'GDMS 較正済み波形（10⁴ counts/gal）の場合は、右上で GDMS モードへ切り替えてください。';

  @override
  String get analysisMissingRespTitle => '計器応答がないため解析できません';

  @override
  String get analysisOutOfRangeTitle => '計器応答の有効期間外のため解析できません';

  @override
  String get analysisParzenSmoothing => '0.4 Hz Parzen 平滑化';

  @override
  String get analysisPgaSeriesTitle => 'PGA（3 成分合成）· CWA PGA 階級';

  @override
  String analysisPgaSingleAxis({required Object pga}) {
    return '単成分 PGA $pga gal';
  }

  @override
  String get analysisPgvNoteUnder80 => 'PGA 80 gal 未満：CWA 震度は PGA 基準';

  @override
  String get analysisPgvSeriesTitle => 'PGV（3 成分合成）· CWA PGV 階級（PGA ≥ 80 gal）';

  @override
  String get analysisRateTooLow => 'サンプリング不足';

  @override
  String get analysisRespColAxis => '成分';

  @override
  String get analysisRespColEpoch => '応答有効期間';

  @override
  String get analysisRespColFile => '応答ファイル';

  @override
  String get analysisRespColSensitivity => '感度';

  @override
  String get analysisRespColStatus => '状態';

  @override
  String get analysisRespColUnits => '単位';

  @override
  String analysisRespFileStages({
    required Object file,
    required Object format,
    required Object n,
  }) {
    return '$file（$format、$n 段）';
  }

  @override
  String get analysisRespTableTitle => '計器応答除去の詳細';

  @override
  String get analysisResponseSpectraHeading => '応答スペクトル (0.05–20 s)';

  @override
  String get analysisRmsAcc => 'RMS 加速度 (D₅₋₉₅)';

  @override
  String get analysisSaTitle => '擬似加速度応答スペクトル (Sa)';

  @override
  String analysisSampleCount({required Object n}) {
    return '$n サンプル';
  }

  @override
  String get analysisScaleCsis => '中国 CSIS 烈度';

  @override
  String get analysisScaleCwa => '台湾 CWA 2020';

  @override
  String get analysisScaleCwaOld => 'CWA 旧基準（2020 年以前）';

  @override
  String get analysisScaleJma => '日本 JMA 震度';

  @override
  String get analysisScaleLpgm => '長周期地震動階級';

  @override
  String get analysisScaleMmi => '米国 USGS MMI';

  @override
  String get analysisShareBtn => '共有画像';

  @override
  String get analysisShareCopied => '2400×1760 詳細解析 PNG をクリップボードにコピーしました。';

  @override
  String get analysisShareTitle => '詳細地震動・震度解析レポート画像';

  @override
  String get analysisShareWatermark => 'QuakeNeko 地震動・震度解析レポート';

  @override
  String get analysisStatusCalibrated => '計器応答除去済み';

  @override
  String get analysisStatusUncalibrated =>
      '有効な応答ファイル未適用（RESP / SeisComP XML / StationXML をインポート）';

  @override
  String get analysisSvTitle => '相対速度応答スペクトル (Sv)';

  @override
  String get analysisTabHusid => 'Arias / Husid';

  @override
  String get analysisTabHvsr => 'HVSR 地盤比';

  @override
  String get analysisTabLpgm => '長周期 LPGM';

  @override
  String get analysisVel => '速度';

  @override
  String get analysisWaveformTime => '波形期間';

  @override
  String get analysisWindowFull => '全バッファ';

  @override
  String get analysisWindowTitle => '地震動・震度解析';

  @override
  String get analysisWindowViewport => '現在の表示範囲';

  @override
  String get appName => 'QuakeNeko Pocket';

  @override
  String armCancel({required Object phase}) {
    return '$phase の配置を取消';
  }

  @override
  String armHint({required Object phase}) {
    return '波形をタップして $phase を配置。押し続けると時刻を確認でき、離すと配置します';
  }

  @override
  String armRelease({required Object phase}) {
    return '離すと $phase を配置';
  }

  @override
  String get axisEastCounts => '東 (counts)';

  @override
  String get axisFrequencyHz => '周波数 (Hz)';

  @override
  String get axisH1Counts => '水平 1 (counts)';

  @override
  String get axisH2Counts => '水平 2 (counts)';

  @override
  String get axisNorthCounts => '北 (counts)';

  @override
  String get axisPeriodS => '周期 (s)';

  @override
  String get axisPsdAcceleration => 'PSD (dB re 1 (m/s²)²/Hz)';

  @override
  String get axisPsdCounts => 'PSD (dB re 1 count²/Hz)';

  @override
  String get backgroundBlocked =>
      'QuakeNeko またはバックグラウンド監視の通知がオフのため、アプリを離れると監視は停止します。ここ、またはシステムの設定で許可してください。';

  @override
  String get backgroundChannel => 'バックグラウンド監視';

  @override
  String get backgroundDenied =>
      'バックグラウンドの監視には通知の表示が必要ですが、システムで許可されなかったため、オフのままです。ここで通知を許可してください。以前に拒否した場合は、システムの設定で許可してください。';

  @override
  String get backgroundIosNote =>
      'iOS ではアプリがバックグラウンドで監視を続けられません。アプリを離れるか画面をロックすると、自動監視は停止し、通知もしません。';

  @override
  String get backgroundKeep => 'バックグラウンドでも監視を続ける';

  @override
  String get backgroundKeepTip =>
      'アプリを離れたり画面をロックしたりしても、データの受信と地震の検出を続けます。電池とモバイルデータの使用量が増え、監視中は通知が表示され続けます。通知から停止できます。';

  @override
  String get backgroundMonitorNote =>
      '自動監視はアプリを開いている間だけ動作します。バックグラウンドや画面ロック中は停止し、通知もしません。';

  @override
  String get backgroundMonitorNoteKept =>
      '自動監視は、バックグラウンドでも画面ロック中でも続きます。最近使ったアプリの一覧からアプリを消すと終了します。';

  @override
  String get backgroundNoticeError => '自動監視でエラーが発生しました';

  @override
  String get backgroundNoticeErrorBody => 'アプリを開いてログを確認してください。';

  @override
  String get backgroundNoticeNoData => '観測点が足りず、地震の位置を決められません';

  @override
  String get backgroundNoticeOffline => '観測点に接続していません';

  @override
  String get backgroundNoticeOfflineBody => 'データの受信が再開するまで、地震は検出できません。';

  @override
  String get backgroundNoticeRunning => '自動監視は動作中です';

  @override
  String get backgroundRefused =>
      'システムが QuakeNeko のバックグラウンド実行を許可しなかったため、アプリを離れると監視は停止します。';

  @override
  String get backgroundRestricted =>
      'システムが QuakeNeko のバッテリー使用を制限しているため、アプリを離れると監視は停止します。システムの設定で、このアプリのバッテリー使用量を変更してください。';

  @override
  String backgroundStations({required Object live, required Object total}) {
    return '$total 観測点のうち $live 点がリアルタイムデータを送信中';
  }

  @override
  String get backgroundStop => '監視を停止';

  @override
  String backupApplied({required Object n}) {
    return '$n 項目をインポートしました';
  }

  @override
  String backupAppliedCounts({
    required Object added,
    required Object changed,
    required Object removed,
    required Object section,
  }) {
    return '$section：+$added ~$changed −$removed';
  }

  @override
  String backupApply({required Object n}) {
    return '適用（$n）';
  }

  @override
  String get backupCancel => 'キャンセル';

  @override
  String backupChangesFor({required Object mode}) {
    return '「$mode」の場合の変更を表示しています';
  }

  @override
  String get backupExpired => 'プレビューの有効期限が切れました。もう一度ファイルをインポートしてください。';

  @override
  String get backupExport => 'エクスポート…';

  @override
  String get backupExportHint =>
      'チェックした項目を .json.gz ファイルに保存します。ウィンドウ位置と計器応答は、チェックしない限り含まれません。';

  @override
  String get backupExportTitle => '設定のエクスポート';

  @override
  String backupExported({required Object path, required Object size}) {
    return '$path に保存しました（$size）';
  }

  @override
  String backupFailed({required Object detail}) {
    return 'バックアップに失敗しました：$detail';
  }

  @override
  String backupFileMeta({required Object created, required Object version}) {
    return 'QuakeNeko $version で保存 · $created';
  }

  @override
  String get backupImport => 'インポート…';

  @override
  String get backupImportHint => '設定ファイルを開き、変更内容をプレビューします。適用するまで何も変わりません。';

  @override
  String get backupImportTitle => '設定のインポート';

  @override
  String get backupIncludeDownloaded => 'ダウンロードした計器応答を含める';

  @override
  String backupIncludeDownloadedCount({
    required Object items,
    required Object size,
  }) {
    return '$items 期間 · $size';
  }

  @override
  String get backupLoading => '設定を読み込み中…';

  @override
  String get backupMode => 'インポート方法';

  @override
  String get backupModeMerge => 'マージ';

  @override
  String get backupModeOverwrite => '上書き';

  @override
  String get backupModeSkip => 'スキップ';

  @override
  String get backupNoChange => '変更なし';

  @override
  String get backupProblemAppliesOnRestart => '再起動後に反映されます';

  @override
  String get backupProblemCorruptGzip => '圧縮ファイルが破損しています';

  @override
  String get backupProblemDroppedReference => '一部の参照が削除されます';

  @override
  String get backupProblemDuplicateKey => '項目が重複しています';

  @override
  String get backupProblemInvalidJson => 'JSON が正しくありません';

  @override
  String get backupProblemInvalidSection => '項目の形式が正しくありません';

  @override
  String get backupProblemInvalidValue => '値が正しくありません';

  @override
  String get backupProblemMissingField => '必須フィールドがありません';

  @override
  String get backupProblemNewerSchema => '新しいバージョンの QuakeNeko で保存されています';

  @override
  String get backupProblemNotAnArchive => 'QuakeNeko の設定ファイルではありません';

  @override
  String get backupProblemNotGzipOrJson => 'gzip でも JSON でもありません';

  @override
  String get backupProblemTooLarge => 'ファイルが大きすぎます';

  @override
  String get backupProblemUnknownSection => 'このバージョンでは認識できない項目です';

  @override
  String get backupProblemUnsupportedVersion => 'このバージョンでは読めない形式です';

  @override
  String get backupReadOnly => '新しいバージョンの QuakeNeko で保存されたため、エクスポートできません';

  @override
  String backupRedacted({required Object ids}) {
    return '次のソースの URL からログイン情報を削除しました：$ids';
  }

  @override
  String get backupRestartNeeded => '一部の設定は再起動後に反映されます。';

  @override
  String get backupSectionChannelPrefs => 'チャンネル別表示';

  @override
  String get backupSectionDisplay => '表示・波形';

  @override
  String get backupSectionGeneral => '一般';

  @override
  String get backupSectionKeybindings => 'ショートカット';

  @override
  String get backupSectionLocate => 'ピックと震源決定';

  @override
  String get backupSectionMap => '地図';

  @override
  String get backupSectionMonitor => '自動監視';

  @override
  String get backupSectionResponses => '計器応答';

  @override
  String get backupSectionSources => 'データソース';

  @override
  String get backupSectionStations => '観測点の選択';

  @override
  String get backupSectionSubscriptions => '購読チャンネル';

  @override
  String get backupSectionTime => '時刻サーバー';

  @override
  String get backupSectionWindow => 'ウィンドウ位置';

  @override
  String get backupSectionWorkspace => 'メインウィンドウのレイアウト';

  @override
  String backupSummaryChannelPrefsOne({required Object count}) {
    return '$count チャンネル';
  }

  @override
  String backupSummaryChannelPrefsOther({required Object count}) {
    return '$count チャンネル';
  }

  @override
  String backupSummaryDisplay({
    required Object density,
    required Object palette,
    required Object picks,
    required Object window,
  }) {
    return '表示密度：$density、ピック表示：$picks、配色：$palette、スペクトログラム窓 $window 秒';
  }

  @override
  String get backupSummaryEmpty => '—';

  @override
  String backupSummaryGeneral({
    required Object locale,
    required Object theme,
    required Object timezone,
  }) {
    return '$locale、$timezone、$themeテーマ';
  }

  @override
  String backupSummaryKeybindingsOne({required Object count}) {
    return '変更したショートカット $count 件';
  }

  @override
  String backupSummaryKeybindingsOther({required Object count}) {
    return '変更したショートカット $count 件';
  }

  @override
  String backupSummaryLocate({required Object model, required Object terms}) {
    return '$model、$terms';
  }

  @override
  String backupSummaryMap({required Object base_}) {
    return 'ベースマップ：$base_';
  }

  @override
  String backupSummaryMonitor({
    required Object magnitude,
    required Object step,
    required Object window,
  }) {
    return '$step 秒ごとに直近 $window 秒を解析、M$magnitude 以上で通知';
  }

  @override
  String backupSummaryNewerSchema({required Object schema}) {
    return '新しいバージョンの QuakeNeko で保存（スキーマ $schema）';
  }

  @override
  String get backupSummaryNtpBuiltIn => '内蔵 NTP サーバー';

  @override
  String backupSummaryNtpServer({required Object host}) {
    return 'NTP サーバー $host';
  }

  @override
  String backupSummaryResponsesOne({
    required Object count,
    required Object downloaded,
    required Object imported,
    required Object stations,
  }) {
    return '応答期間 $count 件（インポート $imported、ダウンロード $downloaded）、観測点 $stations 件';
  }

  @override
  String backupSummaryResponsesOther({
    required Object count,
    required Object downloaded,
    required Object imported,
    required Object stations,
  }) {
    return '応答期間 $count 件（インポート $imported、ダウンロード $downloaded）、観測点 $stations 件';
  }

  @override
  String get backupSummarySeparator => '、';

  @override
  String backupSummarySourcesOne({
    required Object count,
    required Object names,
  }) {
    return 'データソース $count 件：$names';
  }

  @override
  String backupSummarySourcesOther({
    required Object count,
    required Object names,
  }) {
    return 'データソース $count 件：$names';
  }

  @override
  String get backupSummaryStationTermsOff => '観測点補正なし';

  @override
  String get backupSummaryStationTermsOn => '観測点補正あり';

  @override
  String backupSummaryStationsOne({
    required Object count,
    required Object picker,
  }) {
    return '履歴データの観測点 $count 件、選択モード：$picker';
  }

  @override
  String backupSummaryStationsOther({
    required Object count,
    required Object picker,
  }) {
    return '履歴データの観測点 $count 件、選択モード：$picker';
  }

  @override
  String backupSummarySubscriptions({
    required Object pinned,
    required Object unpinned,
  }) {
    return '手動で購読 $pinned チャンネル、購読解除 $unpinned チャンネル';
  }

  @override
  String backupSummaryWindowOne({required Object count}) {
    return 'ウィンドウ $count 件';
  }

  @override
  String backupSummaryWindowOther({required Object count}) {
    return 'ウィンドウ $count 件';
  }

  @override
  String backupSummaryWorkspaceOne({required Object count}) {
    return 'チャンネル $count 行';
  }

  @override
  String backupSummaryWorkspaceOther({required Object count}) {
    return 'チャンネル $count 行';
  }

  @override
  String backupWhyError({required Object reason}) {
    return 'インポートできません：$reason';
  }

  @override
  String get backupWhyUnknown => 'このバージョンでは認識できない項目のため、無視されます';

  @override
  String catalogDepth({required Object km}) {
    return '深さ $km km';
  }

  @override
  String catalogFetchFailed({required Object text}) {
    return 'カタログの更新に失敗しました: $text';
  }

  @override
  String get catalogLoading => 'カタログを読み込み中…';

  @override
  String get catalogNone => '過去7日間にM3以上の地震はありません';

  @override
  String get catalogRefresh => '更新';

  @override
  String get catalogRetry => '再試行';

  @override
  String get catalogSource => 'USGS・台湾周辺・過去7日・M3以上';

  @override
  String catalogUpdatedAt({required Object time}) {
    return '$time 更新';
  }

  @override
  String get cdBufferSpan => 'バッファ範囲';

  @override
  String get cdColorLegendPriority => '優先度の高い順';

  @override
  String get cdColorLegendTitle => '左端ステータスバー色凡例';

  @override
  String get cdCoords => '座標（緯度／経度）';

  @override
  String get cdCopyAll => '詳細をコピー';

  @override
  String get cdDuration => 'バッファ長';

  @override
  String get cdElev => '標高';

  @override
  String get cdEndpoint => 'エンドポイント';

  @override
  String get cdEvDistAz => '震央距離／方位角';

  @override
  String get cdEvLocate => '震源決定';

  @override
  String get cdEvMagnitudes => 'マグニチュード計算';

  @override
  String get cdEvNoOrigin => '現在のイベントは震源未決定です';

  @override
  String get cdEvNone => 'なし';

  @override
  String get cdEvNotUsed => '未使用';

  @override
  String get cdEvUsed => '使用';

  @override
  String get cdEvent => '現在のイベント';

  @override
  String get cdLatency => '遅延';

  @override
  String get cdLoading => 'チャンネル詳細を読み込み中…';

  @override
  String get cdMode => 'モード';

  @override
  String get cdModeFile => 'ローカルファイル';

  @override
  String get cdModeHistory => '過去データ取得';

  @override
  String get cdModeLive => 'リアルタイム';

  @override
  String get cdNoData => 'データなし';

  @override
  String get cdOrientation => '方位角／伏角';

  @override
  String get cdProtocol => 'プロトコル';

  @override
  String get cdQcClippedPct => 'クリップ率';

  @override
  String get cdQcDrift10s => '10秒ドリフト (90%)';

  @override
  String get cdQcDriftIqr => '2秒ドリフト (IQR)';

  @override
  String get cdQcDriftP95 => '2秒ドリフト (90%)';

  @override
  String get cdQcEncoding => 'データ形式';

  @override
  String get cdQcFloat => '浮動小数点';

  @override
  String get cdQcInteger => '整数 ADC';

  @override
  String get cdQcLocalAc => '2秒背景振幅';

  @override
  String get cdQcMean => '平均値 (DC オフセット)';

  @override
  String get cdQcMinMax => '最小／最大';

  @override
  String get cdQcNoSamples => '検査範囲に波形サンプルがありません。';

  @override
  String get cdQcP2p => 'ピーク間振幅';

  @override
  String get cdQcPass => '正常';

  @override
  String get cdQcSamePct => '連続同一サンプル';

  @override
  String get cdQcStationExcluded => '本チャンネル正常・観測点除外';

  @override
  String get cdQcStatus => 'QC 状態';

  @override
  String get cdQcWindow => 'QC 検査範囲';

  @override
  String get cdRefresh => '更新';

  @override
  String get cdRespEpoch => '有効期間';

  @override
  String get cdRespFormat => '形式・ソース';

  @override
  String get cdRespMatchedDb => 'ライブラリ適用済';

  @override
  String get cdRespMatchedMetadata => 'メタデータ適用済';

  @override
  String get cdRespMissing => '計器応答なし';

  @override
  String get cdRespMissingHint =>
      'このチャンネルの計器応答が見つかりません。設定から SEED RESP・SeisComP XML・StationXML をインポートしてください。';

  @override
  String get cdRespOpenEnd => '現在';

  @override
  String get cdRespOutOfRange => '有効期間外';

  @override
  String get cdRespOutOfRangeHint => 'このチャンネルの応答は存在しますが、波形時刻が有効期間外です：';

  @override
  String get cdRespScalarOnly => 'スカラー感度のみ（PAZ なし）';

  @override
  String get cdRespSensitivity => '総合感度';

  @override
  String get cdRespStages => 'ステージ数';

  @override
  String get cdRespUnits => '入力単位';

  @override
  String get cdResponse => '計器応答';

  @override
  String get cdSampleRate => 'サンプリング率';

  @override
  String get cdSamplesGaps => 'サンプル／区間／欠測';

  @override
  String cdSamplesGapsFmt({
    required Object gaps,
    required Object samples,
    required Object segments,
  }) {
    return '$samples 点 · $segments 区間 · 欠測 $gaps';
  }

  @override
  String get cdSecEvent => '現在のイベント関連';

  @override
  String get cdSecIdentity => '観測点・チャンネル';

  @override
  String get cdSecQc => '波形品質管理 (QC)';

  @override
  String get cdSecResponse => '計器応答';

  @override
  String get cdSecSource => 'データソース・バッファ';

  @override
  String get cdSecStatus => 'チャンネル状態サマリー';

  @override
  String get cdSiblings => '同一観測点チャンネル';

  @override
  String get cdSource => 'データソース';

  @override
  String get cdSourceName => 'ソース名';

  @override
  String get cdStation => '観測点';

  @override
  String cdStationQcBanner({required Object reason}) {
    return '注意：この観測点のすべての上下動成分が QC 不合格（$reason）のため、自動ピック・マグニチュード計算から除外されています。';
  }

  @override
  String cdStatusDetailGaps({required Object n}) {
    return 'バッファ内に $n 箇所の波形欠測';
  }

  @override
  String cdStatusDetailLowRate({required Object hz}) {
    return 'サンプリング率 $hz Hz（20 Hz 未満のため AI ピック不可）';
  }

  @override
  String get cdStatusDetailRespOutOfRange => '計器応答の有効期間が現在の波形時刻を含んでいません';

  @override
  String get cdTitle => 'チャンネル詳細';

  @override
  String get cdUnknown => '不明';

  @override
  String channelsStationCount({required Object n}) {
    return '$n 観測点';
  }

  @override
  String get clockLocal => '現地';

  @override
  String get clockNtp => 'NTP';

  @override
  String get clockUtc => 'UTC';

  @override
  String confirmAutopickBody({required Object n}) {
    return '手動ピックが $n 件あります。自動ピックを実行すると、すべての手動ピックを削除して再検出します。続行しますか？';
  }

  @override
  String get confirmAutopickConfirm => '削除して自動ピック';

  @override
  String get confirmAutopickTitle => '手動ピックの削除確認';

  @override
  String get confirmCancel => 'キャンセル';

  @override
  String get confirmDiscard => '破棄';

  @override
  String get confirmSaveContinue => '保存して続行';

  @override
  String get confirmSeparator => '、';

  @override
  String get confirmTitle => '未保存の変更';

  @override
  String confirmUnsavedMany({required Object events}) {
    return 'イベント $events に未保存の変更があります。';
  }

  @override
  String confirmUnsavedOne({required Object events}) {
    return 'イベント $events に未保存の変更があります。';
  }

  @override
  String get crashReload => '再読み込み';

  @override
  String get crashTitle => 'QuakeNeko の画面でエラーが発生しました';

  @override
  String desksFull({required Object n}) {
    return '同時に開けるレビューデスクは $n 個までです。閉じるものを選ぶと続行します。';
  }

  @override
  String get desksFullTitle => 'レビューデスクが上限に達しました';

  @override
  String get desksNew => '新しいレビューデスク';

  @override
  String get desksSwitch => 'レビューデスクを切り替える';

  @override
  String desksUnsavedClose({required Object desk}) {
    return '「$desk」を閉じると、これらの変更は失われます。';
  }

  @override
  String get discordAdd => 'webhook を追加';

  @override
  String discordAddMax({required Object max}) {
    return 'webhook は最大 $max 個まで';
  }

  @override
  String get discordDelete => 'webhook を削除';

  @override
  String get discordEmpty => 'webhook はまだありません';

  @override
  String get discordEnabled => '有効';

  @override
  String get discordErrorDuplicate => 'この webhook はすでに一覧にあります';

  @override
  String discordErrorLabel({required Object max}) {
    return '名前は $max 文字までです';
  }

  @override
  String discordErrorMagnitude({required Object max, required Object min}) {
    return 'しきい値は $min〜$max の範囲で指定してください';
  }

  @override
  String get discordErrorUrl =>
      'Discord の webhook URL ではありません（https://discord.com/api/webhooks/…）';

  @override
  String get discordImageTheme => 'レポート画像の配色';

  @override
  String get discordIntro => '自動震源決定の各報は、有効で規模がしきい値に達した webhook に送られます。';

  @override
  String get discordLabel => '名前';

  @override
  String get discordLabelPlaceholder => '名前（任意）';

  @override
  String get discordMinMagnitude => '規模しきい値';

  @override
  String get discordMinMagnitudeTip => '規模がこの値に達したらこの webhook に送ります';

  @override
  String get discordModeEdit => '同じメッセージを編集';

  @override
  String get discordModeEditHint => '地震ごとに 1 件のメッセージを続報で更新（最短 10 秒間隔）';

  @override
  String get discordModeNew => '報ごとに新しいメッセージ';

  @override
  String get discordModeNewHint => '各報を新しいメッセージで送信（続報は最短 30 秒間隔）';

  @override
  String get discordSecretHint =>
      'Webhook URL は秘密情報です。この端末にのみ保存され、設定のエクスポートには含まれません。';

  @override
  String get discordTest => 'テスト';

  @override
  String get discordTestOk => 'テストメッセージを送信しました。Discord のチャンネルを確認してください';

  @override
  String get discordTestTip => 'この webhook にテストメッセージを送ります';

  @override
  String get discordTestingHint => 'テストメッセージを送信中です（最大 90 秒）';

  @override
  String get discordUpdateMode => '更新方法';

  @override
  String get discordUrl => 'Webhook URL';

  @override
  String get discordUrlHide => 'URL を隠す';

  @override
  String get discordUrlPlaceholder => 'https://discord.com/api/webhooks/…';

  @override
  String get discordUrlShow => 'URL を表示';

  @override
  String get discordWebhooks => 'Webhook';

  @override
  String engineVersion({required Object version}) {
    return 'エンジン $version';
  }

  @override
  String get eventAddGlobalStations => '全球観測点を追加';

  @override
  String get eventAddGlobalStationsTip =>
      'FDSN 観測点サービスに震央から 2°–100° の全球広帯域観測網（IU、II、IC、CU、GT）の上下動チャンネルを問い合わせ、方位ごとに最大 30 点を範囲に追加してからマグニチュードを計算します。自動ピックや震源の再決定は行いません。';

  @override
  String eventAutoLocateIn({required Object seconds}) {
    return '$seconds 秒後に自動で震源決定します';
  }

  @override
  String get eventAutoLocating => '震源決定中…';

  @override
  String eventAutoRelocateIn({required Object seconds}) {
    return '$seconds 秒後に自動で再決定します';
  }

  @override
  String eventAutoResult({
    required Object associated,
    required Object events,
    required Object unassociated,
  }) {
    return 'イベント $events 件 · 関連 $associated 件 · 未関連 $unassociated 件';
  }

  @override
  String eventAutoResultMissing({
    required Object associated,
    required Object channels,
    required Object events,
    required Object unassociated,
  }) {
    return 'イベント $events 件 · 関連 $associated 件 · 未関連 $unassociated 件。データのないチャンネル：$channels';
  }

  @override
  String eventAutopickHint({required Object rows}) {
    return '波形ペインに表示中の $rows 行と時間窓で自動ピックします';
  }

  @override
  String get eventAutopickNoClock => 'エンジンの時刻を待っています…';

  @override
  String get eventAutopickNoRows => '波形ペインに行がありません：左の「観測点」から波形を追加してください';

  @override
  String eventBuildingTables({required Object queued}) {
    return '3-D 走時表を作成中（$queued 観測点待ち）';
  }

  @override
  String get eventBusy => '現在の処理が終わるまでお待ちください';

  @override
  String get eventCancelled => 'キャンセルしました。ピックと震源は変更されていません。';

  @override
  String get eventCmtAxesTip => 'P 軸（圧縮）と T 軸（張力）の方位 / 傾斜';

  @override
  String get eventCmtComponents => '成分';

  @override
  String get eventCmtQuality => '品質';

  @override
  String eventCmtReasonLowSnrDetail({
    required Object band,
    required Object min,
    required Object n,
  }) {
    return '長周期 S/N 比不足（$band、$n/$min 観測点）';
  }

  @override
  String get eventCmtReasonMagDisagreement => 'Mw* が基準マグニチュードと大きく乖離';

  @override
  String eventCmtReasonMagDisagreementDetail({required Object detail}) {
    return 'マグニチュード乖離のため棄却（$detail）';
  }

  @override
  String get eventCmtReasonNoOrigin => '震源未決定のため発震機構・波形フィッティングを解析できません';

  @override
  String get eventCmtReasonNotRun => 'CMT 解析は未実行です（震源を再決定してください）';

  @override
  String get eventCmtReasonOutOfRange => '広帯域観測点がグリーン関数の適用距離外です';

  @override
  String eventCmtReasonOutOfRangeDetail({required Object range}) {
    return '適用距離内に広帯域観測点が不足（$range）';
  }

  @override
  String get eventColAzimuth => '方位';

  @override
  String get eventColDistance => '距離';

  @override
  String get eventColPhase => '震相';

  @override
  String get eventColPolarity => '極性';

  @override
  String get eventColResidual => '残差';

  @override
  String get eventColStation => '観測点';

  @override
  String get eventColStations => '観測点数';

  @override
  String get eventColTime => '時刻';

  @override
  String get eventColType => '種別';

  @override
  String get eventColValue => '値';

  @override
  String get eventColWeight => '重み';

  @override
  String get eventDepthPhasesAmbiguous => '深さフェーズ：判定できません（複数の深さが考えられます）';

  @override
  String get eventDepthPhasesNoPeak => '深さフェーズ：判定できません（明瞭なピークがありません）';

  @override
  String eventDepthPhasesResolved({
    required Object count,
    required Object depth,
  }) {
    return '深さフェーズ：$count 点から $depth km';
  }

  @override
  String eventDepthPhasesTooFew({required Object count, required Object min}) {
    return '深さフェーズ：判定できません（使える観測点が不足（$count/$min））';
  }

  @override
  String get eventDepthPhasesUnavailable => '深さフェーズ：判定できません（深さフェーズの走時表がありません）';

  @override
  String get eventDepthPhasesUnpaired => '深さフェーズ：判定できません（pP と sP が対になりません）';

  @override
  String get eventDepthPhasesUnstable => '深さフェーズ：判定できません（結果が安定しません）';

  @override
  String get eventEmptyPicks =>
      'ツールバーの P か S をタップしてから波形上の到着時刻をタップするか、自動ピックを使います。';

  @override
  String get eventEmptyPicksManual =>
      'ツールバーの P か S をタップしてから、波形上の到着時刻をタップしてピックします。';

  @override
  String eventError({required Object text}) {
    return 'エラー：$text';
  }

  @override
  String eventExportFailed({required Object format, required Object text}) {
    return '$format を書き出せませんでした：$text';
  }

  @override
  String eventExported({required Object format, required Object path}) {
    return '$format を書き出しました：$path';
  }

  @override
  String get eventFallback1d => '3-D 走時表が未準備のため、1-D モデルで決定しました';

  @override
  String eventFarPicksRelocated({
    required Object model,
    required Object picked,
  }) {
    return '遠方の $picked 点で P 波を読み取り、$model で震源を再決定しました';
  }

  @override
  String eventFarPicksRelocatedAgain({
    required Object again,
    required Object model,
    required Object picked,
  }) {
    return '遠方の $picked 点で P 波を読み取り（うち $again 点は新しい震源での再ピック）、$model で震源を再決定しました';
  }

  @override
  String get eventFocalMechanismTitle => '発震機構解';

  @override
  String get eventFocalMechanismUnavailable => '発震機構解なし';

  @override
  String eventGlobalModel({
    required Object misfit,
    required Object model,
    required Object regional,
    required Object regionalMisfit,
  }) {
    return 'ピックによく合う全球走時表 $model で決定しました：残差 $misfit s（$regional $regionalMisfit s）';
  }

  @override
  String eventGlobalModelOnly({required Object misfit, required Object model}) {
    return '全球走時表 $model で決定：残差 $misfit s（地域モデルではいずれも決定できませんでした）';
  }

  @override
  String eventGlobalModelOutside({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '観測点が $chosenModel とほかの地域モデルの範囲外のため、全球走時表 $model で決定しました（残差 $misfit s）';
  }

  @override
  String eventGlobalStationsAdded({
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object of_,
  }) {
    return '全球観測点を $count 点追加しました（$min°–$max°）、方位カバー $bins/$of_';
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
    return '全球観測点を $count 点追加しました（$min°–$max°）、方位カバー $bins/$of_。$missing 点はデータがありませんでした';
  }

  @override
  String get eventGlobalStationsAllInScope => '見つかった全球観測点はすべて範囲に入っています';

  @override
  String eventGlobalStationsFailed({required Object text}) {
    return 'どの FDSN 観測点サービスにも接続できませんでした：$text';
  }

  @override
  String eventGlobalStationsFetchFailed({required Object text}) {
    return '全球観測点の波形を取得できませんでした：$text';
  }

  @override
  String get eventGlobalStationsNoData => '選んだ全球観測点にこのイベントの波形がありません';

  @override
  String get eventGlobalStationsNoFdsn =>
      'FDSN 観測点サービスがありません：FDSN ソースから過去データを取得するか、設定で FDSN ソースを有効にしてください';

  @override
  String eventGlobalStationsNone({required Object services}) {
    return 'FDSN 観測点サービス（$services）に震央から 2°–100° の全球広帯域観測点がありません';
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
    return '全球観測点を $count 点追加しました（$min°–$max°）、方位カバー $bins/$of_。$picked 点で P 波を読み取り、$model で震源を再決定しました';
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
    return '全球観測点を $count 点追加しました（$min°–$max°）、方位カバー $bins/$of_。$picked 点で P 波を読み取り（うち $again 点は新しい震源での再ピック）、$model で震源を再決定しました';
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
    return '全球観測点を $count 点追加しました（$min°–$max°）、方位カバー $bins/$of_。$missing 点はデータがありませんでした。$picked 点で P 波を読み取り、$model で震源を再決定しました';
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
    return '全球観測点を $count 点追加しました（$min°–$max°）、方位カバー $bins/$of_。$missing 点はデータがありませんでした。$picked 点で P 波を読み取り（うち $again 点は新しい震源での再ピック）、$model で震源を再決定しました';
  }

  @override
  String get eventGlobalStationsSuggest =>
      '全球走時表で決定：全球観測点を追加すると遠地マグニチュードの方位カバーを補えます';

  @override
  String get eventLoading => 'この時間帯のデータを読み込み中…';

  @override
  String get eventLocateFirst => '先に震源を決定してください';

  @override
  String eventLocatedFar({
    required Object far,
    required Object misfit,
    required Object model,
  }) {
    return '$model で決定しました。1000 km 以遠の到着 $far 個を含み、重みはピックの品質だけで決めています（残差 $misfit s）';
  }

  @override
  String get eventMagBoundCornerBelowBand =>
      '下限値：推定したコーナー周波数が使用帯域の下端にあります（最低使用周波数の 2 倍以下）';

  @override
  String get eventMagBoundMbBbSaturation => '下限値：広帯域 P 波速度は mB_BB 8.0 以上で飽和します';

  @override
  String get eventMagBoundMbSaturation => '下限値：短周期 P 波振幅は mb 6.0 以上で飽和します';

  @override
  String get eventMagBoundMjSaturation => '下限値：周期 5 秒の変位振幅は Mj 8.0 以上で飽和します';

  @override
  String get eventMagBoundMlSaturation => '下限値：Wood-Anderson 振幅は 6.5 以上で飽和します';

  @override
  String get eventMagBoundMs20Saturation =>
      '下限値：周期 20 秒の表面波振幅は Ms_20 8.0 以上で飽和します';

  @override
  String get eventMagBoundMsBbSaturation => '下限値：広帯域表面波速度は Ms_BB 8.0 以上で飽和します';

  @override
  String get eventMagBoundMwpSaturation => '下限値：P 波変位の積分値は Mwp 7.5 以上で飽和します';

  @override
  String get eventMagBoundPdSaturation =>
      '下限値：P 波 3 秒間の最大変位（Pd）は Mpd 6.0 以上で飽和します';

  @override
  String get eventMagBoundPlateauBelowBand =>
      '下限値：大半の観測点で最低推定周波数が下限の 0.2 Hz にあり、この規模の Brune コーナー周波数はその 2 倍より低いため、スペクトルの平坦部は帯域より低い周波数にあります';

  @override
  String get eventMagBoundSpectralSaturation =>
      '下限値：Brune スペクトルによる Mw は 6.0 以上で飽和します';

  @override
  String get eventMagBoundStressDropImplausible =>
      '下限値：推定したコーナー周波数から求まる応力降下量が 100 MPa を超えるため、このコーナーは震源のものではなく、スペクトルの平坦部は帯域より低い周波数にあります';

  @override
  String get eventMagDeepSource => '震源が 60 km より深いため、浅い地震向けの Mj の式は参考値です。';

  @override
  String get eventMagLowerBound =>
      '下限値：この手法は大地震で飽和するため、実際のマグニチュードはこれより大きい可能性があります';

  @override
  String get eventMagLowerBoundNote =>
      '≥ は下限値です。手法が飽和しているため、実際のマグニチュードはこれより大きい可能性があります。';

  @override
  String get eventMagMbBbNote =>
      'mB_BB は IASPEI（2013）の広帯域実体波マグニチュードです。上下動広帯域記録の P 波最大地動速度（0.2–30 秒）から求め、震央距離 20°–100° の観測点に適用します。';

  @override
  String get eventMagMbNote =>
      'mb は IASPEI（2013）の短周期実体波マグニチュードです。WWSSN 短周期上下動地震計を模擬した記録から周期 3 秒未満の P 波最大振幅を読み、震央距離 20°–100° の観測点に適用します。6 付近で飽和します。';

  @override
  String get eventMagMdNote => 'Md はコーダ継続時間から算出するため、計器応答は不要です。';

  @override
  String get eventMagMjNote =>
      'Mj は気象庁変位マグニチュード（坪井 1954）です。周期 5 秒の変位計を模擬した水平最大振幅から求め、日本のデータで校正されており、震央距離 2000 km までの浅い地震に適用します。';

  @override
  String get eventMagMs20Note =>
      'Ms_20 は IASPEI（2013）の周期 20 秒表面波マグニチュードです。WWSSN 長周期上下動地震計を模擬した記録から周期 18–22 秒のレイリー波振幅を読み、震央距離 20°–160° の観測点と深さ 60 km までの震源に適用します。';

  @override
  String get eventMagMsBbNote =>
      'Ms_BB は IASPEI（2013）の広帯域表面波マグニチュードです。上下動広帯域記録のレイリー波最大地動速度（3–60 秒）から求め、震央距離 2°–160° の観測点と深さ 60 km までの震源に適用します。';

  @override
  String get eventMagMwpNote =>
      'Mwp は P 波モーメントマグニチュード（Tsuboi et al. 1995）で、INGV の Early-est と同じ方法で求めます。広帯域上下動記録の P 波変位を積分した値の P から 120 秒以内（S より前）の最大値を用い、震央距離 5°–105° の観測点に Bernardi et al.（2015）の距離補正を加え、4 点以上の中央値をとります。約 7.5 以上では過小評価になります。';

  @override
  String get eventMagMwpdNote =>
      'Mwpd は継続時間・振幅モーメントマグニチュード（Lomax & Michelini 2009）で、INGV の Early-est と同じ方法で求めます。観測点ごとの震源継続時間 T0 を P 波の 1–5 Hz エンベロープから求め、T0 まで（S より前）の上下動 P 波変位の正と負の面積の大きい方から地震モーメントを求めます。震央距離 5°–90° の観測点に Bernardi et al.（2015）の距離補正と深さ補正を加え、T0 の中央値が 90 秒を超えると大地震補正も加え、4 点以上の中央値をとります。Early-est は Mwp と Mwpd がともに約 7.0 以上のときだけ用い、7.2 以上で優先します。';

  @override
  String get eventMagMwwNote =>
      'Mww は W 相モーメントマグニチュード（Kanamori & Rivera 2008）で、USGS と Duputel et al.（2012）と同じ方法で求めます。震央距離 5°–90° の広帯域観測点の上下動記録から P から P + 15 秒/度 × 震央距離までの W 相を取り出し、IRIS Syngine（PREM）のグリーン関数で偏差モーメントテンソルを逆解析し、発震機構も求めます。5 点以上が必要です。長周期の W 相は飽和しにくく、USGS は約 6 以上の地震の多くで Mww を代表値とします。';

  @override
  String get eventMagOutOfRegion =>
      '震央が台湾の外にあります。ML の式は台湾のデータで校正されているため、ML／ML* は参考値です。';

  @override
  String get eventMagOutOfRegionMj =>
      '震央が日本の外にあります。Mj（坪井の式）は日本のデータで校正されているため、参考値です。';

  @override
  String get eventMagReasonClipped => '波形クリップ／異常';

  @override
  String get eventMagReasonGreensFailed => 'グリーン関数を取得できません（IRIS Syngine）';

  @override
  String get eventMagReasonInsufficientWaveform => '波形長・データ不足';

  @override
  String get eventMagReasonLowSnr => 'S/N 比不足';

  @override
  String get eventMagReasonMissingBroadband3c => '広帯域3成分なし';

  @override
  String get eventMagReasonMissingHorizontal => '水平成分なし';

  @override
  String get eventMagReasonNoDataInWindow => '記録が測定時間窓より前に終わっています';

  @override
  String eventMagReasonNoDataInWindowDetail({required Object minutes}) {
    return '記録が測定時間窓より前に終わっています：地震発生から $minutes 分後までの記録が必要';
  }

  @override
  String get eventMagReasonNoGf => 'グリーン関数なし';

  @override
  String get eventMagReasonNoPPicks => 'P 波ピックなし';

  @override
  String get eventMagReasonNoResponse => '計器応答なし';

  @override
  String get eventMagReasonNoWaveforms => '利用可能な波形なし';

  @override
  String get eventMagReasonOutOfRange => '観測点が式の適用距離外';

  @override
  String eventMagReasonOutOfRangeDetail({required Object range}) {
    return '観測点が式の適用距離外（$range が必要）';
  }

  @override
  String get eventMagReasonPeriodOutOfRange => '周期がマグニチュードの適用範囲外';

  @override
  String eventMagReasonPeriodOutOfRangeDetail({required Object range}) {
    return '周期がマグニチュードの適用範囲外（$range）';
  }

  @override
  String eventMagReasonPoorFit({required Object misfit}) {
    return 'W 相のフィットが不十分（ミスフィット $misfit）';
  }

  @override
  String get eventMagReasonQualityFailed => '波形フィッティング未達';

  @override
  String get eventMagReasonRecordEndsEarly => '記録が短すぎます：信号の終わる前に切れています';

  @override
  String get eventMagReasonRecordEndsEarlyCoda => '記録が短すぎます：コーダの終わる前に切れています';

  @override
  String get eventMagReasonRecordEndsEarlyPeak => '記録が短すぎます：振幅が最大に達する前に切れています';

  @override
  String get eventMagReasonRecordStartsLate => '記録の開始が遅すぎます（トリガー記録）';

  @override
  String eventMagReasonRecordStartsLateDetail({required Object need}) {
    return '記録の開始が遅すぎます（トリガー記録）：P 波の $need 前から必要';
  }

  @override
  String eventMagReasonRecordTooShort({required Object time}) {
    return '$time にデータがそろいます';
  }

  @override
  String get eventMagReasonSaturated => '飽和、または記録長による制限';

  @override
  String get eventMagReasonSaturatedAboveLimit => '飽和（Md が 4.5 を超えるため不採用）';

  @override
  String get eventMagReasonSaturatedRecordLimited =>
      '記録長による制限（コーダが記録より長いため不採用）';

  @override
  String get eventMagReasonTooDeep => '震源が深すぎるため表面波マグニチュードは適用外';

  @override
  String eventMagReasonTooDeepDetail({required Object limit}) {
    return '震源が深すぎるため表面波マグニチュードは適用外（$limit が必要）';
  }

  @override
  String eventMagReasonTooFewStations({
    required Object min,
    required Object n,
  }) {
    return '観測点数不足 ($n/$min)';
  }

  @override
  String get eventMagReasonUnavailable => '未計算';

  @override
  String eventMagReasonWithStations({
    required Object reason,
    required Object stations,
  }) {
    return '$reason：$stations';
  }

  @override
  String get eventMagReasonWrongBand => '使用できる上下動地震計なし（帯域または計器の種類が不適合）';

  @override
  String eventMagWarningBelowLowerBound({
    required Object bound,
    required Object diff,
    required Object scale,
  }) {
    return '$scale の下限値 $bound より $diff 小さい';
  }

  @override
  String eventMagWarningFewStations({required Object n}) {
    return '観測点が少ない：$n 点';
  }

  @override
  String eventMagWarningMomentMismatch({
    required Object count,
    required Object diff,
    required Object median,
  }) {
    return '他のモーメントマグニチュード $count 個の中央値 $median と $diff 異なる';
  }

  @override
  String eventMagWarningNearRupture({
    required Object length,
    required Object magnitude,
    required Object n,
    required Object near,
  }) {
    return '$n 観測点中 $near 点が震央から破壊域の長さ以内（マグニチュード $magnitude で約 $length km）';
  }

  @override
  String eventMagWarningScatter({required Object n, required Object sigma}) {
    return '観測点間のばらつきが大きい：σ $sigma（$n 点）';
  }

  @override
  String eventMagWarningShortWindow({
    required Object duration,
    required Object n,
    required Object short,
  }) {
    return '近地 Mw：$n 観測点中 $short 点で S 波の時間窓が震源継続時間（$duration 秒）より短い';
  }

  @override
  String get eventMagWarningUnknown => 'この値は不正確な可能性があります';

  @override
  String eventMagWarningLabel({required Object reasons}) {
    return '不正確な可能性あり：$reasons';
  }

  @override
  String get eventMagWarningNote => '不正確な可能性あり。タップすると理由を表示します';

  @override
  String get eventMagWarningSep => '。';

  @override
  String get eventMagWarningTitle => '不正確な可能性あり';

  @override
  String get eventMagnitudesStale => '震源またはピックが変わったため、マグニチュードは古い可能性があります';

  @override
  String get eventMethodAi => 'AI ピック';

  @override
  String get eventMethodManual => '手動';

  @override
  String eventModelInRegion({required Object model, required Object region}) {
    return '$model（$region）';
  }

  @override
  String eventModelWithFar({required Object farModel, required Object model}) {
    return '$model（1000 km 以遠は $farModel）';
  }

  @override
  String eventModelWithTerms({required Object model}) {
    return '$model + 観測点補正';
  }

  @override
  String eventMwwSkipClipped({required Object n}) {
    return '$n 点で振り切れ';
  }

  @override
  String eventMwwSkipGaps({required Object n}) {
    return '$n 点の記録に欠測';
  }

  @override
  String eventMwwSkipGreensFailed({required Object n}) {
    return '$n 点でグリーン関数を取得できない';
  }

  @override
  String eventMwwSkipMedianScreen({required Object n}) {
    return '$n 点の振幅が中央値から外れすぎ';
  }

  @override
  String eventMwwSkipMisfitScreen({required Object n}) {
    return '$n 点のフィットが不十分';
  }

  @override
  String eventMwwSkipNoPTime({required Object n}) {
    return '$n 点で P 波到着時刻なし';
  }

  @override
  String eventMwwSkipNoPolesZeros({required Object n}) {
    return '$n 点の応答に極・零点がない（感度のみ）';
  }

  @override
  String eventMwwSkipNoResponse({required Object n}) {
    return '$n 点で計器応答なし';
  }

  @override
  String eventMwwSkipOutOfRange({required Object n}) {
    return '$n 点が 5°–90° の範囲外';
  }

  @override
  String eventMwwSkipRecordStartsLate({required Object n}) {
    return '$n 点の記録の開始が遅すぎる';
  }

  @override
  String eventMwwSkipRecordTooShort({required Object n}) {
    return '$n 点の記録が短すぎる';
  }

  @override
  String get eventMwwSkipSeparator => '、';

  @override
  String eventMwwSkipWrongBand({required Object n}) {
    return '$n 点が広帯域地震計でない';
  }

  @override
  String eventNeedPicks({required Object picks, required Object stations}) {
    return '震源決定には 3 観測点以上で 4 件以上のピックが必要です（現在 $picks 件・$stations 観測点）';
  }

  @override
  String get eventNoChannels => 'このイベントにチャンネルがありません';

  @override
  String eventNoData({required Object channels}) {
    return 'データのないチャンネル：$channels';
  }

  @override
  String eventNoEarthquake({required Object rejected}) {
    return 'この時間帯に地震は検出されませんでした（未関連のピック $rejected 件）';
  }

  @override
  String eventNoEarthquakeMissing({
    required Object channels,
    required Object rejected,
  }) {
    return 'この時間帯に地震は検出されませんでした（未関連のピック $rejected 件）。データのないチャンネル：$channels';
  }

  @override
  String get eventNoEventsDir => 'イベントフォルダが設定されていないため、保存も読み込みもできません';

  @override
  String get eventNoMagnitude => 'マグニチュードを計算できません：計器応答または振幅がありません';

  @override
  String get eventNoStationCoordinates => '観測点座標がないため震源を決定できません';

  @override
  String get eventNoStationsForTables => '走時表を作成できる観測点がありません';

  @override
  String eventNoSuchEvent({required Object id}) {
    return 'イベント $id が見つかりません';
  }

  @override
  String get eventNoSuchPick => 'そのピックは見つかりません';

  @override
  String get eventNothingToRedo => 'やり直す操作はありません';

  @override
  String get eventNothingToUndo => '元に戻す操作はありません';

  @override
  String get eventOpenAnalyzeWindow => '先に解析する時間帯を開いてください';

  @override
  String eventOpenFailed({required Object name, required Object text}) {
    return '$name を開けませんでした：$text';
  }

  @override
  String eventOpened({required Object name}) {
    return '$name を開きました';
  }

  @override
  String get eventOriginStale => 'ピックが変わったため、結果は古い可能性があります';

  @override
  String eventOtherModel({
    required Object chosenMisfit,
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return 'ピックによく合う他地域のモデル $model で決定しました：残差 $misfit s（$chosenModel $chosenMisfit s）';
  }

  @override
  String eventOtherModelOnly({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '他地域のモデル $model で決定：残差 $misfit s（$chosenModel では決定できませんでした）';
  }

  @override
  String eventOtherModelOutside({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '観測点が $chosenModel の範囲外のため、観測点の地域のモデル $model で決定しました（残差 $misfit s）';
  }

  @override
  String eventPickerModel({required Object path, required Object text}) {
    return '自動ピックモデルを読み込めません（$path）：$text';
  }

  @override
  String get eventPickerNotBuilt => 'ピッカーの準備ができていません';

  @override
  String eventPolarityCycle({required Object value}) {
    return '極性 $value（タップで ▲ ▼ ? を切り替え）';
  }

  @override
  String get eventRegionGeneric => '汎用';

  @override
  String get eventRegionGlobal => '全球';

  @override
  String get eventRegionIndia => 'インド';

  @override
  String get eventRegionItaly => 'イタリア';

  @override
  String get eventRegionJapan => '日本';

  @override
  String get eventRegionTaiwan => '台湾';

  @override
  String get eventRegionUsa => '米国';

  @override
  String get eventRelocate => '震源を再決定';

  @override
  String eventSaveFailed({required Object text}) {
    return '保存できませんでした：$text';
  }

  @override
  String eventSaved({required Object path}) {
    return '保存しました：$path';
  }

  @override
  String get eventTablesBuild => '作成';

  @override
  String eventUnknownCatalogId({required Object id}) {
    return 'カタログにこの地震はありません（$id）';
  }

  @override
  String eventUnknownModel({required Object name}) {
    return '不明な速度モデル：$name';
  }

  @override
  String get eventWaveformFitCcTip => '観測と理論の相関（CC）：0.6 以上 ✓、0.3 以上 ⚠、0.3 未満 ✕';

  @override
  String eventWaveformFitMeta({required Object hi, required Object lo}) {
    return '変位、振幅は観測点ごとに正規化 · $lo–$hi Hz';
  }

  @override
  String get eventWaveformFitNotSaved => '保存済みイベントにフィッティング波形がありません（震源の再決定で生成）。';

  @override
  String get eventWaveformFitObs => '観測';

  @override
  String eventWaveformFitRowTip({
    required Object az,
    required Object dist,
    required Object shift,
    required Object station,
  }) {
    return '$station：震央距離 $dist km、方位角 $az°、時間シフト $shift s';
  }

  @override
  String get eventWaveformFitSyn => '理論';

  @override
  String get eventWaveformFitTitle => '波形フィッティング';

  @override
  String get eventWaveformFitUnavailable => '波形フィッティングなし';

  @override
  String eventWeightCycle({required Object value}) {
    return '重み $value（タップで 0–4 を切り替え）';
  }

  @override
  String eventWphaseCentroidDepth({required Object depth}) {
    return 'セントロイド深さ $depth km';
  }

  @override
  String get eventWphaseLabel => 'W 相';

  @override
  String get eventWphaseMisfit => 'ミスフィット';

  @override
  String eventpanelBeachballLabel({
    required Object dip,
    required Object rake,
    required Object strike,
  }) {
    return '発震機構 NP1 $strike/$dip/$rake';
  }

  @override
  String get eventpanelCollapse => 'イベントパネルを折りたたむ';

  @override
  String eventpanelCopyPhases({
    required Object n,
    required Object p,
    required Object s,
  }) {
    return '${p}P/${s}S（$n 観測点）';
  }

  @override
  String eventpanelDepth({required Object depth}) {
    return '深さ $depth';
  }

  @override
  String eventpanelDepthFixed({required Object depth}) {
    return '$depth（固定）';
  }

  @override
  String get eventpanelDepthFixedHint => '観測点が震央から遠く深さを決められないため、深さを固定しました';

  @override
  String get eventpanelDepthFixedShort => '固定';

  @override
  String eventpanelDepthPhases({required Object depth}) {
    return '$depth（深さフェーズ）';
  }

  @override
  String get eventpanelDepthPhasesHint => '遠方の観測点の pP・sP 深さフェーズから求めた深さです';

  @override
  String eventpanelDepthPhasesMeasuredHint({
    required Object count,
    required Object error,
  }) {
    return '遠方の $count 観測点の pP・sP 深さフェーズから求めた深さ、±$error km';
  }

  @override
  String get eventpanelDepthPhasesShort => '深さフェーズ';

  @override
  String eventpanelDepthPrior({required Object depth}) {
    return '$depth（地域の既往深さ）';
  }

  @override
  String get eventpanelDepthPriorHint =>
      '観測点が震央から遠く到達時刻から深さを決められないため、この地域の過去の地震の深さの中央値を採用しました（ISC 既定深さ法）';

  @override
  String get eventpanelDepthPriorShort => '地域の既往深さ';

  @override
  String eventpanelDepthUser({required Object depth}) {
    return '$depth（手動固定）';
  }

  @override
  String get eventpanelDepthUserHint => '深さは手動で固定されています';

  @override
  String get eventpanelDepthUserShort => '手動固定';

  @override
  String get eventpanelDetails => '詳細パラメータ';

  @override
  String get eventpanelEmpty => '空';

  @override
  String get eventpanelExit => 'イベント終了';

  @override
  String get eventpanelExitTip => '現在のイベントを閉じて元のチャンネル表示に戻す';

  @override
  String get eventpanelExpand => 'イベントパネルを展開';

  @override
  String get eventpanelExport => '書き出し';

  @override
  String get eventpanelMenu => 'イベントメニュー';

  @override
  String get eventpanelNew => '新規イベント';

  @override
  String get eventpanelNoMagnitudeYet => 'マグニチュード未計算';

  @override
  String get eventpanelOpenSaved => '保存済みを開く…';

  @override
  String get eventpanelReference => 'カタログ参照';

  @override
  String get eventpanelSave => '保存';

  @override
  String get eventpanelSaved => '保存済み';

  @override
  String get eventpanelSettings => '震源設定';

  @override
  String get eventpanelTabArrivals => '到達';

  @override
  String get eventpanelTabOverview => '概要';

  @override
  String get eventpanelTabPicks => 'ピック';

  @override
  String get eventpanelTitle => 'イベント';

  @override
  String get eventpanelUnsaved => '未保存';

  @override
  String get eventsAssociateAll => 'すべて関連付け';

  @override
  String get eventsAuto => '自動';

  @override
  String get eventsBusy => '処理の実行中';

  @override
  String get eventsCatalog => 'カタログ';

  @override
  String get eventsChipStale => '古い';

  @override
  String get eventsChipUnlocated => '未決定';

  @override
  String get eventsClear => 'ワークスペースを空にする';

  @override
  String get eventsColMethod => '手法';

  @override
  String get eventsColProbability => '確率';

  @override
  String get eventsDeleteUnassociated => '未関連のピックをすべて削除';

  @override
  String get eventsDetected => '検出結果';

  @override
  String get eventsDetectedNone =>
      '地震はまだ検出されていません。波形を取得または読み込み、「自動ピック」をタップしてください。';

  @override
  String get eventsFitAll => '全期間';

  @override
  String get eventsFocusWave => 'この地震の波形にズーム';

  @override
  String get eventsList => 'イベント一覧';

  @override
  String eventsListSummary({required Object events}) {
    return '$events 件';
  }

  @override
  String get eventsMenu => 'イベント一覧メニュー';

  @override
  String eventsMultiCount({required Object n}) {
    return '$n 件の地震';
  }

  @override
  String get eventsNextEvent => '次の地震';

  @override
  String eventsPicksTip({required Object picks, required Object stations}) {
    return 'ピック $picks 件 · 観測点 $stations';
  }

  @override
  String get eventsPrevEvent => '前の地震';

  @override
  String get eventsRemoveAll => 'イベントとピックを削除';

  @override
  String get eventsRemoveKeep => 'イベントを削除（ピックは未関連に）';

  @override
  String get eventsRowMenu => 'イベントメニュー';

  @override
  String get eventsSaved => '保存済み';

  @override
  String get eventsSavedLoading => 'イベントフォルダを読み込み中…';

  @override
  String get eventsSavedNone => '保存済みのイベントはまだありません。';

  @override
  String eventsSavedPicks({required Object n}) {
    return '$n 件のピック';
  }

  @override
  String get eventsSavedRefresh => 'イベントフォルダを再読み込み';

  @override
  String eventsUnassociated({required Object count}) {
    return '未関連ピック $count 件';
  }

  @override
  String get eventsUnassociatedNone => '未関連のピックはありません';

  @override
  String get fileAppend => 'ファイルを追加';

  @override
  String get fileAppendTip =>
      '追加の波形ファイル（MiniSEED / SAC / SEG-Y / SU / JMA CSV / NIED CSV / TXT / CSV）を読み込んで結合します';

  @override
  String get fileEmptyHint =>
      'MiniSEED（.mseed/.seed）、SAC（バイナリ／ASCII）、SEG-Y / SU、気象庁強震 CSV（UTF-8 / Shift-JIS）、NIED K-NET/KiK-net CSV、ObsPy ASCII、CWA / GDMS TXT、CSV に対応。複数のファイルをまとめて選択するか、ほかのアプリからドラッグできます。';

  @override
  String get fileFitRange => '全範囲';

  @override
  String get fileFitRangeTip => '読み込んだ波形の全時間範囲に戻します';

  @override
  String get fileImport => '波形を読み込む';

  @override
  String get fileImportTip =>
      'ローカルの地震波形ファイル（MiniSEED / SAC / SEG-Y / SU / JMA CSV / NIED CSV / TXT / CSV）を開いて解析・震源決定を行います';

  @override
  String fileLoadedSummary({required Object channels, required Object files}) {
    return '$files ファイル · $channels チャンネル';
  }

  @override
  String get fileReplace => '置き換え';

  @override
  String get fileReplaceTip => '現在の波形をクリアして新しい波形ファイルを読み込みます';

  @override
  String get filesChoose => 'ファイルを選択…';

  @override
  String filesPickerFailed({required Object error}) {
    return 'ファイル選択を開けません：$error';
  }

  @override
  String filesReadFailed({required Object error, required Object name}) {
    return '「$name」を読み込めません：$error';
  }

  @override
  String get filesReading => 'ファイルを読み込み中…';

  @override
  String get filesSaveToDevice => 'デバイスに保存…';

  @override
  String filesSaved({required Object name}) {
    return '$name を保存しました';
  }

  @override
  String get filesShare => 'ファイルを共有…';

  @override
  String filesShareFailed({required Object error}) {
    return '共有できません：$error';
  }

  @override
  String get filesShareImage => '画像を共有…';

  @override
  String get filesShareLog => 'ログファイルを共有…';

  @override
  String filterBandpassHz({required Object high, required Object low}) {
    return 'バンドパス $low–$high Hz';
  }

  @override
  String get filterCausalShort => '片方向';

  @override
  String filterHighpassHz({required Object low}) {
    return 'ハイパス $low Hz';
  }

  @override
  String filterLowpassHz({required Object high}) {
    return 'ローパス $high Hz';
  }

  @override
  String get filterNone => 'フィルタなし';

  @override
  String filterOrderShort({required Object n}) {
    return '$n次';
  }

  @override
  String get filterZeroPhaseShort => '双方向';

  @override
  String get gestureArm => 'P または S、続けて波形をタップ';

  @override
  String get gestureArmDoes => 'ピックを配置';

  @override
  String get gestureBox => '長押ししてからドラッグ';

  @override
  String get gestureBoxDoes => 'ドラッグした時間範囲を拡大';

  @override
  String get gestureDoubleTapLabel => '行ラベルをダブルタップ';

  @override
  String get gestureDoubleTapLabelDoes => 'ヘリコーダに表示';

  @override
  String get gestureDragPick => '選択中のピックをドラッグ';

  @override
  String get gestureDragPickDoes => '到着時刻を移動';

  @override
  String get gestureHold => '1 本指で押し続ける';

  @override
  String get gestureHoldDoes => '十字線と値が指に追従';

  @override
  String get gestureLongPress => '動かさずに長押し';

  @override
  String get gestureLongPressDoes => '行・ピック・観測点のメニューを開く';

  @override
  String get gesturePan => '1 本指で左右にドラッグ';

  @override
  String get gesturePanDoes => '時間を前後に移動';

  @override
  String get gesturePinch => '2 本指でピンチ';

  @override
  String get gesturePinchDoes => '指の中心を基準に時間を拡大・縮小';

  @override
  String get gestureScroll => '1 本指で上下にドラッグ';

  @override
  String get gestureScrollDoes => '波形の行をスクロール';

  @override
  String get gestureTapLabel => '行ラベルをタップ';

  @override
  String get gestureTapLabelDoes => '行を選択・解除';

  @override
  String get gestureTapPick => 'ピックをタップ';

  @override
  String get gestureTapPickDoes => 'ピックを選択し、操作バーを表示';

  @override
  String get gestureTapPlot => '波形をタップ';

  @override
  String get gestureTapPlotDoes => 'その行だけを選択し、十字線をその時刻に残す';

  @override
  String get gestureTitle => 'ジェスチャー一覧';

  @override
  String heliAnalyzeSelection({required Object time}) {
    return '手動モードで $time を解析';
  }

  @override
  String get heliAtNow => 'すでに最新の時刻です';

  @override
  String get heliAxisMinutes => '分';

  @override
  String get heliBack => '全体の 1/4 さかのぼる';

  @override
  String get heliChannel => 'チャンネル';

  @override
  String get heliChannelNone => 'チャンネルを選択';

  @override
  String get heliClickHint => 'タップで時刻を選択 · ダブルタップで手動モードで解析';

  @override
  String get heliFilter => 'ヘリコーダのフィルタ（波形ペインとは別）';

  @override
  String get heliFollow => '選択行に追従';

  @override
  String get heliFollowTip => 'オンのとき、最初に選択した波形行のチャンネルを表示します';

  @override
  String get heliForward => '全体の 1/4 進む';

  @override
  String heliHeaderAmplitude({
    required Object clip,
    required Object half,
    required Object unit,
  }) {
    return '振幅 1行 ±$half $unit（±$clip でクリップ）';
  }

  @override
  String heliHeaderLine({required Object n}) {
    return '1行 $n 分';
  }

  @override
  String heliHours({required Object n}) {
    return '$n 時間';
  }

  @override
  String get heliLineLength => '1行の長さ';

  @override
  String heliMinutes({required Object n}) {
    return '$n 分';
  }

  @override
  String heliNoData({required Object channel}) {
    return '$channel はこの期間のデータがありません';
  }

  @override
  String get heliNow => '現在';

  @override
  String get heliNowTip => '現在に戻る';

  @override
  String get heliSpan => '全体の長さ';

  @override
  String get heliWaiting => 'チャンネルを選んでください。';

  @override
  String get historyAgo12h => '12時間前';

  @override
  String get historyAgo15m => '15分前';

  @override
  String get historyAgo1h => '1時間前';

  @override
  String get historyAgo24h => '24時間前';

  @override
  String get historyAgo30m => '30分前';

  @override
  String get historyAgo3h => '3時間前';

  @override
  String get historyDuration => '時間長';

  @override
  String get historyEtaEstimating => '残り時間を計算中…';

  @override
  String historyEtaMinutes({required Object m, required Object s}) {
    return '残り約 $m 分 $s 秒';
  }

  @override
  String historyEtaSeconds({required Object s}) {
    return '残り約 $s 秒';
  }

  @override
  String get historyEtaSoon => 'まもなく完了';

  @override
  String get historyFetch => '履歴取得';

  @override
  String get historyFitRangeTip => '取得した過去波形の全時間範囲に戻します';

  @override
  String historyLoadedSummary({required Object channels}) {
    return '履歴波形 · $channels チャンネル';
  }

  @override
  String get historyLoading => 'FDSN サーバーから過去波形を取得中…';

  @override
  String get historyLoadingShort => '取得中…';

  @override
  String get historyMapBoxSelect => '範囲選択';

  @override
  String get historyMapBoxTip => '地図上をドラッグして複数観測点を選択';

  @override
  String get historyMapHintBox => 'ドラッグで範囲内の観測点を選択・「範囲選択」を再度タップで移動モードへ';

  @override
  String get historyMapHintClick => '観測点をタップで選択／解除、「範囲選択」をタップしてドラッグでまとめて選択';

  @override
  String get historyMapLegendSelected => '選択中';

  @override
  String historyMapLegendVerified({required Object n}) {
    return '利用可能 ($n)';
  }

  @override
  String get historyMapResetView => '台湾';

  @override
  String get historyMapScanNone => 'この範囲・時間帯に波形がありません';

  @override
  String get historyMapScanning => 'スキャン中…';

  @override
  String historyMapSelectAvailable({required Object n}) {
    return '利用可能を全選択 ($n)';
  }

  @override
  String get historyMapViewJapan => '日本';

  @override
  String get historyMapZoomInHint => '対象地域（台湾・日本など）にズームすると利用可能な観測点を自動表示します';

  @override
  String get historyNoneLoaded => '履歴波形未取得';

  @override
  String get historyPickerList => '一覧';

  @override
  String get historyPickerMap => '地図';

  @override
  String get historyPickerMode => '選択モード';

  @override
  String get historyReasonEmpty => '時間窓内にサンプルなし';

  @override
  String get historyReasonError => 'エラー';

  @override
  String historyReasonHttp({required Object status}) {
    return 'HTTP $status';
  }

  @override
  String get historyReasonNoChannels => '観測点サービスに使えるチャンネルなし';

  @override
  String get historyReasonNoData => 'データなし';

  @override
  String historyReasonNoDataStatus({required Object status}) {
    return 'データなし（HTTP $status）';
  }

  @override
  String get historyReasonOk => 'データあり';

  @override
  String get historyReasonTimeout => 'タイムアウト';

  @override
  String get historyReasonTransport => '接続失敗';

  @override
  String historyReportFallback({required Object n}) {
    return '$n 観測点を他のソースから取得';
  }

  @override
  String historyReportMissing({required Object n}) {
    return '$n 観測点データなし';
  }

  @override
  String get historyReportNone => 'データなし';

  @override
  String get historyReportTip => '観測点ごとに試したソースと理由を表示';

  @override
  String historyReportTitle({
    required Object loaded,
    required Object requested,
  }) {
    return '取得結果 · $loaded/$requested 観測点にデータあり';
  }

  @override
  String historyReportVia({required Object source}) {
    return '$source から取得';
  }

  @override
  String get historySpan10m => '10 分';

  @override
  String get historySpan1h => '1 時間';

  @override
  String get historySpan2h => '2 時間';

  @override
  String get historySpan30m => '30 分';

  @override
  String get historySpan5m => '5 分';

  @override
  String get historySpan6h => '6 時間';

  @override
  String get historyStageDiscovering => '観測点・チャンネル一覧を取得中…';

  @override
  String get historyStageFallback => 'データのない観測点を他のソースから取得中…';

  @override
  String get historyStageResponses => '計器応答を取得中…';

  @override
  String get historyStartTime => '履歴開始時刻';

  @override
  String historyStationsBtn({required Object n}) {
    return '観測点 · $n';
  }

  @override
  String get historyStationsClear => 'クリア';

  @override
  String get historyStationsEmpty => '一致する観測点がありません';

  @override
  String get historyStationsNone => '観測点を選択';

  @override
  String get historyStationsRefresh => '観測点一覧を再読み込み';

  @override
  String get historyStationsSearch => 'ソース・観測点・名称を検索…';

  @override
  String get historyStationsSelectAll => 'すべて選択';

  @override
  String historyStationsSelectedSummary({
    required Object sources,
    required Object stations,
  }) {
    return '$sources ソースから $stations 観測点を選択中';
  }

  @override
  String get historyTimeQuick => 'クイック選択';

  @override
  String get historyTimeStepNext => '時間窓を後ろへ';

  @override
  String get historyTimeStepPrev => '時間窓を前へ';

  @override
  String get inputKeyboardOnly => 'ショートカットは、この端末に接続した外付けキーボードで使います。';

  @override
  String get inspectorBuildTables => '3次元走時表を作成';

  @override
  String get inspectorCopied => 'コピー済';

  @override
  String get inspectorCopySummary => '概要をコピー';

  @override
  String get inspectorDepth => '深さ';

  @override
  String get inspectorDmin => 'DMIN（最寄り観測点距離）';

  @override
  String get inspectorErh => 'ERH（水平誤差）';

  @override
  String get inspectorErz => 'ERZ（深さ誤差）';

  @override
  String get inspectorGap => 'GAP（方位ギャップ）';

  @override
  String get inspectorModel => '速度モデル';

  @override
  String get inspectorPhases => '相数';

  @override
  String get inspectorPickAuto => '自動';

  @override
  String get inspectorPickDelete => 'ピックを削除';

  @override
  String get inspectorQuality => '決定品質';

  @override
  String inspectorResultOrigin({
    required Object depth,
    required Object lat,
    required Object lon,
  }) {
    return '$lat N $lon E · 深さ $depth';
  }

  @override
  String inspectorResultPicks({
    required Object picks,
    required Object stations,
  }) {
    return '$picks 件 · $stations 観測点';
  }

  @override
  String get inspectorRms => 'RMS 残差';

  @override
  String get inspectorRunAuto => '自動ピック';

  @override
  String get inspectorShowOnMap => '地図で表示';

  @override
  String get inspectorStationTerms => '観測点補正';

  @override
  String get inspectorStations => '観測点数';

  @override
  String get inspectorStepLocate => '震源決定';

  @override
  String get inspectorStepMagnitude => 'マグニチュード';

  @override
  String get inspectorStepPick => 'ピック';

  @override
  String inspectorTablesFailed({required Object failed}) {
    return '$failed 観測点で失敗';
  }

  @override
  String get inspectorTablesNeeded => '走時表が未作成のため、1次元モデルで震源決定します';

  @override
  String inspectorTablesProgress({
    required Object ready,
    required Object requested,
  }) {
    return '走時表: $requested 観測点中 $ready 観測点完了';
  }

  @override
  String get inspectorUnreliableErrors => '信頼できない決定：誤差を求められません';

  @override
  String get inspectorUnreliableRms => '信頼できない決定：RMS が大きすぎます';

  @override
  String get inspectorVelocityModel => '速度モデル';

  @override
  String get intakeDeskRelease => 'ドロップして波形ファイルを読み込みます。応答ファイルは続けて一時使用か保存かを選びます';

  @override
  String intakeFailed({required Object error}) {
    return 'ファイルを受け取れません：$error';
  }

  @override
  String intakeFolderUnreadable({required Object name}) {
    return 'ドロップしたフォルダ「$name」を読み込めません。中のファイルをドラッグしてください';
  }

  @override
  String intakeTooMuch({required Object files, required Object megabytes}) {
    return 'ファイルが多すぎるか大きすぎるため、何も読み込みませんでした。一度に $files 個、合計 $megabytes MB までです。';
  }

  @override
  String get jobAssociating => 'イベントを関連付け中';

  @override
  String get jobCancel => 'キャンセル';

  @override
  String get jobCentroid => 'セントロイド深さを探索中';

  @override
  String jobChannels({required Object done, required Object total}) {
    return '$done / $total チャンネル';
  }

  @override
  String get jobDepthPhases => '深さフェーズを重合中';

  @override
  String get jobFarPicking => '遠方観測点をピック中';

  @override
  String get jobFarRepicking => '新しい震源で遠方観測点を再ピック中';

  @override
  String get jobGlobalAdding => '全球観測点を追加中';

  @override
  String get jobGlobalQuery => '全球観測点を検索中';

  @override
  String get jobGreens => 'グリーン関数';

  @override
  String get jobLoading => '波形を読み込み中';

  @override
  String get jobLocating => '震源決定中';

  @override
  String get jobMagnitudes => 'マグニチュード計算中';

  @override
  String get jobModel => '自動ピックモデルを読み込み中';

  @override
  String get jobPicking => '自動ピック中';

  @override
  String jobStations({required Object done, required Object total}) {
    return '$done / $total 観測点';
  }

  @override
  String get keysAssociate => '強調中のピックを現在のイベントに追加';

  @override
  String get keysBack => '前の時間窓に戻る';

  @override
  String get keysClickToRecord => 'クリックしてショートカットを記録';

  @override
  String keysConflict({required Object action, required Object key}) {
    return '「$key」は「$action」に割り当て済みです。別のキーを選んでください。';
  }

  @override
  String get keysCustomised => 'カスタム';

  @override
  String get keysDelete => '強調中のピックを削除';

  @override
  String get keysEscape => 'メニュー／ダイアログを閉じる → ドラッグ取消 → P/S 解除 → 選択解除';

  @override
  String get keysFilter => 'フィルタ オン／オフ';

  @override
  String get keysGoto => '時刻へ移動';

  @override
  String get keysGroupGlobal => '全体';

  @override
  String get keysGroupHelicorder => 'ヘリコーダ';

  @override
  String get keysGroupWave => '波形ペイン';

  @override
  String get keysHeliNow => '現在に戻る';

  @override
  String get keysHeliScrollLeft => '総時間の 1/4 戻る';

  @override
  String get keysHeliScrollRight => '総時間の 1/4 進む';

  @override
  String get keysKindParticle => '選択行を粒子軌跡に';

  @override
  String get keysKindSpectra => '選択行をスペクトルに';

  @override
  String get keysKindSpectrogram => '選択行をスペクトログラムに';

  @override
  String get keysKindWave => '選択行を波形に';

  @override
  String get keysLive => 'ライブに戻る';

  @override
  String get keysNew => '空のイベントを追加して現在のイベントにする';

  @override
  String get keysPanLeft => '20% 戻る';

  @override
  String get keysPanRight => '20% 進む';

  @override
  String get keysPickP => '十字線の位置に P 波を配置';

  @override
  String get keysPickS => '十字線の位置に S 波を配置';

  @override
  String get keysPolarityDown => '強調中ピックの極性：下 ▼';

  @override
  String get keysPolarityUnknown => '強調中ピックの極性：不明 ?';

  @override
  String get keysPolarityUp => '強調中ピックの極性：上 ▲';

  @override
  String get keysRecordHint => 'キー欄をクリックして記録、Esc でキャンセルします。';

  @override
  String get keysRecording => 'キーを入力…';

  @override
  String get keysRecordingTip => '新しいキーの組み合わせを押すか Esc でキャンセル';

  @override
  String get keysRedo => 'やり直し';

  @override
  String get keysResetAll => 'すべて既定に戻す';

  @override
  String get keysResetOne => '既定に戻す';

  @override
  String get keysSave => 'イベントを保存';

  @override
  String get keysSelectAll => '全行を選択';

  @override
  String get keysSelectDown => '次の行を選択';

  @override
  String get keysSelectUp => '前の行を選択';

  @override
  String get keysSettings => '設定';

  @override
  String get keysShortcuts => 'ショートカット一覧';

  @override
  String get keysUnassociate => '強調中のピックをイベントから外す';

  @override
  String get keysUndo => '元に戻す（ピック・震源・マグニチュード）';

  @override
  String get keysWeight => '強調中ピックの重み 0–4';

  @override
  String get keysZoomIn => '中央を基準に ×2 拡大';

  @override
  String get keysZoomOut => '中央を基準に ×2 縮小';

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
  String get liveAlertLabel => '地震アラート';

  @override
  String liveAlertMoreTip({required Object n}) {
    return 'ほかに $n 件のアラート。閉じると次を表示';
  }

  @override
  String get liveAlertReview => 'レビュー';

  @override
  String get liveAlertReviewTip => 'レビュー画面でこのイベントを開く';

  @override
  String get liveEventsDetails => '詳細';

  @override
  String get liveEventsFilter => 'イベントの種類';

  @override
  String liveEventsGroupError({required Object group, required Object text}) {
    return '$group：$text';
  }

  @override
  String get liveEventsGroupSaved => '保存済み';

  @override
  String get liveEventsNoneSelected => 'リストのイベントをタップすると概要を表示します';

  @override
  String get liveEventsReview => 'レビュー';

  @override
  String get liveEventsReviewTip => 'レビューデスクでこのイベントを開く';

  @override
  String get liveEventsReviewed => 'レビュー済み';

  @override
  String get liveEventsReviewedTip => 'レビュー済み：この自動イベントはレビューして保存済みです';

  @override
  String get liveHealthClearTip => 'もう一度タップするとすべての観測点を表示';

  @override
  String get liveHealthDanger => '異常';

  @override
  String liveHealthFilterTip({required Object state}) {
    return '「$state」の観測点だけ表示';
  }

  @override
  String get liveHealthLabel => '観測点の状態';

  @override
  String liveHealthLag({required Object s}) {
    return '遅延 $s s';
  }

  @override
  String get liveHealthNone => 'データなし';

  @override
  String get liveHealthOk => '正常';

  @override
  String get liveHealthWarn => '注意';

  @override
  String get liveShellOpenReview => 'レビューデスクを開く';

  @override
  String get liveShellOpenReviewTip =>
      'レビューデスクを開き、過去波形の取得やファイル読み込みのうえ、ピック・震源決定・マグニチュード計算を行います（リアルタイム監視は継続）';

  @override
  String get liveShellRoleTip => 'リアルタイム監視：ストリーム、自動監視、警報。編集はレビューデスクで行います';

  @override
  String get logAll => 'すべて';

  @override
  String get logAutoscroll => '自動スクロール';

  @override
  String get logClear => 'クリア';

  @override
  String get logCopied => 'コピー済';

  @override
  String get logCopy => 'コピー';

  @override
  String get logEmpty => 'メッセージはありません。';

  @override
  String logFailed({required Object error}) {
    return 'ログを取得できません: $error';
  }

  @override
  String get logHeader => '実行ログ';

  @override
  String get logHint => '行を長押しするとコピーできます。パスワードとトークンは伏せられます。';

  @override
  String get logOpenFolder => 'ログフォルダを開く';

  @override
  String get logSearch => 'モジュール・メッセージを検索…';

  @override
  String get logShareNone => 'ログファイルはまだありません';

  @override
  String get mapAutoHint => 'タップでこの自動イベントを開く';

  @override
  String get mapBase => 'ベースマップ';

  @override
  String get mapBaseStandard => '標準';

  @override
  String get mapBaseStreets => '街路';

  @override
  String get mapBaseTerrain => '地形';

  @override
  String get mapCatalogHint => 'タップでこの地震を読み込む';

  @override
  String get mapFitEvent => 'イベント';

  @override
  String get mapFitEventTip => '震源へ移動（震源がなければカタログの参照位置）';

  @override
  String get mapFitStations => '全観測点';

  @override
  String get mapFitStationsTip => 'すべての観測点を表示';

  @override
  String mapIntensityCaption({
    required Object end,
    required Object measured,
    required Object start,
    required Object total,
  }) {
    return '$start–$end · $measured/$total 観測点で計測';
  }

  @override
  String mapIntensityError({required Object error}) {
    return '震度を計算できませんでした：$error';
  }

  @override
  String mapIntensityProgress({required Object done, required Object total}) {
    return '観測点を計算中 $done/$total';
  }

  @override
  String get mapIntensityReading => '震度を計算中…';

  @override
  String get mapIntensityWindowTooLong =>
      '時間窓が 30 分を超えています。範囲を狭めてから震度を計算してください';

  @override
  String get mapLegend => '凡例';

  @override
  String get mapLegendAuto => '自動検知：確定・更新中';

  @override
  String get mapLegendAutoNewest => '最新の自動検知';

  @override
  String mapLegendBelowScale({required Object step}) {
    return '$step 未満';
  }

  @override
  String get mapLegendCatalog => 'カタログ地震';

  @override
  String get mapLegendCircleP => 'P 到達定位円';

  @override
  String get mapLegendCircleS => 'S 到達定位円';

  @override
  String get mapLegendErh => '水平誤差（ERH）';

  @override
  String get mapLegendEvent => '現在のイベント';

  @override
  String get mapLegendEvents => 'イベント';

  @override
  String get mapLegendReference => 'カタログの震源';

  @override
  String get mapLegendSize => 'マグニチュード（円の大きさ）';

  @override
  String get mapLegendSource => '現在のイベントの元';

  @override
  String get mapLegendStationHidden => '波形行なし';

  @override
  String get mapLegendStationMag => 'マグニチュード計算に使用';

  @override
  String get mapLegendStationShown => '波形行あり';

  @override
  String get mapLegendStationUsed => '震源決定に使用';

  @override
  String get mapLegendStations => '観測点';

  @override
  String get mapLegendWorkspace => 'その他のイベント';

  @override
  String get mapMode => '地図モード';

  @override
  String get mapModeIntensity => '震度';

  @override
  String get mapModeLocate => '震源決定';

  @override
  String get mapNoChannels => 'チャンネルなし';

  @override
  String get mapNoEvent => '震源もカタログ参照もまだありません';

  @override
  String get mapNoStations => '観測点の位置がまだありません';

  @override
  String get mapScale => '震度階級';

  @override
  String get mapScaleCsis => '中国 CSIS 烈度';

  @override
  String get mapScaleCwa => '台湾 CWA 2020';

  @override
  String get mapScaleCwaOld => 'CWA 旧基準（2020 年以前）';

  @override
  String get mapScaleJma => '日本 JMA 震度';

  @override
  String get mapScaleLpgm => '長周期地震動階級';

  @override
  String get mapScaleMmi => '米国 USGS MMI';

  @override
  String get mapShareCopiedNotice => '1920×1080 震度分布図 PNG をクリップボードにコピーしました。';

  @override
  String get mapShareHint => '純 Rust ヘッドレス描画（選択中の震度階級で、時間窓内の各観測点の震度を描画）。';

  @override
  String get mapShareIntensity => '震度分布図を共有';

  @override
  String get mapShareIntensityEmpty => 'この時間窓で震度を計測した観測点はありません';

  @override
  String get mapShareIntensityReading => '震度を計算中です。観測点で計測できてから共有できます';

  @override
  String get mapShareIntensityTip => '表示中の震度分布図を 1920×1080 画像として共有';

  @override
  String get mapShareRendering => '高解像度の震度分布図を描画中…';

  @override
  String get mapShareSavedNotice => '震度分布図を保存しました。';

  @override
  String get mapShareTitle => '震度分布図の画像を共有';

  @override
  String get mapShowCatalog => 'カタログ地震';

  @override
  String get mapShowCircles => '震源円';

  @override
  String get mapShowLabels => '観測点コード';

  @override
  String get mapStationAnomaly => '異常観測点（除外）';

  @override
  String get mapStationHint => 'タップで上下動成分を追加・削除、長押しでメニュー';

  @override
  String get mapStationLocateUsed => '震源決定に使用';

  @override
  String get mapStationMagUsed => 'マグニチュード計算に使用';

  @override
  String get mapStationUnused => '未使用';

  @override
  String mapTipIntensity({
    required Object class_,
    required Object scale,
    required Object value,
  }) {
    return '$scale：$class_（$value）';
  }

  @override
  String mapTipPeaks({required Object pga, required Object pgv}) {
    return 'PGA $pga gal · PGV $pgv cm/s';
  }

  @override
  String mapTipPeaksSingleAxis({required Object pga, required Object pgv}) {
    return '単成分 PGA $pga gal · PGV $pgv cm/s';
  }

  @override
  String mapTipSva({required Object value}) {
    return 'Sva $value cm/s';
  }

  @override
  String get mapWorkspaceCurrent => '現在のイベント';

  @override
  String get mapWorkspaceHint => 'タップで現在のイベントにする';

  @override
  String get modeAnalyzeInManual => '手動モードで再解析';

  @override
  String get modeAnalyzeWindowManual => 'この時間帯を手動モードで解析…';

  @override
  String get modeFile => 'ファイル';

  @override
  String get modeHistory => '履歴';

  @override
  String get modeManual => '手動';

  @override
  String get modeManualEmptyTitle => '手動解析モード';

  @override
  String monitorAlertDepth({required Object km}) {
    return '深さ $km km';
  }

  @override
  String monitorAlertTitle({required Object mag}) {
    return '$mag 自動震源決定';
  }

  @override
  String get monitorControlTip => '自動監視：タップで状態表示・開始・停止';

  @override
  String get monitorCycleMs => '周期の所要時間';

  @override
  String get monitorDelete => '自動イベントを削除';

  @override
  String get monitorDeleteBody =>
      'この自動イベントを削除しますか？一覧の記録と対応する XML 震源ファイルが完全に削除され、元に戻せません。';

  @override
  String get monitorDeleteConfirm => '削除';

  @override
  String get monitorDeleteTitle => '自動イベントの削除';

  @override
  String get monitorDepth => '深さ';

  @override
  String get monitorEventsToday => '今日のイベント数';

  @override
  String get monitorInvalidInteger => '整数を入力してください';

  @override
  String get monitorInvalidNumber => '数値を入力してください';

  @override
  String monitorInvalidRange({required Object max, required Object min}) {
    return '$min〜$max の範囲で入力してください';
  }

  @override
  String monitorInvalidStation({required Object code}) {
    return '「$code」は NET.STA 形式の観測点コードではありません';
  }

  @override
  String monitorInvalidWindowStep({required Object min}) {
    return '周期の 2 倍以上にしてください（$min 秒）';
  }

  @override
  String get monitorLabel => '自動監視';

  @override
  String get monitorLag => '遅延';

  @override
  String get monitorLastCycle => '前回の周期';

  @override
  String get monitorNone => '自動イベントはまだありません';

  @override
  String get monitorNoneHint => '上部バーの「自動監視」で開始すると、リアルタイムデータから地震を自動で震源決定します。';

  @override
  String get monitorNotReported => 'エンジンからまだ監視状態の報告がありません';

  @override
  String get monitorOpenFolder => '自動イベントフォルダを開く';

  @override
  String get monitorOpenHint => 'タップで現在のイベントとして開く';

  @override
  String get monitorPicks10m => '直近 10 分のピック数';

  @override
  String monitorPicksTip({required Object picks, required Object stations}) {
    return 'ピック $picks 件 · 観測点 $stations';
  }

  @override
  String get monitorQuality => '決定品質';

  @override
  String get monitorReplay => '再生中';

  @override
  String get monitorReplayWindow => '再生範囲';

  @override
  String get monitorStart => '開始';

  @override
  String get monitorStateError => 'エラー';

  @override
  String get monitorStateNoData => '観測点不足';

  @override
  String get monitorStateRunning => '稼働中';

  @override
  String get monitorStateStopped => '停止中';

  @override
  String get monitorStations => '監視観測点';

  @override
  String get monitorStatusFinal => '確定';

  @override
  String monitorStatusOpen({required Object revision}) {
    return '更新中 r$revision';
  }

  @override
  String get monitorStatusWithdrawn => '取消';

  @override
  String get monitorStop => '停止';

  @override
  String get monitorToastClose => '閉じる';

  @override
  String get monitorUnread => '前回見た後に変更あり';

  @override
  String get notifyGone => '自動イベントにこの地震はもうありません。削除されたか、保存期間を過ぎた可能性があります。';

  @override
  String get notifyNoAnswer => 'エンジンが応答しません。しばらくしてから自動イベントの一覧で開いてください。';

  @override
  String get notifyOpenFailed => 'この地震を開けませんでした';

  @override
  String get panelChannels => '観測点';

  @override
  String panelCloseNamed({required Object name}) {
    return '「$name」パネルを閉じる';
  }

  @override
  String get panelCollapse => 'パネルを閉じる';

  @override
  String get panelExpand => 'パネルを開く';

  @override
  String get panelHelicorder => 'ヘリコーダ';

  @override
  String get panelLog => 'ログ';

  @override
  String get panelMap => '地図';

  @override
  String panelOpenNamed({required Object name}) {
    return '「$name」パネルを開く';
  }

  @override
  String get panelResize => 'ドラッグしてパネルの幅を調整';

  @override
  String get panelTapToClose => 'タップしてパネルを閉じる';

  @override
  String get pickAssociate => '現在のイベントに追加';

  @override
  String pickEvent({required Object number}) {
    return 'イベント #$number';
  }

  @override
  String pickSwitchEvent({required Object number}) {
    return 'イベント #$number に切り替え';
  }

  @override
  String pickTip({
    required Object method,
    required Object owner,
    required Object probability,
  }) {
    return '$owner · $method · 確率 $probability';
  }

  @override
  String get pickUnassociate => 'イベントから外す';

  @override
  String get pickUnassociated => '未関連';

  @override
  String get pickbarDeselect => '選択を解除';

  @override
  String get pickbarDragHint => '選択中のマーカーをドラッグすると到着時刻を動かせます';

  @override
  String pickbarEarlier({required Object step}) {
    return '$step 秒早める';
  }

  @override
  String pickbarLater({required Object step}) {
    return '$step 秒遅らせる';
  }

  @override
  String get pickbarSelectHint => '波形上のピックをタップすると編集できます';

  @override
  String pickbarSelected({
    required Object phase,
    required Object station,
    required Object time,
  }) {
    return '$station の $phase を選択中、$time';
  }

  @override
  String get pickbarTitle => 'ピックの操作';

  @override
  String pickbarWeightValue({required Object n}) {
    return '重み $n';
  }

  @override
  String get qcReasonBaselineDrift => '長時間ベースラインドリフト';

  @override
  String get qcReasonClipped => '波形クリップ飽和';

  @override
  String get qcReasonDeadChannel => '無信号／異常チャンネル';

  @override
  String get qcReasonTeleseismic => '遠地地震の長周期波（機器は正常）';

  @override
  String get responsesClear => 'すべて削除';

  @override
  String get responsesClearConfirm => '削除を確定';

  @override
  String get responsesDeleteEpoch => 'この期間を削除';

  @override
  String get responsesDropHint => 'ファイルやフォルダをドロップして計器応答をインポート（重複期間は上書き）';

  @override
  String get responsesEpochOpen => '現在';

  @override
  String get responsesImport => 'ファイルを追加';

  @override
  String get responsesImportFolder => 'フォルダを追加';

  @override
  String responsesImportResult({
    required Object added,
    required Object files,
    required Object replaced,
  }) {
    return 'インポート完了：$files 件スキャン · 新規 $added · 上書き $replaced';
  }

  @override
  String responsesInventoryBadge({
    required Object epochs,
    required Object stations,
  }) {
    return '応答DB：$stations 観測点 · $epochs 期間';
  }

  @override
  String responsesLastImport({
    required Object added,
    required Object files,
    required Object replaced,
  }) {
    return '直近インポート：$files 件スキャン · 新規 $added · 上書き $replaced';
  }

  @override
  String get responsesSearchEmpty => '一致する応答データがありません';

  @override
  String get responsesSearchPlaceholder => '観測網・観測点・チャンネル・ソースを検索…';

  @override
  String get responsesSectionHint =>
      'SEED RESP・SeisComP XML・StationXML をインポートできます。同一（チャンネル・開始時刻）は自動上書きします。';

  @override
  String get responsesSectionTitle => '計器応答ライブラリ';

  @override
  String responsesSummaryCounts({
    required Object channels,
    required Object epochs,
    required Object stations,
  }) {
    return '$stations 点 · $channels ch · $epochs 期間';
  }

  @override
  String get responsesTemporaryBadge => '一時';

  @override
  String responsesTemporaryCounts({required Object epochs}) {
    return 'ほかに一時 $epochs 期間';
  }

  @override
  String get responsesTemporaryRemove => '削除';

  @override
  String get responsesTemporaryRemoveAll => 'すべて削除';

  @override
  String get responsesTemporaryResponse => '一時応答';

  @override
  String get responsesTemporarySave => '保存';

  @override
  String get responsesTemporarySaveAll => 'すべて保存';

  @override
  String get responsesTemporaryTitle => '一時使用中（QuakeNeko 終了時に削除）';

  @override
  String responsesUseFiles({required Object count, required Object names}) {
    return '応答ファイル $count 件：$names';
  }

  @override
  String get responsesUseSaved => '応答ライブラリに保存';

  @override
  String get responsesUseSavedHint => '今後も毎回使われます。設定 › 計器応答 で管理できます。';

  @override
  String get responsesUseTemporary => '一時的に使う';

  @override
  String get responsesUseTemporaryHint =>
      '今回の起動中だけ有効です。QuakeNeko を終了すると自動で削除され、応答ライブラリには書き込まれません。';

  @override
  String get responsesUseTitle => 'これらの計器応答をどう使いますか？';

  @override
  String get reviewInspectorNoOrigin => '震源未決定';

  @override
  String get reviewInspectorSummary => '概要';

  @override
  String get reviewShellByDistance => '震央距離順';

  @override
  String get reviewShellDataTab => 'データ';

  @override
  String get reviewShellEmptyHint =>
      '左の「データ」で過去波形を取得するか、MiniSEED / SAC / SEG-Y / TXT / CSV ファイルを読み込むか、ドラッグしてください。';

  @override
  String get reviewShellRole => 'レビュー';

  @override
  String get reviewShellRoleReference => 'カタログ地震のマグニチュード（参考）。このデスクではまだ算出していません';

  @override
  String get reviewShellRoleTip =>
      'レビューデスク：イベントのデータを読み込み、ピック・震源決定・マグニチュード計算・保存を行います';

  @override
  String reviewShellScopeAuto({required Object id}) {
    return '自動イベント $id';
  }

  @override
  String reviewShellScopeCatalog({required Object id}) {
    return 'カタログ地震 $id';
  }

  @override
  String get reviewShellScopeFailed => '取得失敗';

  @override
  String reviewShellScopeLoading({
    required Object done,
    required Object percent,
    required Object total,
  }) {
    return '取得中 $done / $total · $percent%';
  }

  @override
  String get reviewShellScopeNone => 'データ未読み込み';

  @override
  String get reviewShellScopeQuery => '履歴クエリ';

  @override
  String reviewShellScopeSaved({required Object id}) {
    return '保存済みイベント $id';
  }

  @override
  String get reviewShellScopeTip =>
      'このレビューデスクで読み込んだデータ。タップで「データ」タブを開き、取得や読み込みを行います';

  @override
  String get reviewDeskClose => 'レビューデスクを閉じる';

  @override
  String reviewDeskFailed({required Object error}) {
    return 'エンジンに拒否されました：$error';
  }

  @override
  String get reviewDeskFailedTitle => 'レビューデスクを使用できません';

  @override
  String get reviewDeskMapHint => '観測点をタップして選択、もう一度タップで解除';

  @override
  String get reviewDeskOpening => 'レビューデスクを開いています…';

  @override
  String get reviewDeskProbeFailed => 'どのデータソースからも応答がありません。接続を確認して再試行してください。';

  @override
  String get reviewDeskUnsavedClose => 'レビューデスクを閉じると、これらの変更は失われます。';

  @override
  String get reviewDeskWindowAtNow => '時間範囲の終わりは現在です';

  @override
  String get settingsAboutCommit => 'コミット';

  @override
  String get settingsAboutData => 'データ・モデル・フォント';

  @override
  String get settingsAboutDataHint =>
      'QuakeNeko が使っているものと、それぞれの利用条件です。タップすると出典を開きます。';

  @override
  String get settingsAboutEngine => 'エンジン';

  @override
  String get settingsAboutFonts => 'レポート画像のフォント';

  @override
  String get settingsAboutLicense =>
      'GNU Affero General Public License バージョン 3（AGPL-3.0-only）のもとで公開されている自由ソフトウェアです。';

  @override
  String get settingsAboutLicenseText => 'ライセンス全文';

  @override
  String get settingsAboutLicenseTitle => 'ライセンス';

  @override
  String settingsAboutLinkFailed({required Object error}) {
    return 'リンクを開けませんでした: $error';
  }

  @override
  String get settingsAboutMaps => '地図';

  @override
  String get settingsAboutPackages => 'パッケージのライセンス';

  @override
  String get settingsAboutPicking => '自動検測と深さ';

  @override
  String get settingsAboutSource => 'ソースコード';

  @override
  String get settingsAboutVelocity => '速度構造と走時表';

  @override
  String get settingsBackgroundRun => 'バックグラウンド動作';

  @override
  String get settingsBackgroundRunLabel => 'ウィンドウを閉じたときトレイで監視を継続';

  @override
  String get settingsBackgroundRunTip =>
      'メインウィンドウを閉じてもバックグラウンドで監視を続けます。トレイアイコンから再表示・終了できます。';

  @override
  String get settingsBackupNothingTicked => '先に項目を 1 つ以上選んでください';

  @override
  String settingsBackupShared({required Object name, required Object size}) {
    return '$name を書き出しました（$size）';
  }

  @override
  String get settingsCatAbout => 'このアプリについて';

  @override
  String get settingsCatBackup => 'バックアップ';

  @override
  String get settingsCatDiscord => 'Discord 通知';

  @override
  String get settingsCatDisplay => '表示・波形';

  @override
  String get settingsCatGeneral => '一般';

  @override
  String get settingsCatMonitor => '自動監視';

  @override
  String get settingsCatSources => 'データソース';

  @override
  String get settingsCatTime => '時刻・通信';

  @override
  String get settingsDensity => '表示密度';

  @override
  String get settingsDensityCompact => 'コンパクト';

  @override
  String get settingsDensitySpacious => 'ゆったり';

  @override
  String get settingsDensityStandard => '標準';

  @override
  String get settingsDensityTip =>
      '文字、ボタン、リスト行、波形ラベルの大きさ。コンパクトは最も多く表示し、標準はタップしやすく、ゆったりはタブレットやプレゼンに向きます';

  @override
  String get settingsEventFolder => 'イベントフォルダ';

  @override
  String get settingsHardwareAcceleration => 'ハードウェアアクセラレーション';

  @override
  String get settingsHardwareAccelerationLabel => 'GPU ハードウェアアクセラレーションを有効にする';

  @override
  String get settingsHardwareAccelerationRestart => '変更を完全に反映するには再起動が必要です';

  @override
  String get settingsHardwareAccelerationTip =>
      '波形・スペクトログラム・地図の描画に GPU を使用します（既定で有効）。表示不具合がある場合はオフにしてください。';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageSystem => 'システムに合わせる';

  @override
  String get settingsLogFolder => 'ログフォルダ';

  @override
  String get settingsLogRotationHint =>
      '毎日または 10 MB ごとに新しいファイル、直近 7 日間（最大 30 ファイル）保持';

  @override
  String get settingsMonitor => '自動監視';

  @override
  String get settingsMonitorAdvanced => '詳細';

  @override
  String get settingsMonitorAutostart => '起動時に自動で開始';

  @override
  String get settingsMonitorExclude => '除外する観測点';

  @override
  String get settingsMonitorExcludeHint =>
      'カンマ区切りの NET.STA（例：TW.NACB, IU.TATO）';

  @override
  String get settingsMonitorPopup => '自動震源決定時にシステム通知を出す';

  @override
  String get settingsMonitorPopupTip =>
      '新しい地震が通知しきい値に達するとシステム通知を出し、アプリの外でも気づけます。最初にシステムが許可を求めます。';

  @override
  String get settingsMonitorSound => '通知音';

  @override
  String get settingsMonitorSoundTest => 'テスト';

  @override
  String get settingsMonitorStep => '周期 (s)';

  @override
  String get settingsMonitorThreshold => '通知しきい値';

  @override
  String get settingsMonitorThresholdTip => 'マグニチュードがこの値に達したら通知（ML 優先）';

  @override
  String get settingsMonitorWindow => '関連付け窓 (s)';

  @override
  String get settingsNotificationsAllow => '通知を許可';

  @override
  String get settingsNotificationsDenied =>
      'システムが QuakeNeko の通知を許可していません。ここで許可するか、以前に拒否した場合はシステム設定で有効にしてください。';

  @override
  String get settingsNtp => 'NTP サーバー';

  @override
  String get settingsNtpBuiltin => '内蔵（time.exptech.com.tw）';

  @override
  String settingsNtpInUse({required Object server}) {
    return '使用中：$server';
  }

  @override
  String get settingsNtpInvalid => 'サーバー名が無効です';

  @override
  String get settingsNtpSet => '適用';

  @override
  String settingsNtpSynced({required Object ms}) {
    return '同期済み、オフセット $ms ms';
  }

  @override
  String get settingsNtpUnsynced => '未同期';

  @override
  String get settingsPaletteGrayscale => 'グレースケール';

  @override
  String get settingsPaletteInferno => 'Inferno';

  @override
  String get settingsPaletteMagma => 'Magma';

  @override
  String get settingsPalettePlasma => 'Plasma';

  @override
  String get settingsPaletteSwarm => 'Swarm（クラシック Jet）';

  @override
  String get settingsPaletteTurbo => 'Turbo（レインボー）';

  @override
  String get settingsPaletteViridis => 'Viridis';

  @override
  String get settingsResponsesTab => '計器応答';

  @override
  String get settingsSpectroPalette => 'スペクトログラム配色';

  @override
  String get settingsSpectroPaletteTip => 'すべてのスペクトログラムとカラースケールに即時反映されます';

  @override
  String get settingsStartupSpan => '起動時のデフォルト時間幅';

  @override
  String get settingsStartupSpanTip => 'リアルタイムモード起動時に表示する波形ウィンドウの時間幅（既定 10 分）';

  @override
  String get settingsTheme => 'テーマ';

  @override
  String get settingsThemeDark => 'ダーク';

  @override
  String get settingsThemeLight => 'ライト';

  @override
  String get settingsThemeSystem => 'システム';

  @override
  String get settingsTimezone => 'タイムゾーン';

  @override
  String get settingsTimezoneTaipei => 'UTC+8（台北）';

  @override
  String get settingsTimezoneUtc => 'UTC';

  @override
  String get shareButton => '震源レポート画像を共有…';

  @override
  String get shareButtonShort => '共有';

  @override
  String get shareCopied => 'コピー済み';

  @override
  String get shareCopiedNotice => '1920×1080 震源レポート PNG をクリップボードにコピーしました。';

  @override
  String get shareCopy => '画像をコピー';

  @override
  String get shareCopyFailed => '画像のコピーに失敗しました。';

  @override
  String get shareCopyUnsupported => 'この環境では画像コピーに非対応です。「PNG を保存…」をご利用ください。';

  @override
  String get shareHint => '純 Rust ヘッドレス描画（台湾地図・誤差円・CMT・波形・ピック表を含む）。';

  @override
  String get shareLocateFirst => '画像を共有する前に震源決定を行ってください';

  @override
  String get shareRendering => '高解像度レポートを描画中…';

  @override
  String get shareSave => 'PNG を保存…';

  @override
  String get shareSavedNotice => '震源レポート画像を保存しました。';

  @override
  String get shareTheme => '画像テーマ';

  @override
  String get shareThemeDark => 'ダーク';

  @override
  String get shareThemeLight => 'ライト';

  @override
  String get shareTitle => '震源決定レポート画像を共有';

  @override
  String get sourceConnected => '接続済み';

  @override
  String get sourceConnecting => '接続中…';

  @override
  String get sourceDisconnected => '切断';

  @override
  String sourceError({required Object detail}) {
    return 'エラー：$detail';
  }

  @override
  String get sourceReconnecting => '再接続中…';

  @override
  String get sourceStarting => '起動中…';

  @override
  String get sourcesAdd => 'ソースを追加';

  @override
  String get sourcesAddTitle => 'データソースを追加';

  @override
  String get sourcesApply => '適用して接続';

  @override
  String get sourcesAutoConnect => '起動時に自動接続';

  @override
  String get sourcesAutoConnectHint => 'オフの場合、起動時に自動接続せず手動接続のみとなります';

  @override
  String get sourcesBrowseGlobal => 'サーバー全球観測点を選択';

  @override
  String get sourcesBrowserApply => '購読を適用';

  @override
  String get sourcesBrowserAvailable => '購読可能';

  @override
  String sourcesBrowserChannelCount({required Object n}) {
    return '$n チャンネル';
  }

  @override
  String get sourcesBrowserEmpty => '接続中の SeedLink サーバー観測点がありません。';

  @override
  String get sourcesBrowserFilterAll => 'すべて';

  @override
  String get sourcesBrowserFilterUnsubscribed => '未購読';

  @override
  String get sourcesBrowserFocusWorld => '全球';

  @override
  String get sourcesBrowserLoading => 'サーバー観測点一覧を読み込み中…';

  @override
  String sourcesBrowserMapHint({required Object n}) {
    return '$n 点表示 · タップで切替、「範囲選択」をタップしてドラッグでまとめて選択';
  }

  @override
  String get sourcesBrowserSearchHint => 'コード・観測網・観測点名で検索…';

  @override
  String sourcesBrowserSelectedCount({required Object n}) {
    return '$n 点を購読中';
  }

  @override
  String get sourcesBrowserSubscribed => '購読中';

  @override
  String sourcesBrowserSummary({
    required Object nets,
    required Object stations,
  }) {
    return '$stations 点 · $nets 網';
  }

  @override
  String get sourcesBrowserTitle => 'サーバー全球観測点を選択';

  @override
  String sourcesBrowserTruncated({required Object n}) {
    return '他 $n 点は非表示です。キーワードを絞り込むか地図から選択してください。';
  }

  @override
  String get sourcesBuiltin => '既定';

  @override
  String sourcesChannelCount({required Object n}) {
    return '$n ch';
  }

  @override
  String get sourcesConnectAll => 'すべて接続';

  @override
  String get sourcesDelete => 'ソースを削除';

  @override
  String get sourcesDisable => 'ソースを無効化';

  @override
  String get sourcesDisconnectAll => 'すべて切断';

  @override
  String get sourcesDisconnectOne => '切断';

  @override
  String get sourcesDragHandle => 'ドラッグして並び替え';

  @override
  String get sourcesDragPriorityHint => 'ドラッグで FDSN 優先順を変更';

  @override
  String get sourcesEditTitle => 'データソースを編集';

  @override
  String get sourcesEnable => 'ソースを有効化';

  @override
  String get sourcesEnabled => 'このソースを有効化';

  @override
  String sourcesEnabledCount({required Object n}) {
    return '$n 件のソースが有効';
  }

  @override
  String get sourcesEnabledHint => 'オフの場合は設定のみ保存し、すぐには接続しません';

  @override
  String get sourcesEndpointFdsn => 'FDSN ベース URL（/fdsnws なし）';

  @override
  String get sourcesEndpointHost => 'サーバーアドレス（host:port）';

  @override
  String get sourcesFilter => 'チャンネル絞り込み（任意）';

  @override
  String get sourcesFilterHint =>
      'カンマ区切りのワイルドカード（* / ?）例: TW.*.*.BH?, IU.TATO.00.BH?。空欄で自動検出。';

  @override
  String get sourcesIntro =>
      '複数の SeedLink・FDSN・Winston・Earthworm ソースを同時に有効化できます。';

  @override
  String get sourcesManage => 'データソースを管理…';

  @override
  String get sourcesName => '名前';

  @override
  String get sourcesNamePlaceholder => 'GEOFON / ローカル SeedLink';

  @override
  String get sourcesNoMatch => '検索に一致する観測点はありません。';

  @override
  String get sourcesNoStations => '観測点がありません。データソースに接続するか観測点を再取得してください。';

  @override
  String get sourcesNoneEnabled => '有効なソースはありません';

  @override
  String get sourcesPairedFdsn => '補助 FDSN URL（任意：観測点座標・過去データ補完用）';

  @override
  String get sourcesPollSecs => 'ポーリング間隔（秒）';

  @override
  String get sourcesPresets => 'よく使う公開／ローカルソースを追加';

  @override
  String get sourcesProtoEarthworm => 'Earthworm WaveServerV';

  @override
  String get sourcesProtoFdsn => 'FDSN Web Services';

  @override
  String get sourcesProtoSeedlink => 'SeedLink v3/v4';

  @override
  String get sourcesProtoWinston => 'Winston Wave Server (WWS)';

  @override
  String get sourcesProtocol => 'プロトコル';

  @override
  String get sourcesRefreshFdsn => 'FDSN を強制更新';

  @override
  String get sourcesRefreshFdsnDone => 'キャッシュをクリアしてこのソースの FDSN 情報を再取得しました';

  @override
  String get sourcesRefreshingFdsn => '更新中…';

  @override
  String get sourcesSaveItem => 'ソースを保存';

  @override
  String get sourcesSearchHint => '観測点・名称・チャンネルを検索';

  @override
  String get sourcesSectionDisabled => '無効';

  @override
  String get sourcesSectionEnabled => '有効';

  @override
  String get sourcesServerMatches => 'サーバー利用可能チャンネル';

  @override
  String get sourcesShowChannel => '波形に表示';

  @override
  String get sourcesSubscribeStation => '購読';

  @override
  String sourcesSubscribedOfTotal({
    required Object channels,
    required Object stations,
    required Object total,
  }) {
    return '購読中 $stations/$total 点 · $channels ch';
  }

  @override
  String sourcesSubscribedSummary({
    required Object channels,
    required Object stations,
  }) {
    return '購読中 $stations 点 · $channels ch';
  }

  @override
  String get sourcesTest => '接続テスト';

  @override
  String get sourcesTesting => 'テスト中…';

  @override
  String get sourcesTransportHint =>
      'SeedLink と FDSN を個別に切替可能（両方オフにはできません。無効化は左の − を使用）';

  @override
  String get stationAddThree => '3 成分を追加';

  @override
  String get stationAddVertical => '上下動を追加';

  @override
  String stationOpenAnalysisBand({required Object band}) {
    return '地震動・震度解析（$band）';
  }

  @override
  String get stationRemoveAll => '波形表示から外す';

  @override
  String get stationRemoveImported => 'この観測点をワークスペースから削除';

  @override
  String stationRemoveImportedBand({required Object band}) {
    return '$band をワークスペースから削除';
  }

  @override
  String get stationShowHelicorder => 'ヘリコーダで表示';

  @override
  String get stationShowMap => '地図で表示';

  @override
  String get stationUnsubscribe => 'この観測点の購読を解除';

  @override
  String stationUnsubscribeBand({required Object band}) {
    return '$band の購読を解除';
  }

  @override
  String get statusCounts => 'counts';

  @override
  String statusLatency({required Object t}) {
    return '遅延 $t';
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
    return '$n パケット/秒';
  }

  @override
  String get statusProblemsTip => 'エンジンの問題。タップでログを開く';

  @override
  String statusSMinusP({required Object km, required Object s}) {
    return 'S−P $s s ≈ $km km';
  }

  @override
  String get tables3dAuto => '走時表を自動で作成';

  @override
  String tables3dAutoHint({required Object n}) {
    return 'ピックのある観測点の3次元走時表を 1 つずつ、アプリを閉じるまでに最大 $n 観測点分作成します。1 観測点につきパソコンで約 6～25 秒、スマートフォンではさらに長くかかることがあります。その間は端末が熱くなり、メモリを 300 MB 以上多く使います。完成した観測点はそれぞれ約 8 MB のメモリとストレージを使います。走時表の完成前に決定した震源は自動では再決定されません。「震源を再決定」をタップしてください。';
  }

  @override
  String get topGoto => '時刻へ移動';

  @override
  String get topGotoApply => '移動';

  @override
  String get topGotoEnd => '終了';

  @override
  String get topGotoFuture => '現在より未来の時刻は選択できません';

  @override
  String get topGotoInvalid =>
      '時刻を解釈できません。2026-11-10 03:43、03:43:20、-10m、now などを入力してください。';

  @override
  String get topGotoMid => '中央';

  @override
  String get topGotoOutOfRange => '読み込み済みの範囲外です';

  @override
  String get topGotoRange => '読み込み済みの範囲';

  @override
  String get topGotoSnap => '範囲に合わせる';

  @override
  String get topGotoStart => '開始';

  @override
  String get topGotoTime => '時刻';

  @override
  String topProblems({required Object n}) {
    return '未読の問題 $n 件。タップでログを開く';
  }

  @override
  String get topShortcuts => 'ショートカット';

  @override
  String get touchBoxZoomHint => '波形を長押ししてからドラッグすると、その時間範囲を拡大します';

  @override
  String get touchMenuHint => '長押しでメニューを開く';

  @override
  String get touchReadoutHint => '波形を押し続けると、その時刻の値を表示します';

  @override
  String get updateCheck => 'アップデートを確認';

  @override
  String get updateChecking => '確認中…';

  @override
  String get updateDownloading => 'ダウンロード中…';

  @override
  String updateDownloadingPct({required Object pct}) {
    return 'ダウンロード中 $pct%';
  }

  @override
  String updateFailed({required Object detail}) {
    return 'アップデート確認に失敗: $detail';
  }

  @override
  String updateReadyTip({required Object version}) {
    return 'QuakeNeko $version をダウンロード済みです。クリックして再起動・適用するか、次回起動時に自動更新されます。';
  }

  @override
  String updateRestartButton({required Object version}) {
    return '再起動して更新 ($version)';
  }

  @override
  String updateStagedNote({required Object version}) {
    return '$version をダウンロード済みです。次回起動時に自動適用されます。';
  }

  @override
  String get updateUpToDate => '最新バージョンです。';

  @override
  String get velocityModelAk135 => 'AK135';

  @override
  String get velocityModelAk135DepthPhases => 'AK135 深さフェーズ';

  @override
  String get velocityModelIasp91 => 'IASP91';

  @override
  String get velocityModelJma2001 => 'JMA2001';

  @override
  String get velocityModelJma2020a => 'JMA2020A 東北太平洋沖';

  @override
  String get velocityModelJma2020b => 'JMA2020B 東北アウターライズ';

  @override
  String get velocityModelJma2020c => 'JMA2020C 南海トラフ';

  @override
  String get velocityModelNcsChamoli => 'NCS チャモリ';

  @override
  String get velocityModelNcsDelhi => 'NCS デリー';

  @override
  String get velocityModelNcsIndia => 'NCS インド';

  @override
  String get velocityModelNeicCia => 'NEIC 中部アペニン';

  @override
  String get velocityModelNeicCus => 'NEIC 米国中部';

  @override
  String get velocityModelNeicOgs => 'NEIC オクラホマ';

  @override
  String get velocityModelNeicWus => 'NEIC 米国西部';

  @override
  String get velocityModelScsnHk => 'SCSN Hadley–金森';

  @override
  String get velocityModelSwarmDefault => 'Swarm 既定';

  @override
  String get velocityModelTaiwan1d => '台湾 1-D';

  @override
  String get velocityModelTaiwanH141d => '台湾 H14 1-D';

  @override
  String get velocityModelTwPsH14 => 'TW-PS-H14 3-D';

  @override
  String get waveAllChannels => '全チャンネル';

  @override
  String get waveAllChannelsEmpty => '観測点チャンネルがありません';

  @override
  String get waveAllChannelsOnlyZ => '上下動 Z';

  @override
  String get waveAxisFrequency => '周波数（Hz）';

  @override
  String get waveBack => '前の時間窓に戻る';

  @override
  String get waveBackEmpty => '前の時間窓はありません';

  @override
  String get waveBackToLiveTip => 'ライブに戻る';

  @override
  String get waveChannelActionHeli => 'ヘリコーダ';

  @override
  String get waveChannelActionMap => '地図表示';

  @override
  String get waveChannelDetailsMenu => 'チャンネル詳細…';

  @override
  String get waveChannelPresetsTip => '表示するチャンネル構成を切替または全解除';

  @override
  String get waveChannelSettingsCustomized => '個別設定';

  @override
  String get waveChannelSettingsMenu => 'チャンネル設定…';

  @override
  String get waveChannelSettingsReset => '既定に戻す';

  @override
  String waveChannelSettingsTip({required Object channel}) {
    return '$channel のチャンネル設定を開く（表示・窓長・dB 範囲）';
  }

  @override
  String get waveChannelsNone => '未表示';

  @override
  String waveChannelsShown({required Object n}) {
    return 'チャンネル ($n)';
  }

  @override
  String get waveDeletePick => 'ピックを削除';

  @override
  String get waveFilter => 'フィルタ';

  @override
  String get waveFilterApply => '適用';

  @override
  String get waveFilterBadFilterOrder => '次数は 1〜20 の整数で入力してください';

  @override
  String get waveFilterBadNumber => '0 より大きい数を入力してください';

  @override
  String get waveFilterBadOrder => '低域は高域より小さくしてください';

  @override
  String get waveFilterCausal => '単方向';

  @override
  String get waveFilterCustom => 'カスタム…';

  @override
  String get waveFilterDirection => 'フィルタ方向';

  @override
  String get waveFilterEmpty => '少なくとも 1 つ入力してください';

  @override
  String get waveFilterHigh => '高域 Hz';

  @override
  String get waveFilterLow => '低域 Hz';

  @override
  String get waveFilterOrder => '次数（Butterworth）';

  @override
  String get waveFilterType => '種類';

  @override
  String get waveFilterTypeBandpass => 'バンドパス';

  @override
  String get waveFilterTypeHighpass => 'ハイパス';

  @override
  String get waveFilterTypeLowpass => 'ローパス';

  @override
  String get waveFilterZeroPhase => '双方向';

  @override
  String get waveFilterZeroPhaseStaticOnly => '双方向ゼロ位相は履歴・静止表示でのみ有効です';

  @override
  String get waveFilterZeroPhaseTip => '双方向ゼロ位相（前後フィルタ・位相遅れなし）';

  @override
  String get waveKindParticle => '粒子軌跡';

  @override
  String get waveKindSpectra => 'スペクトル';

  @override
  String get waveKindSpectrogram => 'スペクトログラム';

  @override
  String get waveKindWave => '波形';

  @override
  String get waveLabelTip => 'タップで選択・解除、ダブルタップでヘリコーダに表示、長押しでその他';

  @override
  String get waveLegendPredP => '理論 P';

  @override
  String get waveLegendPredS => '理論 S';

  @override
  String get waveLegendTip =>
      '実線：ピック到達時刻（P／S）・灰色破線：未関連のピック・色付き破線：モデル理論走時（理論 P／理論 S）';

  @override
  String get waveLiveTip => '現在時刻を追従中';

  @override
  String get waveMoveDown => '下へ移動';

  @override
  String get waveMoveUp => '上へ移動';

  @override
  String get waveNoTime => 'この行には時間軸がありません';

  @override
  String get waveOpenAnalysis => '地震動・各国震度解析';

  @override
  String get wavePanBack => '20% 戻る';

  @override
  String get wavePanForward => '20% 進む';

  @override
  String get wavePanForwardLive => 'ライブは現在まで表示中';

  @override
  String get wavePhase => '相';

  @override
  String get wavePicks => 'ピック';

  @override
  String get wavePicksAll => 'すべて';

  @override
  String get wavePicksCurrent => '現在のイベント';

  @override
  String get wavePicksShow => '表示';

  @override
  String get wavePicksTip => 'ピック：現在のイベントのみ、またはすべて';

  @override
  String get wavePlaceP => 'ここに P を配置';

  @override
  String get wavePlaceS => 'ここに S を配置';

  @override
  String get wavePolarity => '極性';

  @override
  String get wavePolarityDown => '下';

  @override
  String get wavePolarityUnknown => '不明';

  @override
  String get wavePolarityUp => '上';

  @override
  String get wavePresetClearShort => 'すべて非表示';

  @override
  String get wavePresetGroupBand => '帯域';

  @override
  String get wavePresetGroupComponent => '成分';

  @override
  String get wavePresetGroupInstrument => '計器';

  @override
  String get wavePresetGroupScope => '対象';

  @override
  String get wavePresetGroupSensor => 'センサー';

  @override
  String get wavePresetOptAccel => '加速度計 (N/L)';

  @override
  String get wavePresetOptAll => 'すべて';

  @override
  String get wavePresetOptAllInstruments => '全計器';

  @override
  String get wavePresetOptBandB => '広帯域 (B)';

  @override
  String get wavePresetOptBandH => '高サンプル (H)';

  @override
  String get wavePresetOptBandS => '短周期 (S/E)';

  @override
  String get wavePresetOptHorizontal => '水平動 (N/E)';

  @override
  String get wavePresetOptPrimaryOnly => '各点主計器のみ';

  @override
  String get wavePresetOptVelocity => '速度計 (H)';

  @override
  String get wavePresetOptZ => '上下動 (Z)';

  @override
  String get wavePresetScopeShown => '表示中の観測点';

  @override
  String wavePresetShownOfTotal({
    required Object shown,
    required Object total,
  }) {
    return '表示中 $shown / $total ch';
  }

  @override
  String get wavePresetsAllStations => '全観測点';

  @override
  String get waveReasonAnomaly => '異常';

  @override
  String get waveReasonIncompleteData => '欠測';

  @override
  String get waveReasonLowSampleRate => '低レート';

  @override
  String get waveReasonMissingChannels => '成分不足';

  @override
  String get waveReasonMissingResponse => '応答なし';

  @override
  String get waveReasonNoData => 'データなし';

  @override
  String get waveReasonNoLocation => '座標なし';

  @override
  String get waveReasonTeleseismic => '遠地地震';

  @override
  String get waveReasonVerticalOnly => '上下動のみ';

  @override
  String get waveRemoveRow => 'この行を削除';

  @override
  String get waveRowHeight => '行の高さ';

  @override
  String get waveRowHeightAuto => '自動';

  @override
  String get waveRowHeightAutoTip => '表示領域の高さに合わせて均等配置';

  @override
  String get waveRowHeightDecrease => '行の高さを縮小';

  @override
  String get waveRowHeightIncrease => '行の高さを拡大';

  @override
  String get waveRowHeightResizeTip => 'ドラッグして行の高さを調整（ダブルタップで自動に戻す）';

  @override
  String get waveRowHeightTip => '各行の表示高さを調整（48–360 px または自動）';

  @override
  String waveSeconds({required Object n}) {
    return '$n 秒';
  }

  @override
  String get waveShowHelicorder => 'ヘリコーダで表示';

  @override
  String get waveShowMap => '地図で表示';

  @override
  String get waveSort => '並べ替え';

  @override
  String get waveSortDistance => '震央距離';

  @override
  String get waveSortNeedOrigin => '震源かカタログ参照が必要です';

  @override
  String get waveSortP => 'P 到達時刻';

  @override
  String get waveSortStation => '観測点コード';

  @override
  String get waveSpan => '表示時間';

  @override
  String get waveSpectroDb => 'スペクトログラム設定（窓長・dB）';

  @override
  String get waveSpectroDbAuto => '自動';

  @override
  String get waveSpectroDbButtonAuto => 'dB 自動';

  @override
  String get waveSpectroDbCapture => '現在値を反映';

  @override
  String get waveSpectroDbCaptureTip => '表示中スペクトログラムの自動 dB 範囲を手動上下限へ取り込む';

  @override
  String get waveSpectroDbChannelCustom => '個別';

  @override
  String get waveSpectroDbChannelGlobal => '全体設定';

  @override
  String waveSpectroDbCustomCount({required Object n}) {
    return '個別設定 $n チャンネル';
  }

  @override
  String get waveSpectroDbFollowGlobal => '全体に戻す';

  @override
  String get waveSpectroDbGlobalHint => '全体の自動と手動は排他で、個別設定のない全チャンネルに適用されます。';

  @override
  String get waveSpectroDbManageSolo => '個別管理';

  @override
  String get waveSpectroDbManual => '手動';

  @override
  String get waveSpectroDbMax => '上限';

  @override
  String get waveSpectroDbMin => '下限';

  @override
  String get waveSpectroDbOffscreen => '非表示';

  @override
  String waveSpectroDbRange({required Object max, required Object min}) {
    return '$min–$max dB';
  }

  @override
  String get waveSpectroDbRef => 'dB re 1 count²/Hz';

  @override
  String get waveSpectroDbResetChannels => 'すべてリセット';

  @override
  String get waveSpectroDbShort => 'dB 範囲';

  @override
  String get waveSpectroDbSolo => '個別';

  @override
  String get waveSpectroDbSoloAuto => '個別自動';

  @override
  String get waveSpectroDbSoloBadge => '個別';

  @override
  String get waveSpectroDbSoloEmpty => '表示中のスペクトログラムチャンネルはありません。';

  @override
  String get waveSpectroDbSoloHint => '個別設定は全体設定（窓長・dB）を上書きし、チャンネル横にマークを表示します。';

  @override
  String get waveSpectroDbSoloManual => '個別手動';

  @override
  String get waveSpectroDbTip => 'スペクトログラムの窓長（既定 5s）と dB 色範囲を全体またはチャンネル別に調整';

  @override
  String get waveSpectroWindow => '窓長';

  @override
  String waveStaleBanner({required Object age}) {
    return 'データが途切れています：$age 前のデータを表示中';
  }

  @override
  String get waveStatusAnomaly => '異常 (QC)';

  @override
  String get waveStatusDescAnomaly => '無信号・飽和・基線ドリフトのため自動ピック・震源・マグニチュード計算から除外';

  @override
  String get waveStatusDescIncompleteData => '表示範囲に波形欠測・途切れ・読み込み中の区間があります';

  @override
  String get waveStatusDescLowSampleRate =>
      'サンプリング率 20 Hz 未満のため AI ピック不可（手動・監視のみ）';

  @override
  String get waveStatusDescMissingChannels => '3 成分（上下・水平2成分）の一部が欠損しています';

  @override
  String get waveStatusDescMissingResponse =>
      '有効な計器応答が未一致または期間外（応答補正・マグニチュード・震度計算不可）';

  @override
  String get waveStatusDescNoData => '現在の表示範囲に波形サンプルがありません（待機中・空・読み込み失敗）';

  @override
  String get waveStatusDescNoLocation => '観測点の緯度経度が不明のため震源決定・地図表示不可';

  @override
  String get waveStatusDescReady => '全項目クリア。ピック・震源決定・マグニチュード・震度解析に完全対応';

  @override
  String get waveStatusDescTeleseismic =>
      '遠方の大地震の長周期波で基線が揺れています。機器は正常で、自動ピック・震源・マグニチュード計算に使用します';

  @override
  String get waveStatusDescVerticalOnly =>
      '観測点には上下動成分だけが登録されており、欠けている成分はありません。P 波は震源決定と遠地地震のマグニチュードに使えます';

  @override
  String get waveStatusIncompleteData => 'データ不完全';

  @override
  String waveStatusLine({required Object detail, required Object status}) {
    return '$status：$detail';
  }

  @override
  String get waveStatusLowSampleRate => '低サンプリング率';

  @override
  String get waveStatusMissingChannels => '成分不足';

  @override
  String get waveStatusMissingResponse => '計器応答なし';

  @override
  String get waveStatusNoData => '波形データなし';

  @override
  String get waveStatusNoLocation => '位置情報なし';

  @override
  String waveStatusNote({required Object note, required Object status}) {
    return '$status（$note）';
  }

  @override
  String get waveStatusReady => '正常（準備完了）';

  @override
  String get waveStatusSubGaps => '波形欠測あり';

  @override
  String get waveStatusTeleseismic => '遠地地震';

  @override
  String get waveStatusVerticalOnly => '上下動のみ';

  @override
  String get waveToolbar => '波形ツールバー';

  @override
  String get waveToolbarChannels => 'チャンネル';

  @override
  String get waveToolbarFilter => 'フィルタ';

  @override
  String get waveToolbarMore => 'その他のツール';

  @override
  String get waveToolbarPickTools => 'ピックツール';

  @override
  String get waveToolbarViewScope => '適用先';

  @override
  String get waveView => '表示';

  @override
  String get waveViewApplyAll => 'この表示を全チャンネルに適用';

  @override
  String get waveViewMixed => '表示種別が混在しています（W/S/G/O で統一）';

  @override
  String get waveViewNeedRows => '波形行がありません';

  @override
  String get waveViewScopeAll => '全て';

  @override
  String get waveViewScopeAllTip =>
      'W/S/G/O は全チャンネルに適用されます。行ラベルまたはここをタップすると単一チャンネルを対象にできます';

  @override
  String waveViewScopeSelected({required Object n}) {
    return '選択 $n';
  }

  @override
  String get waveViewScopeSelectedTip =>
      'W/S/G/O は選択チャンネルのみに適用されます。タップで選択解除し全チャンネル適用に戻します';

  @override
  String get waveWaiting => 'データ待ち…';

  @override
  String get waveWeight => '重み';

  @override
  String waveWithKey({required Object key, required Object label}) {
    return '$label（$key）';
  }

  @override
  String get waveZoomIn => '表示時間を半分に';

  @override
  String get waveZoomOut => '表示時間を 2 倍に';

  @override
  String get wavesArchiveEmpty => 'データなし';

  @override
  String get wavesArchiveLoading => '読み込み中…';

  @override
  String get wavesArmTip => '次に行をタップするとこの相を配置（もう一度このボタンをタップで取消）';

  @override
  String get wavesBackToLive => 'ライブに戻る';

  @override
  String get wavesEmpty => '左の「観測点」で成分を、または地図で観測点をタップして波形を追加します。';

  @override
  String get wavesFailed => '失敗';

  @override
  String get wavesLive => 'リアルタイム';

  @override
  String xyBaz({required Object deg}) {
    return 'BAZ $deg°';
  }

  @override
  String get xyEnd => '終了';

  @override
  String xyEventBearing({required Object deg, required Object km}) {
    return 'イベント後方方位 $deg° · Δ $km km';
  }

  @override
  String xyMissing({required Object channels}) {
    return '成分がありません: $channels';
  }

  @override
  String get xyNoSamples => 'サンプル不足';

  @override
  String xyPeak({required Object db, required Object freq}) {
    return 'ピーク $freq Hz · $db dB';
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
  String get xyResponseMissing => 'counts：計器応答がないため NLNM/NHNM なし';

  @override
  String get xyResponseOutOfRange => 'counts：この時間帯の計器応答がないため NLNM/NHNM なし';

  @override
  String get xyResponseRemoved => '計器応答除去済み';

  @override
  String get xyResponseUnsupported => 'counts：計器応答を加速度に換算できないため NLNM/NHNM なし';

  @override
  String get xyStart => '開始';

  @override
  String xyWelch({
    required Object overlap,
    required Object seconds,
    required Object segments,
  }) {
    return 'Welch 法、Hann 窓 $seconds s × $segments 区間、重なり $overlap%';
  }
}
