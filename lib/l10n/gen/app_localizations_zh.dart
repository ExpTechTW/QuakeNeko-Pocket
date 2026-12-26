// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get a11yBack => '返回';

  @override
  String get a11yClearSearch => '清除搜索';

  @override
  String a11yCrosshair({required Object time}) {
    return '十字线位于 $time';
  }

  @override
  String a11yEventMarker({required Object magnitude, required Object time}) {
    return '地震 $magnitude，$time';
  }

  @override
  String get a11yMapZoomIn => '放大地图';

  @override
  String get a11yMapZoomOut => '缩小地图';

  @override
  String get a11yMore => '更多选项';

  @override
  String get a11yPanelTabs => '面板标签页';

  @override
  String a11yPickMarker({
    required Object phase,
    required Object station,
    required Object time,
  }) {
    return '$station 的 $phase 拾取，$time';
  }

  @override
  String a11yPlot({required Object channel, required Object kind}) {
    return '$channel：$kind';
  }

  @override
  String a11yRowLabel({required Object channel, required Object status}) {
    return '$channel，$status';
  }

  @override
  String a11yStationMarker({required Object station, required Object status}) {
    return '台站 $station，$status';
  }

  @override
  String a11yUnread({required Object n}) {
    return '$n 个未读';
  }

  @override
  String get aboutVersion => '版本';

  @override
  String get actionClose => '关闭';

  @override
  String get actionConnect => '连接';

  @override
  String get actionDisconnect => '断开连接';

  @override
  String get actionDone => '完成';

  @override
  String get actionNext => '下一步';

  @override
  String get actionQuit => '退出';

  @override
  String get actionRestart => '重新启动';

  @override
  String get actionSettings => '设置';

  @override
  String get analysisAcc => '加速度';

  @override
  String get analysisAriasIntensity => 'Arias 强度（Iₐ）';

  @override
  String get analysisAvailableEpochs => '数据库现有时段';

  @override
  String get analysisAxisAriasPercent => 'Arias 强度（%）';

  @override
  String get analysisAxisFourierAmplitude => '傅里叶振幅';

  @override
  String get analysisAxisJmaIntensity => 'JMA 计测震度';

  @override
  String get analysisBadge1comp => '单分量';

  @override
  String get analysisBadge3comp => '三分量合成';

  @override
  String get analysisBracketedDuration => '括号持时';

  @override
  String get analysisCalAuto => '自动去响应（响应库／FDSN）';

  @override
  String get analysisCalGdms => 'GDMS 预校准（10⁴ counts/gal）';

  @override
  String get analysisCalibrationMode => '校准模式';

  @override
  String get analysisColStandard => '标准 / 物理量';

  @override
  String get analysisColVector => '三分量合成';

  @override
  String get analysisComputing => '正在去除响应并计算地动与各国烈度…';

  @override
  String analysisDeconvParams({
    required Object preFilt,
    required Object waterLevel,
  }) {
    return '预滤波 = [$preFilt] Hz · 水位 = $waterLevel dB';
  }

  @override
  String get analysisDisp => '位移';

  @override
  String get analysisDominantFreq => '卓越频率';

  @override
  String get analysisDropNoResponse =>
      '这些文件不是仪器响应文件（SEED RESP、SeisComP XML、StationXML）';

  @override
  String get analysisDropRelease => '松开以加入响应文件，接着选择暂时使用或保存';

  @override
  String get analysisDurationTableTitle => '各级震度持续时间（CWA / JMA）';

  @override
  String get analysisEngTableTitle => '工程地震参数';

  @override
  String get analysisFourierTitle => '傅里叶振幅谱';

  @override
  String get analysisGmTableTitle => '各国标准地动最大值对照';

  @override
  String get analysisHorizontal => '水平';

  @override
  String get analysisHusidTitle => 'Husid 累积归一化能量（Arias）';

  @override
  String get analysisHvsrNeed3comp => '需三分量才能计算 H/V';

  @override
  String get analysisHvsrTitle => 'H/V 场地频谱比（HVSR）';

  @override
  String get analysisJmaRtTitle => 'JMA 实时震度时序（参考值）';

  @override
  String analysisLpgmClass({required Object n}) {
    return '阶级$n';
  }

  @override
  String analysisMetaDamping({required Object h}) {
    return '阻尼比 h = $h';
  }

  @override
  String analysisMetaWindow({
    required Object dur,
    required Object end,
    required Object start,
  }) {
    return '时窗 $start–$end（$dur s）';
  }

  @override
  String get analysisMissingRespDesc =>
      '此通道在当前波形时间点没有可用的仪器响应，已跳过计算以免产生错误的烈度与物理量。';

  @override
  String get analysisMissingRespDropHint =>
      '把响应文件拖到这一页，或在“仪器响应”中导入 SEED RESP、SeisComP XML、StationXML 文件／文件夹；导入后将自动重新分析。';

  @override
  String get analysisMissingRespGdmsHint =>
      '若波形已是 GDMS 预校准（10⁴ counts/gal），可在右上角切换为 GDMS 预校准模式。';

  @override
  String get analysisMissingRespTitle => '缺少仪器响应，无法进行分析';

  @override
  String get analysisOutOfRangeTitle => '仪器响应时间范围不符，无法进行分析';

  @override
  String get analysisParzenSmoothing => '0.4 Hz Parzen 平滑';

  @override
  String get analysisPgaSeriesTitle => 'PGA（三分量合成）· CWA PGA 分级';

  @override
  String analysisPgaSingleAxis({required Object pga}) {
    return '单轴 PGA $pga gal';
  }

  @override
  String get analysisPgvNoteUnder80 => 'PGA 未达 80 gal：CWA 震度依 PGA 判定';

  @override
  String get analysisPgvSeriesTitle => 'PGV（三分量合成）· CWA PGV 分级（PGA ≥ 80 gal）';

  @override
  String get analysisRateTooLow => '采样率不足';

  @override
  String get analysisRespColAxis => '分量';

  @override
  String get analysisRespColEpoch => '响应有效时间范围';

  @override
  String get analysisRespColFile => '响应来源文件';

  @override
  String get analysisRespColSensitivity => '灵敏度';

  @override
  String get analysisRespColStatus => '状态';

  @override
  String get analysisRespColUnits => '单位';

  @override
  String analysisRespFileStages({
    required Object file,
    required Object format,
    required Object n,
  }) {
    return '$file（$format，$n 级）';
  }

  @override
  String get analysisRespTableTitle => '仪器响应去除详情';

  @override
  String get analysisResponseSpectraHeading => '反应谱（0.05–20 s）';

  @override
  String get analysisRmsAcc => 'RMS 加速度（D₅₋₉₅）';

  @override
  String get analysisSaTitle => '伪加速度反应谱（Sa）';

  @override
  String analysisSampleCount({required Object n}) {
    return '$n 个采样点';
  }

  @override
  String get analysisScaleCsis => '中国 CSIS 烈度';

  @override
  String get analysisScaleCwa => '台湾 CWA 2020';

  @override
  String get analysisScaleCwaOld => 'CWA 旧制（2020 年以前）';

  @override
  String get analysisScaleJma => '日本 JMA 震度';

  @override
  String get analysisScaleLpgm => '日本 LPGM 长周期';

  @override
  String get analysisScaleMmi => '美国 USGS MMI';

  @override
  String get analysisShareBtn => '分享图';

  @override
  String get analysisShareCopied => '已复制 2400×1760 详细分析分享图至剪贴板。';

  @override
  String get analysisShareTitle => '详细地动与烈度分析分享图';

  @override
  String get analysisShareWatermark => 'QuakeNeko 地动与烈度分析报告';

  @override
  String get analysisStatusCalibrated => '已完成物理去响应校准';

  @override
  String get analysisStatusUncalibrated =>
      '尚未应用有效响应文件（可导入 RESP / SeisComP XML / StationXML）';

  @override
  String get analysisSvTitle => '相对速度反应谱（Sv）';

  @override
  String get analysisTabHusid => 'Arias / Husid';

  @override
  String get analysisTabHvsr => 'HVSR 场地比';

  @override
  String get analysisTabLpgm => 'LPGM 长周期';

  @override
  String get analysisVel => '速度';

  @override
  String get analysisWaveformTime => '波形时间窗';

  @override
  String get analysisWindowFull => '全部缓冲';

  @override
  String get analysisWindowTitle => '地动与烈度分析';

  @override
  String get analysisWindowViewport => '当前时间窗';

  @override
  String get appName => 'QuakeNeko Pocket';

  @override
  String armCancel({required Object phase}) {
    return '取消标记 $phase';
  }

  @override
  String armHint({required Object phase}) {
    return '点击波形标记 $phase；按住可先看时间，松开才标记';
  }

  @override
  String armRelease({required Object phase}) {
    return '松开即标记 $phase';
  }

  @override
  String get axisEastCounts => '东（counts）';

  @override
  String get axisFrequencyHz => '频率（Hz）';

  @override
  String get axisH1Counts => '水平 1（counts）';

  @override
  String get axisH2Counts => '水平 2（counts）';

  @override
  String get axisNorthCounts => '北（counts）';

  @override
  String get axisPeriodS => '周期（s）';

  @override
  String get axisPsdAcceleration => 'PSD（dB re 1 (m/s²)²/Hz）';

  @override
  String get axisPsdCounts => 'PSD（dB re 1 count²/Hz）';

  @override
  String get backgroundBlocked =>
      'QuakeNeko 或“后台监测”的通知被关闭了，所以离开 App 后监测会停止。请在这里或系统设置中允许。';

  @override
  String get backgroundChannel => '后台监测';

  @override
  String get backgroundDenied =>
      '后台监测必须显示通知，但系统没有允许，所以没有开启。请在这里允许通知；如果之前拒绝过，请到系统设置中允许。';

  @override
  String get backgroundIosNote =>
      'iOS 不允许 App 在后台持续监测：切到后台或锁定屏幕后，自动监测会停止，也不会通知。';

  @override
  String get backgroundKeep => '在后台继续监测';

  @override
  String get backgroundKeepTip =>
      '切到后台或锁定屏幕后，仍继续接收数据并定位地震。会多用电池和移动数据；监测期间会一直显示一条通知，可以从通知停止。';

  @override
  String get backgroundMonitorNote => '自动监测只在 App 打开时运行；切到后台或锁定屏幕后会停止，也不会通知。';

  @override
  String get backgroundMonitorNoteKept =>
      '切到后台或锁定屏幕后，自动监测会继续运行。在最近使用的 App 列表中划掉 App 就会结束。';

  @override
  String get backgroundNoticeError => '自动监测出错';

  @override
  String get backgroundNoticeErrorBody => '请打开 App 查看日志。';

  @override
  String get backgroundNoticeNoData => '测站不足，无法定位地震';

  @override
  String get backgroundNoticeOffline => '没有连上测站';

  @override
  String get backgroundNoticeOfflineBody => '恢复接收数据之前，无法检测地震。';

  @override
  String get backgroundNoticeRunning => '自动监测运行中';

  @override
  String get backgroundRefused => '系统不允许 QuakeNeko 在后台运行，所以离开 App 后监测会停止。';

  @override
  String get backgroundRestricted =>
      '系统限制了 QuakeNeko 的电池用量，所以离开 App 后监测会停止。请在系统设置中更改这个 App 的电池用量。';

  @override
  String backgroundStations({required Object live, required Object total}) {
    return '$total 个测站中有 $live 个正在传送实时数据';
  }

  @override
  String get backgroundStop => '停止监测';

  @override
  String backupApplied({required Object n}) {
    return '已导入 $n 个项目';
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
    return '应用（$n）';
  }

  @override
  String get backupCancel => '取消';

  @override
  String backupChangesFor({required Object mode}) {
    return '显示的是“$mode”的变更';
  }

  @override
  String get backupExpired => '预览已过期，请重新导入文件。';

  @override
  String get backupExport => '导出…';

  @override
  String get backupExportHint => '将勾选的项目保存为 .json.gz 文件。窗口位置和仪器响应默认不导出，需要时再勾选。';

  @override
  String get backupExportTitle => '导出设置';

  @override
  String backupExported({required Object path, required Object size}) {
    return '已保存到 $path（$size）';
  }

  @override
  String backupFailed({required Object detail}) {
    return '备份失败：$detail';
  }

  @override
  String backupFileMeta({required Object created, required Object version}) {
    return '由 QuakeNeko $version 保存 · $created';
  }

  @override
  String get backupImport => '导入…';

  @override
  String get backupImportHint => '打开设置文件并预览将要更改的内容；点击应用之前不会有任何改变。';

  @override
  String get backupImportTitle => '导入设置';

  @override
  String get backupIncludeDownloaded => '包含已下载的仪器响应';

  @override
  String backupIncludeDownloadedCount({
    required Object items,
    required Object size,
  }) {
    return '$items 个时段 · $size';
  }

  @override
  String get backupLoading => '正在读取设置…';

  @override
  String get backupMode => '导入方式';

  @override
  String get backupModeMerge => '合并';

  @override
  String get backupModeOverwrite => '覆盖';

  @override
  String get backupModeSkip => '跳过';

  @override
  String get backupNoChange => '无变更';

  @override
  String get backupProblemAppliesOnRestart => '重新启动后生效';

  @override
  String get backupProblemCorruptGzip => '压缩文件已损坏';

  @override
  String get backupProblemDroppedReference => '部分引用将被移除';

  @override
  String get backupProblemDuplicateKey => '项目重复';

  @override
  String get backupProblemInvalidJson => 'JSON 格式错误';

  @override
  String get backupProblemInvalidSection => '项目格式错误';

  @override
  String get backupProblemInvalidValue => '数值无效';

  @override
  String get backupProblemMissingField => '缺少必需字段';

  @override
  String get backupProblemNewerSchema => '由较新版本的 QuakeNeko 保存';

  @override
  String get backupProblemNotAnArchive => '不是 QuakeNeko 设置文件';

  @override
  String get backupProblemNotGzipOrJson => '不是 gzip 或 JSON 文件';

  @override
  String get backupProblemTooLarge => '文件过大';

  @override
  String get backupProblemUnknownSection => '此版本无法识别该项目';

  @override
  String get backupProblemUnsupportedVersion => '此版本无法读取该文件格式';

  @override
  String get backupReadOnly => '由较新版本的 QuakeNeko 保存，无法导出';

  @override
  String backupRedacted({required Object ids}) {
    return '已移除以下数据来源网址中的登录信息：$ids';
  }

  @override
  String get backupRestartNeeded => '部分导入的设置需要重新启动后才会生效。';

  @override
  String get backupSectionChannelPrefs => '单个通道显示';

  @override
  String get backupSectionDisplay => '显示与波形';

  @override
  String get backupSectionGeneral => '常规';

  @override
  String get backupSectionKeybindings => '快捷键';

  @override
  String get backupSectionLocate => '拾取与定位';

  @override
  String get backupSectionMap => '地图';

  @override
  String get backupSectionMonitor => '自动监测';

  @override
  String get backupSectionResponses => '仪器响应';

  @override
  String get backupSectionSources => '数据来源';

  @override
  String get backupSectionStations => '台站选择';

  @override
  String get backupSectionSubscriptions => '订阅通道';

  @override
  String get backupSectionTime => '时间服务器';

  @override
  String get backupSectionWindow => '窗口位置';

  @override
  String get backupSectionWorkspace => '主窗口布局';

  @override
  String backupSummaryChannelPrefsOne({required Object count}) {
    return '$count 个频道';
  }

  @override
  String backupSummaryChannelPrefsOther({required Object count}) {
    return '$count 个频道';
  }

  @override
  String backupSummaryDisplay({
    required Object density,
    required Object palette,
    required Object picks,
    required Object window,
  }) {
    return '密度：$density、拾取显示：$picks、配色：$palette、频谱图窗长 $window s';
  }

  @override
  String get backupSummaryEmpty => '—';

  @override
  String backupSummaryGeneral({
    required Object locale,
    required Object theme,
    required Object timezone,
  }) {
    return '$locale、$timezone、$theme主题';
  }

  @override
  String backupSummaryKeybindingsOne({required Object count}) {
    return '已更改 $count 个快捷键';
  }

  @override
  String backupSummaryKeybindingsOther({required Object count}) {
    return '已更改 $count 个快捷键';
  }

  @override
  String backupSummaryLocate({required Object model, required Object terms}) {
    return '$model、$terms';
  }

  @override
  String backupSummaryMap({required Object base_}) {
    return '底图：$base_';
  }

  @override
  String backupSummaryMonitor({
    required Object magnitude,
    required Object step,
    required Object window,
  }) {
    return '每 $step s 分析最近 $window s，震级 $magnitude 以上通知';
  }

  @override
  String backupSummaryNewerSchema({required Object schema}) {
    return '由较新版本的 QuakeNeko 保存（结构版本 $schema）';
  }

  @override
  String get backupSummaryNtpBuiltIn => '内置 NTP 服务器';

  @override
  String backupSummaryNtpServer({required Object host}) {
    return 'NTP 服务器 $host';
  }

  @override
  String backupSummaryResponsesOne({
    required Object count,
    required Object downloaded,
    required Object imported,
    required Object stations,
  }) {
    return '$count 个响应时段（导入 $imported、下载 $downloaded），共 $stations 个台站';
  }

  @override
  String backupSummaryResponsesOther({
    required Object count,
    required Object downloaded,
    required Object imported,
    required Object stations,
  }) {
    return '$count 个响应时段（导入 $imported、下载 $downloaded），共 $stations 个台站';
  }

  @override
  String get backupSummarySeparator => '、';

  @override
  String backupSummarySourcesOne({
    required Object count,
    required Object names,
  }) {
    return '$count 个数据源：$names';
  }

  @override
  String backupSummarySourcesOther({
    required Object count,
    required Object names,
  }) {
    return '$count 个数据源：$names';
  }

  @override
  String get backupSummaryStationTermsOff => '不使用测站校正';

  @override
  String get backupSummaryStationTermsOn => '使用测站校正';

  @override
  String backupSummaryStationsOne({
    required Object count,
    required Object picker,
  }) {
    return '历史数据 $count 个台站，选站模式：$picker';
  }

  @override
  String backupSummaryStationsOther({
    required Object count,
    required Object picker,
  }) {
    return '历史数据 $count 个台站，选站模式：$picker';
  }

  @override
  String backupSummarySubscriptions({
    required Object pinned,
    required Object unpinned,
  }) {
    return '手动订阅 $pinned 个频道、取消订阅 $unpinned 个频道';
  }

  @override
  String backupSummaryWindowOne({required Object count}) {
    return '$count 个窗口';
  }

  @override
  String backupSummaryWindowOther({required Object count}) {
    return '$count 个窗口';
  }

  @override
  String backupSummaryWorkspaceOne({required Object count}) {
    return '$count 行频道';
  }

  @override
  String backupSummaryWorkspaceOther({required Object count}) {
    return '$count 行频道';
  }

  @override
  String backupWhyError({required Object reason}) {
    return '无法导入：$reason';
  }

  @override
  String get backupWhyUnknown => '此版本无法识别该项目，将会跳过';

  @override
  String catalogDepth({required Object km}) {
    return '深度 $km 公里';
  }

  @override
  String catalogFetchFailed({required Object text}) {
    return '目录更新失败：$text';
  }

  @override
  String get catalogLoading => '加载目录中…';

  @override
  String get catalogNone => '近 7 天没有 M3 以上的地震';

  @override
  String get catalogRefresh => '刷新';

  @override
  String get catalogRetry => '重试';

  @override
  String get catalogSource => 'USGS・台湾周边・近 7 天・M≥3';

  @override
  String catalogUpdatedAt({required Object time}) {
    return '更新于 $time';
  }

  @override
  String get cdBufferSpan => '缓冲区段';

  @override
  String get cdColorLegendPriority => '按优先级由高到低';

  @override
  String get cdColorLegendTitle => '左侧色条颜色说明';

  @override
  String get cdCoords => '坐标（纬／经）';

  @override
  String get cdCopyAll => '复制详情';

  @override
  String get cdDuration => '缓冲总长';

  @override
  String get cdElev => '高程';

  @override
  String get cdEndpoint => '服务器端点';

  @override
  String get cdEvDistAz => '震中距／方位角';

  @override
  String get cdEvLocate => '参与定位';

  @override
  String get cdEvMagnitudes => '参与震级';

  @override
  String get cdEvNoOrigin => '当前事件尚未定位';

  @override
  String get cdEvNone => '无';

  @override
  String get cdEvNotUsed => '未使用';

  @override
  String get cdEvUsed => '已使用';

  @override
  String get cdEvent => '当前事件';

  @override
  String get cdLatency => '实时延迟';

  @override
  String get cdLoading => '正在读取通道详情…';

  @override
  String get cdMode => '运行模式';

  @override
  String get cdModeFile => '本地文件';

  @override
  String get cdModeHistory => '历史数据';

  @override
  String get cdModeLive => '实时数据流';

  @override
  String get cdNoData => '无数据';

  @override
  String get cdOrientation => '方位角／倾角';

  @override
  String get cdProtocol => '通信协议';

  @override
  String get cdQcClippedPct => '削波饱和比例';

  @override
  String get cdQcDrift10s => '10 s 基线漂移（90%）';

  @override
  String get cdQcDriftIqr => '2 s 基线漂移（IQR）';

  @override
  String get cdQcDriftP95 => '2 s 基线漂移（90%）';

  @override
  String get cdQcEncoding => '样本类型';

  @override
  String get cdQcFloat => '浮点数';

  @override
  String get cdQcInteger => '整数 ADC';

  @override
  String get cdQcLocalAc => '2 s 背景振幅';

  @override
  String get cdQcMean => '平均值（DC 偏移）';

  @override
  String get cdQcMinMax => '最小／最大值';

  @override
  String get cdQcNoSamples => '检查区间内无可用波形样本。';

  @override
  String get cdQcP2p => '峰峰值范围';

  @override
  String get cdQcPass => '通过';

  @override
  String get cdQcSamePct => '连续相同样本';

  @override
  String get cdQcStationExcluded => '本通道通过・台站已排除';

  @override
  String get cdQcStatus => 'QC 状态';

  @override
  String get cdQcWindow => 'QC 检查时长';

  @override
  String get cdRefresh => '刷新';

  @override
  String get cdRespEpoch => '响应有效时间范围';

  @override
  String get cdRespFormat => '格式与来源';

  @override
  String get cdRespMatchedDb => '响应库已应用';

  @override
  String get cdRespMatchedMetadata => '来源元数据已应用';

  @override
  String get cdRespMissing => '缺少仪器响应';

  @override
  String get cdRespMissingHint =>
      '尚未找到此通道的仪器响应，请在设置中导入 SEED RESP／SeisComP XML／StationXML。';

  @override
  String get cdRespOpenEnd => '至今';

  @override
  String get cdRespOutOfRange => '响应时间超出范围';

  @override
  String get cdRespOutOfRangeHint => '响应库有此通道记录，但有效时间范围未涵盖当前波形时刻：';

  @override
  String get cdRespScalarOnly => '仅标量灵敏度（无 PAZ）';

  @override
  String get cdRespSensitivity => '总灵敏度';

  @override
  String get cdRespStages => '滤波级数';

  @override
  String get cdRespUnits => '输入物理单位';

  @override
  String get cdResponse => '仪器响应';

  @override
  String get cdSampleRate => '采样率';

  @override
  String get cdSamplesGaps => '样本／区段／缺口';

  @override
  String cdSamplesGapsFmt({
    required Object gaps,
    required Object samples,
    required Object segments,
  }) {
    return '$samples 个 · $segments 段 · $gaps 处缺口';
  }

  @override
  String get cdSecEvent => '当前事件关联';

  @override
  String get cdSecIdentity => '台站与通道';

  @override
  String get cdSecQc => '波形质量控制（QC）';

  @override
  String get cdSecResponse => '仪器响应';

  @override
  String get cdSecSource => '数据来源与缓冲';

  @override
  String get cdSecStatus => '通道状态总览';

  @override
  String get cdSiblings => '同站通道';

  @override
  String get cdSource => '数据来源';

  @override
  String get cdSourceName => '来源名称';

  @override
  String get cdStation => '台站';

  @override
  String cdStationQcBanner({required Object reason}) {
    return '提醒：此台站的所有垂直分量均未通过 QC（$reason），整站已排除于自动拾取与震级计算。';
  }

  @override
  String cdStatusDetailGaps({required Object n}) {
    return '缓冲内有 $n 处波形缺口';
  }

  @override
  String cdStatusDetailLowRate({required Object hz}) {
    return '采样率 $hz Hz（低于 20 Hz，无法执行 AI 自动拾取）';
  }

  @override
  String get cdStatusDetailRespOutOfRange => '仪器响应有效时间不含当前波形区段，请确认导入文件的时间范围';

  @override
  String get cdTitle => '通道详情';

  @override
  String get cdUnknown => '未知';

  @override
  String channelsStationCount({required Object n}) {
    return '$n 站';
  }

  @override
  String get clockLocal => '本地';

  @override
  String get clockNtp => 'NTP';

  @override
  String get clockUtc => 'UTC';

  @override
  String confirmAutopickBody({required Object n}) {
    return '当前有 $n 个手动拾取。执行自动拾取将清除所有手动拾取并重新拾取，确定要继续吗？';
  }

  @override
  String get confirmAutopickConfirm => '清除并自动拾取';

  @override
  String get confirmAutopickTitle => '清除手动拾取并自动拾取';

  @override
  String get confirmCancel => '取消';

  @override
  String get confirmDiscard => '舍弃';

  @override
  String get confirmSaveContinue => '保存后继续';

  @override
  String get confirmSeparator => '、';

  @override
  String get confirmTitle => '未保存的更改';

  @override
  String confirmUnsavedMany({required Object events}) {
    return '事件 $events 有未保存的更改。';
  }

  @override
  String confirmUnsavedOne({required Object events}) {
    return '事件 $events 有未保存的更改。';
  }

  @override
  String get crashReload => '刷新';

  @override
  String get crashTitle => 'QuakeNeko 界面发生错误';

  @override
  String desksFull({required Object n}) {
    return '最多同时打开 $n 个审阅台。选一个关闭，就能继续。';
  }

  @override
  String get desksFullTitle => '审阅台已达上限';

  @override
  String get desksNew => '新的审阅台';

  @override
  String get desksSwitch => '切换审阅台';

  @override
  String desksUnsavedClose({required Object desk}) {
    return '关闭“$desk”会丢失这些更改。';
  }

  @override
  String get discordAdd => '新增 webhook';

  @override
  String discordAddMax({required Object max}) {
    return '最多 $max 个 webhook';
  }

  @override
  String get discordDelete => '删除 webhook';

  @override
  String get discordEmpty => '尚未设置 webhook';

  @override
  String get discordEnabled => '启用';

  @override
  String get discordErrorDuplicate => '这个 webhook 已在列表中';

  @override
  String discordErrorLabel({required Object max}) {
    return '名称最多 $max 个字';
  }

  @override
  String discordErrorMagnitude({required Object max, required Object min}) {
    return '震级门槛须介于 $min 到 $max';
  }

  @override
  String get discordErrorUrl =>
      '不是 Discord webhook URL（https://discord.com/api/webhooks/…）';

  @override
  String get discordImageTheme => '报告图配色';

  @override
  String get discordIntro => '自动定位的每一报会发送到已启用、且震级达到门槛的 webhook。';

  @override
  String get discordLabel => '名称';

  @override
  String get discordLabelPlaceholder => '名称（选填）';

  @override
  String get discordMinMagnitude => '震级门槛';

  @override
  String get discordMinMagnitudeTip => '震级达到这个值才发送到这个 webhook';

  @override
  String get discordModeEdit => '编辑同一条消息';

  @override
  String get discordModeEditHint => '每个地震一条消息，后续各报直接更新它；最多每 10 秒一次';

  @override
  String get discordModeNew => '每报发新消息';

  @override
  String get discordModeNewHint => '每一报都发一条新消息；更新报最多每 30 秒一条';

  @override
  String get discordSecretHint => 'Webhook URL 是机密：只保存在这台设备上，不会包含在设置导出文件中。';

  @override
  String get discordTest => '测试';

  @override
  String get discordTestOk => '已发送测试消息，请到 Discord 频道查看';

  @override
  String get discordTestTip => '发送一条测试消息到这个 webhook';

  @override
  String get discordTestingHint => '正在发送测试消息，最多可能需要 90 秒';

  @override
  String get discordUpdateMode => '更新方式';

  @override
  String get discordUrl => 'Webhook URL';

  @override
  String get discordUrlHide => '隐藏 URL';

  @override
  String get discordUrlPlaceholder => 'https://discord.com/api/webhooks/…';

  @override
  String get discordUrlShow => '显示 URL';

  @override
  String get discordWebhooks => 'Webhook';

  @override
  String engineVersion({required Object version}) {
    return '引擎 $version';
  }

  @override
  String get eventAddGlobalStations => '加入全球台站';

  @override
  String get eventAddGlobalStationsTip =>
      '向 FDSN 台站服务查询距震中 2°–100° 的全球宽频台网（IU、II、IC、CU、GT）垂直分量台站，按方位挑选最多 30 个加入范围，再计算震级；不会自动拾取或重新定位。';

  @override
  String eventAutoLocateIn({required Object seconds}) {
    return '$seconds 秒后自动定位';
  }

  @override
  String get eventAutoLocating => '定位中…';

  @override
  String eventAutoRelocateIn({required Object seconds}) {
    return '$seconds 秒后自动重新定位';
  }

  @override
  String eventAutoResult({
    required Object associated,
    required Object events,
    required Object unassociated,
  }) {
    return '$events 个事件 · $associated 个已关联 · $unassociated 个未关联';
  }

  @override
  String eventAutoResultMissing({
    required Object associated,
    required Object channels,
    required Object events,
    required Object unassociated,
  }) {
    return '$events 个事件 · $associated 个已关联 · $unassociated 个未关联；这些通道没有数据：$channels';
  }

  @override
  String eventAutopickHint({required Object rows}) {
    return '用波形窗格当前的 $rows 行与屏幕上的时间窗自动拾取';
  }

  @override
  String get eventAutopickNoClock => '等待引擎时钟…';

  @override
  String get eventAutopickNoRows => '波形窗格没有行：请先在左侧“台站”添加波形';

  @override
  String eventBuildingTables({required Object queued}) {
    return '正在构建 3-D 走时表（$queued 个台站排队中）';
  }

  @override
  String get eventBusy => '请先等待当前步骤完成';

  @override
  String get eventCancelled => '已取消，拾取和震源没有变更';

  @override
  String get eventCmtAxesTip => 'P 轴（压缩）与 T 轴（张力）的方位 / 倾角';

  @override
  String get eventCmtComponents => '分量';

  @override
  String get eventCmtQuality => '品质';

  @override
  String eventCmtReasonLowSnrDetail({
    required Object band,
    required Object min,
    required Object n,
  }) {
    return '低频信噪比不足（$band，合格 $n/$min 站）';
  }

  @override
  String get eventCmtReasonMagDisagreement => '反演 Mw* 与参考震级差距过大';

  @override
  String eventCmtReasonMagDisagreementDetail({required Object detail}) {
    return '反演震级差距过大（$detail）';
  }

  @override
  String get eventCmtReasonNoOrigin => '尚未定位，无法反演震源机制与波形拟合';

  @override
  String get eventCmtReasonNotRun => '尚未执行震源机制反演（请重新定位）';

  @override
  String get eventCmtReasonOutOfRange => '宽频台站距离超出格林函数库范围';

  @override
  String eventCmtReasonOutOfRangeDetail({required Object range}) {
    return '宽频台站不在适用距离内（需 $range）';
  }

  @override
  String get eventColAzimuth => '方位';

  @override
  String get eventColDistance => '距离';

  @override
  String get eventColPhase => '震相';

  @override
  String get eventColPolarity => '极性';

  @override
  String get eventColResidual => '残差';

  @override
  String get eventColStation => '站';

  @override
  String get eventColStations => '台站数';

  @override
  String get eventColTime => '时间';

  @override
  String get eventColType => '类型';

  @override
  String get eventColValue => '数值';

  @override
  String get eventColWeight => '权重';

  @override
  String get eventDepthPhasesAmbiguous => '深度震相：无法判定（多个可能深度）';

  @override
  String get eventDepthPhasesNoPeak => '深度震相：无法判定（没有清楚的峰值）';

  @override
  String eventDepthPhasesResolved({
    required Object count,
    required Object depth,
  }) {
    return '深度震相：$count 站测得 $depth km';
  }

  @override
  String eventDepthPhasesTooFew({required Object count, required Object min}) {
    return '深度震相：无法判定（可用台站不足（$count/$min））';
  }

  @override
  String get eventDepthPhasesUnavailable => '深度震相：无法判定（没有深度震相走时表）';

  @override
  String get eventDepthPhasesUnpaired => '深度震相：无法判定（震相不成对）';

  @override
  String get eventDepthPhasesUnstable => '深度震相：无法判定（结果不稳定）';

  @override
  String get eventEmptyPicks => '点击工具栏的 P 或 S，再点击波形上的到时；或使用自动拾取。';

  @override
  String get eventEmptyPicksManual => '点击工具栏的 P 或 S，再点击波形上的到时来标记。';

  @override
  String eventError({required Object text}) {
    return '发生错误：$text';
  }

  @override
  String eventExportFailed({required Object format, required Object text}) {
    return '导出 $format 失败：$text';
  }

  @override
  String eventExported({required Object format, required Object path}) {
    return '已导出 $format：$path';
  }

  @override
  String get eventFallback1d => '3-D 走时表尚未就绪，本次以 1-D 模型定位';

  @override
  String eventFarPicksRelocated({
    required Object model,
    required Object picked,
  }) {
    return '$picked 个远方台站读到 P 波，已重新定位（$model）';
  }

  @override
  String eventFarPicksRelocatedAgain({
    required Object again,
    required Object model,
    required Object picked,
  }) {
    return '$picked 个远方台站读到 P 波，其中 $again 个是按新震源再拾取一次读到的，已重新定位（$model）';
  }

  @override
  String get eventFocalMechanismTitle => '震源机制';

  @override
  String get eventFocalMechanismUnavailable => '无震源机制解';

  @override
  String eventGlobalModel({
    required Object misfit,
    required Object model,
    required Object regional,
    required Object regionalMisfit,
  }) {
    return '改以全球走时表 $model 定位，它更符合这些拾取：误差 $misfit s（$regional $regionalMisfit s）';
  }

  @override
  String eventGlobalModelOnly({required Object misfit, required Object model}) {
    return '以全球走时表 $model 定位：误差 $misfit s（区域模型均无法定位）';
  }

  @override
  String eventGlobalModelOutside({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '台站超出 $chosenModel 及其他区域模型的范围，本次以全球走时表 $model 定位（误差 $misfit s）';
  }

  @override
  String eventGlobalStationsAdded({
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object of_,
  }) {
    return '已加入 $count 个全球台站（$min°–$max°），方位覆盖 $bins/$of_';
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
    return '已加入 $count 个全球台站（$min°–$max°），方位覆盖 $bins/$of_；$missing 个台站没有数据';
  }

  @override
  String get eventGlobalStationsAllInScope => '找到的全球台站都已在范围内';

  @override
  String eventGlobalStationsFailed({required Object text}) {
    return '无法连接任何 FDSN 台站服务：$text';
  }

  @override
  String eventGlobalStationsFetchFailed({required Object text}) {
    return '无法下载全球台站的波形：$text';
  }

  @override
  String get eventGlobalStationsNoData => '选出的全球台站都没有这个事件的波形';

  @override
  String get eventGlobalStationsNoFdsn =>
      '没有可查询的 FDSN 台站服务：请先从 FDSN 来源拉取历史数据，或在设置中启用 FDSN 来源';

  @override
  String eventGlobalStationsNone({required Object services}) {
    return 'FDSN 台站服务（$services）在距震中 2°–100° 内找不到全球宽频台站';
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
    return '已加入 $count 个全球台站（$min°–$max°），方位覆盖 $bins/$of_；$picked 个台站读到 P 波，已重新定位（$model）';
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
    return '已加入 $count 个全球台站（$min°–$max°），方位覆盖 $bins/$of_；$picked 个台站读到 P 波，其中 $again 个是按新震源再拾取一次读到的，已重新定位（$model）';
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
    return '已加入 $count 个全球台站（$min°–$max°），方位覆盖 $bins/$of_；$missing 个台站没有数据；$picked 个台站读到 P 波，已重新定位（$model）';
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
    return '已加入 $count 个全球台站（$min°–$max°），方位覆盖 $bins/$of_；$missing 个台站没有数据；$picked 个台站读到 P 波，其中 $again 个是按新震源再拾取一次读到的，已重新定位（$model）';
  }

  @override
  String get eventGlobalStationsSuggest => '以全球走时表定位：加入全球台站可为远震震级补足方位覆盖';

  @override
  String get eventLoading => '正在加载此时间窗的数据…';

  @override
  String get eventLocateFirst => '请先定位';

  @override
  String eventLocatedFar({
    required Object far,
    required Object misfit,
    required Object model,
  }) {
    return '以 $model 定位，含 $far 个 1000 km 外的到时，权重只看拾取质量（误差 $misfit s）';
  }

  @override
  String get eventMagBoundCornerBelowBand =>
      '下限值：拟合的拐角频率位于可用频带下缘（不超过最低可用频率的 2 倍）';

  @override
  String get eventMagBoundMbBbSaturation => '下限值：宽频带 P 波速度在 mB_BB 8.0 以上会饱和';

  @override
  String get eventMagBoundMbSaturation => '下限值：短周期 P 波振幅在 mb 6.0 以上会饱和';

  @override
  String get eventMagBoundMjSaturation => '下限值：5 秒位移振幅在 Mj 8.0 以上会饱和';

  @override
  String get eventMagBoundMlSaturation => '下限值：Wood-Anderson 振幅在 6.5 以上会饱和';

  @override
  String get eventMagBoundMs20Saturation => '下限值：20 秒面波振幅在 Ms_20 8.0 以上会饱和';

  @override
  String get eventMagBoundMsBbSaturation => '下限值：宽频带面波速度在 Ms_BB 8.0 以上会饱和';

  @override
  String get eventMagBoundMwpSaturation => '下限值：P 波位移积分在 Mwp 7.5 以上会饱和';

  @override
  String get eventMagBoundPdSaturation => '下限值：3 秒 P 波最大位移（Pd）在 Mpd 6.0 以上会饱和';

  @override
  String get eventMagBoundPlateauBelowBand =>
      '下限值：多数台站的最低拟合频率位于 0.2 Hz 下限，而此震级的 Brune 拐角频率低于该下限的 2 倍，频谱平台位于频带以下';

  @override
  String get eventMagBoundSpectralSaturation => '下限值：Brune 频谱 Mw 在 6.0 以上会饱和';

  @override
  String get eventMagBoundStressDropImplausible =>
      '下限值：拟合拐角频率所隐含的应力降超过 100 MPa，该拐角频率并非震源的，频谱平台位于频带以下';

  @override
  String get eventMagDeepSource => '震源深度超过 60 km，Mj 公式适用于浅源地震，仅供参考。';

  @override
  String get eventMagLowerBound => '下限值：此震级在大地震时会饱和，实际震级可能更大';

  @override
  String get eventMagLowerBoundNote => '≥ 表示下限值：该方法已饱和，实际震级可能更大。';

  @override
  String get eventMagMbBbNote =>
      'mB_BB 为 IASPEI（2013）宽频带体波震级：垂直向宽频带记录上 P 波的最大地动速度（0.2–30 秒），适用于震中距 20°–100° 的台站。';

  @override
  String get eventMagMbNote =>
      'mb 为 IASPEI（2013）短周期体波震级：模拟 WWSSN 短周期垂直向地震仪上周期小于 3 秒的 P 波最大振幅，适用于震中距 20°–100° 的台站，约在 6 以上饱和。';

  @override
  String get eventMagMdNote => 'Md 依据尾波持续时间计算，不需仪器响应。';

  @override
  String get eventMagMjNote =>
      'Mj 为日本气象厅位移震级（坪井 1954）：模拟 5 秒位移地震仪的水平最大振幅，以日本数据校正，适用于 2000 km 内的浅源地震。';

  @override
  String get eventMagMs20Note =>
      'Ms_20 为 IASPEI（2013）20 秒面波震级：模拟 WWSSN 长周期垂直向地震仪上 18–22 秒瑞利波的振幅，适用于震中距 20°–160° 的台站及深度 60 km 以内的震源。';

  @override
  String get eventMagMsBbNote =>
      'Ms_BB 为 IASPEI（2013）宽频带面波震级：垂直向宽频带记录上瑞利波的最大地动速度（3–60 秒），适用于震中距 2°–160° 的台站及深度 60 km 以内的震源。';

  @override
  String get eventMagMwpNote =>
      'Mwp 为 P 波地震矩震级（Tsuboi et al. 1995），按 INGV Early-est 的做法计算：取垂直向宽频带记录 P 波位移积分在 P 后 120 秒内（S 之前）的峰值，适用于震中距 5°–105° 的台站，并加上 Bernardi et al.（2015）的距离校正，取至少 4 个台站的中位数。约 7.5 以上会低估。';

  @override
  String get eventMagMwpdNote =>
      'Mwpd 为持续时间—振幅地震矩震级（Lomax & Michelini 2009），按 INGV Early-est 的做法计算：由 P 波 1–5 Hz 包络求出各台站的震源持续时间 T0，取 T0 内（S 之前）垂直向 P 波位移正、负面积中较大者求地震矩，适用于震中距 5°–90° 的台站，并加上 Bernardi et al.（2015）的距离校正与深度校正，T0 中位数超过 90 秒时再加大地震校正，取至少 4 个台站的中位数。Early-est 仅在 Mwp 与 Mwpd 都达到约 7.0 时采用，7.2 以上优先使用。';

  @override
  String get eventMagMwwNote =>
      'Mww 为 W 相位地震矩震级（Kanamori & Rivera 2008），按 USGS 与 Duputel et al.（2012）的做法计算：以震中距 5°–90° 宽频带台站垂直向记录中 P 波到 P + 15 秒/度 × 震中距的 W 相位，配合 IRIS Syngine（PREM）格林函数反演偏量矩张量，同时求出震源机制，取至少 5 个台站。长周期的 W 相位不易饱和，USGS 对震级约 6 以上的地震多以 Mww 为代表震级。';

  @override
  String get eventMagOutOfRegion => '震中位于台湾以外，ML 公式以台湾数据校正，ML／ML* 仅供参考。';

  @override
  String get eventMagOutOfRegionMj => '震中位于日本以外，Mj（坪井公式）以日本数据校正，仅供参考。';

  @override
  String get eventMagReasonClipped => '波形削波／异常';

  @override
  String get eventMagReasonGreensFailed => '无法获取格林函数（IRIS Syngine）';

  @override
  String get eventMagReasonInsufficientWaveform => '波形长度或数据不足';

  @override
  String get eventMagReasonLowSnr => '信噪比不足';

  @override
  String get eventMagReasonMissingBroadband3c => '缺少宽频三分量';

  @override
  String get eventMagReasonMissingHorizontal => '缺少水平分量';

  @override
  String get eventMagReasonNoDataInWindow => '记录在测量时间窗之前就结束';

  @override
  String eventMagReasonNoDataInWindowDetail({required Object minutes}) {
    return '记录在测量时间窗之前就结束：需覆盖到地震发生后 $minutes 分钟';
  }

  @override
  String get eventMagReasonNoGf => '缺少格林函数库';

  @override
  String get eventMagReasonNoPPicks => '缺少 P 波拾取';

  @override
  String get eventMagReasonNoResponse => '缺少仪器响应';

  @override
  String get eventMagReasonNoWaveforms => '无可用波形数据';

  @override
  String get eventMagReasonOutOfRange => '台站超出公式适用距离';

  @override
  String eventMagReasonOutOfRangeDetail({required Object range}) {
    return '台站超出公式适用距离（需 $range）';
  }

  @override
  String get eventMagReasonPeriodOutOfRange => '周期超出震级的适用范围';

  @override
  String eventMagReasonPeriodOutOfRangeDetail({required Object range}) {
    return '周期超出震级的适用范围（$range）';
  }

  @override
  String eventMagReasonPoorFit({required Object misfit}) {
    return 'W 相位拟合不佳（误差 $misfit）';
  }

  @override
  String get eventMagReasonQualityFailed => '波形拟合未达标';

  @override
  String get eventMagReasonRecordEndsEarly => '记录太短：信号结束前就截止';

  @override
  String get eventMagReasonRecordEndsEarlyCoda => '记录太短：尾波结束前就截止';

  @override
  String get eventMagReasonRecordEndsEarlyPeak => '记录太短：振幅尚未达到峰值就截止';

  @override
  String get eventMagReasonRecordStartsLate => '记录起点太晚（触发式记录）';

  @override
  String eventMagReasonRecordStartsLateDetail({required Object need}) {
    return '记录起点太晚（触发式记录）：需在 P 波前 $need 开始';
  }

  @override
  String eventMagReasonRecordTooShort({required Object time}) {
    return '数据到 $time 才足够';
  }

  @override
  String get eventMagReasonSaturated => '已饱和或受记录长度限制';

  @override
  String get eventMagReasonSaturatedAboveLimit => '已饱和（Md 超过 4.5，不采用）';

  @override
  String get eventMagReasonSaturatedRecordLimited => '受记录长度限制（尾波长于记录，不采用）';

  @override
  String get eventMagReasonTooDeep => '震源太深，不适用面波震级';

  @override
  String eventMagReasonTooDeepDetail({required Object limit}) {
    return '震源太深，不适用面波震级（需 $limit）';
  }

  @override
  String eventMagReasonTooFewStations({
    required Object min,
    required Object n,
  }) {
    return '合格站不足（$n/$min）';
  }

  @override
  String get eventMagReasonUnavailable => '未计算';

  @override
  String eventMagReasonWithStations({
    required Object reason,
    required Object stations,
  }) {
    return '$reason：$stations';
  }

  @override
  String get eventMagReasonWrongBand => '没有可用的垂直向地震仪（频带或仪器类型不符）';

  @override
  String eventMagWarningBelowLowerBound({
    required Object bound,
    required Object diff,
    required Object scale,
  }) {
    return '比 $scale 的下限值 $bound 低 $diff';
  }

  @override
  String eventMagWarningFewStations({required Object n}) {
    return '台站数少：仅 $n 站';
  }

  @override
  String eventMagWarningMomentMismatch({
    required Object count,
    required Object diff,
    required Object median,
  }) {
    return '与其他矩震级中位数 $median 相差 $diff（$count 个矩震级）';
  }

  @override
  String eventMagWarningNearRupture({
    required Object length,
    required Object magnitude,
    required Object n,
    required Object near,
  }) {
    return '$n 站中有 $near 站距震中不到一个破裂长度（震级 $magnitude 约 $length km）';
  }

  @override
  String eventMagWarningScatter({required Object n, required Object sigma}) {
    return '台站间离散度大：σ $sigma（$n 站）';
  }

  @override
  String eventMagWarningShortWindow({
    required Object duration,
    required Object n,
    required Object short,
  }) {
    return '近场 Mw：$n 站中有 $short 站的 S 波时窗短于震源持续时间（$duration 秒）';
  }

  @override
  String get eventMagWarningUnknown => '此值可能不准确';

  @override
  String eventMagWarningLabel({required Object reasons}) {
    return '可能不准确：$reasons';
  }

  @override
  String get eventMagWarningNote => '可能不准确，点击查看原因';

  @override
  String get eventMagWarningSep => '；';

  @override
  String get eventMagWarningTitle => '可能不准确';

  @override
  String get eventMagnitudesStale => '震源或拾取已更改，震级可能已过时';

  @override
  String get eventMethodAi => 'AI 拾取';

  @override
  String get eventMethodManual => '手动';

  @override
  String eventModelInRegion({required Object model, required Object region}) {
    return '$model（$region）';
  }

  @override
  String eventModelWithFar({required Object farModel, required Object model}) {
    return '$model（1000 km 外用 $farModel）';
  }

  @override
  String eventModelWithTerms({required Object model}) {
    return '$model + 台站校正';
  }

  @override
  String eventMwwSkipClipped({required Object n}) {
    return '$n 个台站削波';
  }

  @override
  String eventMwwSkipGaps({required Object n}) {
    return '$n 个台站记录有缺口';
  }

  @override
  String eventMwwSkipGreensFailed({required Object n}) {
    return '$n 个台站无法获取格林函数';
  }

  @override
  String eventMwwSkipMedianScreen({required Object n}) {
    return '$n 个台站振幅偏离中位数过多';
  }

  @override
  String eventMwwSkipMisfitScreen({required Object n}) {
    return '$n 个台站拟合不佳';
  }

  @override
  String eventMwwSkipNoPTime({required Object n}) {
    return '$n 个台站没有 P 波到时';
  }

  @override
  String eventMwwSkipNoPolesZeros({required Object n}) {
    return '$n 个台站的响应没有极零点（仅有灵敏度）';
  }

  @override
  String eventMwwSkipNoResponse({required Object n}) {
    return '$n 个台站缺少仪器响应';
  }

  @override
  String eventMwwSkipOutOfRange({required Object n}) {
    return '$n 个台站超出 5°–90°';
  }

  @override
  String eventMwwSkipRecordStartsLate({required Object n}) {
    return '$n 个台站记录起点太晚';
  }

  @override
  String eventMwwSkipRecordTooShort({required Object n}) {
    return '$n 个台站记录太短';
  }

  @override
  String get eventMwwSkipSeparator => '、';

  @override
  String eventMwwSkipWrongBand({required Object n}) {
    return '$n 个台站不是宽频带地震仪';
  }

  @override
  String eventNeedPicks({required Object picks, required Object stations}) {
    return '请先拾取至少 4 个、覆盖 3 个以上台站（当前 $picks 个拾取、$stations 个台站）';
  }

  @override
  String get eventNoChannels => '此事件没有通道';

  @override
  String eventNoData({required Object channels}) {
    return '这些通道没有数据：$channels';
  }

  @override
  String eventNoEarthquake({required Object rejected}) {
    return '此时间窗未检测到地震（$rejected 个拾取未关联）';
  }

  @override
  String eventNoEarthquakeMissing({
    required Object channels,
    required Object rejected,
  }) {
    return '此时间窗未检测到地震（$rejected 个拾取未关联）；这些通道没有数据：$channels';
  }

  @override
  String get eventNoEventsDir => '未设置事件文件夹，无法保存或打开';

  @override
  String get eventNoMagnitude => '无法计算震级：缺少台站仪器响应或振幅';

  @override
  String get eventNoStationCoordinates => '缺少台站坐标，无法定位';

  @override
  String get eventNoStationsForTables => '没有可构建走时表的台站';

  @override
  String eventNoSuchEvent({required Object id}) {
    return '找不到事件 $id';
  }

  @override
  String get eventNoSuchPick => '找不到这个拾取';

  @override
  String get eventNothingToRedo => '没有可重做的操作';

  @override
  String get eventNothingToUndo => '没有可撤销的操作';

  @override
  String get eventOpenAnalyzeWindow => '请先打开分析时间窗';

  @override
  String eventOpenFailed({required Object name, required Object text}) {
    return '无法打开 $name：$text';
  }

  @override
  String eventOpened({required Object name}) {
    return '已打开 $name';
  }

  @override
  String get eventOriginStale => '拾取已更改，结果可能已过时';

  @override
  String eventOtherModel({
    required Object chosenMisfit,
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '改以其他地区的模型 $model 定位，它更符合这些拾取：误差 $misfit s（$chosenModel $chosenMisfit s）';
  }

  @override
  String eventOtherModelOnly({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '改以其他地区的模型 $model 定位：误差 $misfit s（$chosenModel 无法定位）';
  }

  @override
  String eventOtherModelOutside({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '台站超出 $chosenModel 的范围，本次以台站所在地区的模型 $model 定位（误差 $misfit s）';
  }

  @override
  String eventPickerModel({required Object path, required Object text}) {
    return '无法加载自动拾取模型（$path）：$text';
  }

  @override
  String get eventPickerNotBuilt => '拾取器尚未准备好';

  @override
  String eventPolarityCycle({required Object value}) {
    return '极性 $value，点击切换 ▲ ▼ ?';
  }

  @override
  String get eventRegionGeneric => '通用';

  @override
  String get eventRegionGlobal => '全球';

  @override
  String get eventRegionIndia => '印度';

  @override
  String get eventRegionItaly => '意大利';

  @override
  String get eventRegionJapan => '日本';

  @override
  String get eventRegionTaiwan => '台湾';

  @override
  String get eventRegionUsa => '美国';

  @override
  String get eventRelocate => '重新定位';

  @override
  String eventSaveFailed({required Object text}) {
    return '保存失败：$text';
  }

  @override
  String eventSaved({required Object path}) {
    return '已保存：$path';
  }

  @override
  String get eventTablesBuild => '构建';

  @override
  String eventUnknownCatalogId({required Object id}) {
    return '目录中找不到此事件（$id）';
  }

  @override
  String eventUnknownModel({required Object name}) {
    return '未知的速度模型：$name';
  }

  @override
  String get eventWaveformFitCcTip =>
      '观测与合成的相关系数（CC）：0.6 以上 ✓，0.3 以上 ⚠，低于 0.3 ✕';

  @override
  String eventWaveformFitMeta({required Object hi, required Object lo}) {
    return '位移，振幅按台站归一化 · $lo–$hi Hz';
  }

  @override
  String get eventWaveformFitNotSaved => '此事件未保存拟合波形，重新定位即可生成。';

  @override
  String get eventWaveformFitObs => '观测';

  @override
  String eventWaveformFitRowTip({
    required Object az,
    required Object dist,
    required Object shift,
    required Object station,
  }) {
    return '$station：震中距 $dist km，方位角 $az°，时间偏移 $shift s';
  }

  @override
  String get eventWaveformFitSyn => '合成';

  @override
  String get eventWaveformFitTitle => '波形拟合';

  @override
  String get eventWaveformFitUnavailable => '无波形拟合结果';

  @override
  String eventWeightCycle({required Object value}) {
    return '权重 $value，点击切换 0–4';
  }

  @override
  String eventWphaseCentroidDepth({required Object depth}) {
    return '形心深度 $depth km';
  }

  @override
  String get eventWphaseLabel => 'W 相位';

  @override
  String get eventWphaseMisfit => '误差';

  @override
  String eventpanelBeachballLabel({
    required Object dip,
    required Object rake,
    required Object strike,
  }) {
    return '震源机制 NP1 $strike/$dip/$rake';
  }

  @override
  String get eventpanelCollapse => '收起事件面板';

  @override
  String eventpanelCopyPhases({
    required Object n,
    required Object p,
    required Object s,
  }) {
    return '${p}P/${s}S（$n 站）';
  }

  @override
  String eventpanelDepth({required Object depth}) {
    return '深 $depth';
  }

  @override
  String eventpanelDepthFixed({required Object depth}) {
    return '$depth（固定）';
  }

  @override
  String get eventpanelDepthFixedHint => '测站离震中太远，无法解算深度，已固定深度';

  @override
  String get eventpanelDepthFixedShort => '固定';

  @override
  String eventpanelDepthPhases({required Object depth}) {
    return '$depth（深度震相）';
  }

  @override
  String get eventpanelDepthPhasesHint => '由远震测站的 pP、sP 深度震相测得深度';

  @override
  String eventpanelDepthPhasesMeasuredHint({
    required Object count,
    required Object error,
  }) {
    return '由 $count 个远震台站的 pP、sP 深度震相测得，±$error km';
  }

  @override
  String get eventpanelDepthPhasesShort => '深度震相';

  @override
  String eventpanelDepthPrior({required Object depth}) {
    return '$depth（区域历史深度）';
  }

  @override
  String get eventpanelDepthPriorHint =>
      '测站离震中太远，到时无法解出深度；采用此处历史地震的深度中位数（ISC 默认深度法）';

  @override
  String get eventpanelDepthPriorShort => '区域历史深度';

  @override
  String eventpanelDepthUser({required Object depth}) {
    return '$depth（手动固定）';
  }

  @override
  String get eventpanelDepthUserHint => '深度由用户手动固定';

  @override
  String get eventpanelDepthUserShort => '手动固定';

  @override
  String get eventpanelDetails => '详细参数';

  @override
  String get eventpanelEmpty => '空白';

  @override
  String get eventpanelExit => '退出事件';

  @override
  String get eventpanelExitTip => '退出当前事件并还原原本的通道与实时画面';

  @override
  String get eventpanelExpand => '展开事件面板';

  @override
  String get eventpanelExport => '导出';

  @override
  String get eventpanelMenu => '事件菜单';

  @override
  String get eventpanelNew => '新事件';

  @override
  String get eventpanelNoMagnitudeYet => '尚未计算震级';

  @override
  String get eventpanelOpenSaved => '打开已保存…';

  @override
  String get eventpanelReference => '目录参考';

  @override
  String get eventpanelSave => '保存';

  @override
  String get eventpanelSaved => '已保存';

  @override
  String get eventpanelSettings => '定位设置';

  @override
  String get eventpanelTabArrivals => '到时';

  @override
  String get eventpanelTabOverview => '概览';

  @override
  String get eventpanelTabPicks => '拾取';

  @override
  String get eventpanelTitle => '事件';

  @override
  String get eventpanelUnsaved => '未保存';

  @override
  String get eventsAssociateAll => '全部关联';

  @override
  String get eventsAuto => '自动';

  @override
  String get eventsBusy => '任务进行中';

  @override
  String get eventsCatalog => '目录';

  @override
  String get eventsChipStale => '过期';

  @override
  String get eventsChipUnlocated => '未定位';

  @override
  String get eventsClear => '清空工作区';

  @override
  String get eventsColMethod => '方法';

  @override
  String get eventsColProbability => '概率';

  @override
  String get eventsDeleteUnassociated => '删除全部未关联拾取';

  @override
  String get eventsDetected => '本次检测';

  @override
  String get eventsDetectedNone => '尚未检测到地震，请先拉取或导入波形并点击“自动拾取”。';

  @override
  String get eventsFitAll => '完整波形';

  @override
  String get eventsFocusWave => '跳转波形到此地震';

  @override
  String get eventsList => '事件列表';

  @override
  String eventsListSummary({required Object events}) {
    return '$events 个事件';
  }

  @override
  String get eventsMenu => '事件列表菜单';

  @override
  String eventsMultiCount({required Object n}) {
    return '$n 起地震';
  }

  @override
  String get eventsNextEvent => '下一起地震';

  @override
  String eventsPicksTip({required Object picks, required Object stations}) {
    return '$picks 个拾取 · $stations 站';
  }

  @override
  String get eventsPrevEvent => '上一起地震';

  @override
  String get eventsRemoveAll => '移除事件与拾取';

  @override
  String get eventsRemoveKeep => '移除事件（拾取改为未关联）';

  @override
  String get eventsRowMenu => '事件菜单';

  @override
  String get eventsSaved => '已保存';

  @override
  String get eventsSavedLoading => '读取事件文件夹中…';

  @override
  String get eventsSavedNone => '还没有已保存的事件。';

  @override
  String eventsSavedPicks({required Object n}) {
    return '$n 个拾取';
  }

  @override
  String get eventsSavedRefresh => '刷新事件文件夹';

  @override
  String eventsUnassociated({required Object count}) {
    return '未关联拾取 $count 个';
  }

  @override
  String get eventsUnassociatedNone => '没有未关联的拾取';

  @override
  String get fileAppend => '添加文件';

  @override
  String get fileAppendTip =>
      '再导入其他地震波形文件（MiniSEED / SAC / SEG-Y / SU / JMA CSV / NIED CSV / TXT / CSV）并合并到当前的数据';

  @override
  String get fileEmptyHint =>
      '支持 MiniSEED（.mseed/.seed）、SAC（二进制与 ASCII）、SEG-Y / SU、JMA 强震 CSV（UTF-8 / Shift-JIS）、NIED K-NET/KiK-net CSV、ObsPy ASCII、CWA / GDMS TXT 与 CSV，可一次选择多个文件，或从其他 App 拖进来。';

  @override
  String get fileFitRange => '完整波形';

  @override
  String get fileFitRangeTip => '缩放回已导入波形的完整时间范围';

  @override
  String get fileImport => '导入波形';

  @override
  String get fileImportTip =>
      '选择本地地震波形文件（MiniSEED / SAC / SEG-Y / SU / JMA CSV / NIED CSV / TXT / CSV）查看、拾取、定位与烈度分析';

  @override
  String fileLoadedSummary({required Object channels, required Object files}) {
    return '已加载 $files 个文件 · $channels 个通道';
  }

  @override
  String get fileReplace => '替换波形';

  @override
  String get fileReplaceTip => '清空当前波形并重新导入新的地震波形文件';

  @override
  String get filesChoose => '选择文件…';

  @override
  String filesPickerFailed({required Object error}) {
    return '无法打开文件选择器：$error';
  }

  @override
  String filesReadFailed({required Object error, required Object name}) {
    return '无法读取“$name”：$error';
  }

  @override
  String get filesReading => '正在读取文件…';

  @override
  String get filesSaveToDevice => '保存到设备…';

  @override
  String filesSaved({required Object name}) {
    return '已保存 $name';
  }

  @override
  String get filesShare => '分享文件…';

  @override
  String filesShareFailed({required Object error}) {
    return '无法分享：$error';
  }

  @override
  String get filesShareImage => '分享图片…';

  @override
  String get filesShareLog => '分享日志文件…';

  @override
  String filterBandpassHz({required Object high, required Object low}) {
    return '带通 $low–$high Hz';
  }

  @override
  String get filterCausalShort => '单向';

  @override
  String filterHighpassHz({required Object low}) {
    return '高通 $low Hz';
  }

  @override
  String filterLowpassHz({required Object high}) {
    return '低通 $high Hz';
  }

  @override
  String get filterNone => '不滤波';

  @override
  String filterOrderShort({required Object n}) {
    return '$n 阶';
  }

  @override
  String get filterZeroPhaseShort => '双向';

  @override
  String get gestureArm => '点击 P 或 S，再点击波形';

  @override
  String get gestureArmDoes => '标记到时';

  @override
  String get gestureBox => '长按后拖动';

  @override
  String get gestureBoxDoes => '放大框选的时间';

  @override
  String get gestureDoubleTapLabel => '双击行标签';

  @override
  String get gestureDoubleTapLabelDoes => '在连续记录图显示';

  @override
  String get gestureDragPick => '拖动已选中的拾取标记';

  @override
  String get gestureDragPickDoes => '移动到时';

  @override
  String get gestureHold => '单指按住';

  @override
  String get gestureHoldDoes => '十字线与读数跟随手指';

  @override
  String get gestureLongPress => '长按不移动';

  @override
  String get gestureLongPressDoes => '打开行、拾取或台站的菜单';

  @override
  String get gesturePan => '单指左右拖动';

  @override
  String get gesturePanDoes => '前后移动时间';

  @override
  String get gesturePinch => '双指捏合或张开';

  @override
  String get gesturePinchDoes => '以两指中心缩放时间';

  @override
  String get gestureScroll => '单指上下拖动';

  @override
  String get gestureScrollDoes => '滚动波形行';

  @override
  String get gestureTapLabel => '点击行标签';

  @override
  String get gestureTapLabelDoes => '选中或取消选中该行';

  @override
  String get gestureTapPick => '点击拾取标记';

  @override
  String get gestureTapPickDoes => '选中拾取并显示操作栏';

  @override
  String get gestureTapPlot => '点击波形';

  @override
  String get gestureTapPlotDoes => '只选中这一行，十字线留在该时间';

  @override
  String get gestureTitle => '手势一览';

  @override
  String heliAnalyzeSelection({required Object time}) {
    return '在手动模式分析 $time';
  }

  @override
  String get heliAtNow => '已经是最新的时间';

  @override
  String get heliAxisMinutes => '分钟';

  @override
  String get heliBack => '较早：滚动四分之一总长';

  @override
  String get heliChannel => '通道';

  @override
  String get heliChannelNone => '选择通道';

  @override
  String get heliClickHint => '点击标记时间 · 双击直接以手动模式打开分析';

  @override
  String get heliFilter => '连续记录图滤波（与波形窗格分开）';

  @override
  String get heliFollow => '跟随选中行';

  @override
  String get heliFollowTip => '勾选时，通道跟随第一个选中的波形行';

  @override
  String get heliForward => '较晚：滚动四分之一总长';

  @override
  String heliHeaderAmplitude({
    required Object clip,
    required Object half,
    required Object unit,
  }) {
    return '振幅每行 ±$half $unit（超过 ±$clip 截断）';
  }

  @override
  String heliHeaderLine({required Object n}) {
    return '每行 $n 分钟';
  }

  @override
  String heliHours({required Object n}) {
    return '$n 小时';
  }

  @override
  String get heliLineLength => '每行';

  @override
  String heliMinutes({required Object n}) {
    return '$n 分钟';
  }

  @override
  String heliNoData({required Object channel}) {
    return '$channel 在这段时间没有数据';
  }

  @override
  String get heliNow => '现在';

  @override
  String get heliNowTip => '回到现在';

  @override
  String get heliSpan => '总长';

  @override
  String get heliWaiting => '选择一个通道。';

  @override
  String get historyAgo12h => '12 小时前';

  @override
  String get historyAgo15m => '15 分前';

  @override
  String get historyAgo1h => '1 小时前';

  @override
  String get historyAgo24h => '24 小时前';

  @override
  String get historyAgo30m => '30 分前';

  @override
  String get historyAgo3h => '3 小时前';

  @override
  String get historyDuration => '时长';

  @override
  String get historyEtaEstimating => '计算剩余时间…';

  @override
  String historyEtaMinutes({required Object m, required Object s}) {
    return '预计剩余约 $m 分 $s 秒';
  }

  @override
  String historyEtaSeconds({required Object s}) {
    return '预计剩余约 $s 秒';
  }

  @override
  String get historyEtaSoon => '即将完成';

  @override
  String get historyFetch => '拉取历史';

  @override
  String get historyFitRangeTip => '缩放回已拉取历史波形的完整时间范围';

  @override
  String historyLoadedSummary({required Object channels}) {
    return '历史波形 · $channels 个通道';
  }

  @override
  String get historyLoading => '正在从服务器拉取历史波形…';

  @override
  String get historyLoadingShort => '拉取中…';

  @override
  String get historyMapBoxSelect => '框选';

  @override
  String get historyMapBoxTip => '在地图上拖动框选多个台站';

  @override
  String get historyMapHintBox => '拖动框选范围内的台站；再次点击“框选”回到拖动地图';

  @override
  String get historyMapHintClick => '点击台站即可选中／取消选中，或点击“框选”后拖动';

  @override
  String get historyMapLegendSelected => '已选';

  @override
  String historyMapLegendVerified({required Object n}) {
    return '有数据（$n）';
  }

  @override
  String get historyMapResetView => '台湾';

  @override
  String get historyMapScanNone => '此区域在该时间窗内无可用波形';

  @override
  String get historyMapScanning => '扫描中…';

  @override
  String historyMapSelectAvailable({required Object n}) {
    return '全选可用（$n）';
  }

  @override
  String get historyMapViewJapan => '日本';

  @override
  String get historyMapZoomInHint => '请放大至目标区域（如台湾、日本），自动显示该时间窗内可用台站';

  @override
  String get historyNoneLoaded => '尚未拉取历史波形';

  @override
  String get historyPickerList => '列表';

  @override
  String get historyPickerMap => '地图';

  @override
  String get historyPickerMode => '选站模式';

  @override
  String get historyReasonEmpty => '时间窗内没有样本';

  @override
  String get historyReasonError => '错误';

  @override
  String historyReasonHttp({required Object status}) {
    return 'HTTP $status';
  }

  @override
  String get historyReasonNoChannels => '台站服务查不到可用通道';

  @override
  String get historyReasonNoData => '无数据';

  @override
  String historyReasonNoDataStatus({required Object status}) {
    return '无数据（HTTP $status）';
  }

  @override
  String get historyReasonOk => '有数据';

  @override
  String get historyReasonTimeout => '超时';

  @override
  String get historyReasonTransport => '连接失败';

  @override
  String historyReportFallback({required Object n}) {
    return '$n 个台站改由其他来源获取';
  }

  @override
  String historyReportMissing({required Object n}) {
    return '$n 个台站无数据';
  }

  @override
  String get historyReportNone => '无数据';

  @override
  String get historyReportTip => '查看各台站尝试过的来源与原因';

  @override
  String historyReportTitle({
    required Object loaded,
    required Object requested,
  }) {
    return '拉取结果 · $loaded/$requested 个台站有数据';
  }

  @override
  String historyReportVia({required Object source}) {
    return '改由 $source 获取';
  }

  @override
  String get historySpan10m => '10 分钟';

  @override
  String get historySpan1h => '1 小时';

  @override
  String get historySpan2h => '2 小时';

  @override
  String get historySpan30m => '30 分钟';

  @override
  String get historySpan5m => '5 分钟';

  @override
  String get historySpan6h => '6 小时';

  @override
  String get historyStageDiscovering => '正在查询台站与通道列表…';

  @override
  String get historyStageFallback => '正在改由其他来源拉取无数据的台站…';

  @override
  String get historyStageResponses => '正在获取仪器响应…';

  @override
  String get historyStartTime => '历史开始时间';

  @override
  String historyStationsBtn({required Object n}) {
    return '台站 · $n 站';
  }

  @override
  String get historyStationsClear => '清空';

  @override
  String get historyStationsEmpty => '没有符合条件的台站';

  @override
  String get historyStationsNone => '选择台站';

  @override
  String get historyStationsRefresh => '刷新台站列表';

  @override
  String get historyStationsSearch => '搜索来源、台站、名称…';

  @override
  String get historyStationsSelectAll => '全选';

  @override
  String historyStationsSelectedSummary({
    required Object sources,
    required Object stations,
  }) {
    return '已选 $stations 站（来自 $sources 个来源）';
  }

  @override
  String get historyTimeQuick => '快速选择';

  @override
  String get historyTimeStepNext => '向后移动时间窗';

  @override
  String get historyTimeStepPrev => '向前移动时间窗';

  @override
  String get inputKeyboardOnly => '快捷键需要在本机接上实体键盘才能使用。';

  @override
  String get inspectorBuildTables => '构建 3-D 走时表';

  @override
  String get inspectorCopied => '已复制';

  @override
  String get inspectorCopySummary => '复制摘要';

  @override
  String get inspectorDepth => '深度';

  @override
  String get inspectorDmin => 'DMIN（最近台站距离）';

  @override
  String get inspectorErh => 'ERH（水平误差）';

  @override
  String get inspectorErz => 'ERZ（深度误差）';

  @override
  String get inspectorGap => 'GAP（方位角间隙）';

  @override
  String get inspectorModel => '速度模型';

  @override
  String get inspectorPhases => '震相数';

  @override
  String get inspectorPickAuto => '自动';

  @override
  String get inspectorPickDelete => '删除拾取';

  @override
  String get inspectorQuality => '定位质量';

  @override
  String inspectorResultOrigin({
    required Object depth,
    required Object lat,
    required Object lon,
  }) {
    return '$lat N $lon E · 深 $depth';
  }

  @override
  String inspectorResultPicks({
    required Object picks,
    required Object stations,
  }) {
    return '$picks 个 · $stations 站';
  }

  @override
  String get inspectorRms => 'RMS 残差';

  @override
  String get inspectorRunAuto => '自动拾取';

  @override
  String get inspectorShowOnMap => '在地图显示';

  @override
  String get inspectorStationTerms => '台站校正';

  @override
  String get inspectorStations => '台站数';

  @override
  String get inspectorStepLocate => '定位';

  @override
  String get inspectorStepMagnitude => '震级';

  @override
  String get inspectorStepPick => '拾取';

  @override
  String inspectorTablesFailed({required Object failed}) {
    return '$failed 站构建失败';
  }

  @override
  String get inspectorTablesNeeded => '尚未构建走时表，定位将以 1-D 模型代替';

  @override
  String inspectorTablesProgress({
    required Object ready,
    required Object requested,
  }) {
    return '走时表 $ready/$requested 站完成';
  }

  @override
  String get inspectorUnreliableErrors => '定位不可靠：误差无法求出';

  @override
  String get inspectorUnreliableRms => '定位不可靠：RMS 过大';

  @override
  String get inspectorVelocityModel => '速度模型';

  @override
  String get intakeDeskRelease => '松开以载入波形文件；仪器响应文件会接着询问暂时使用或保存';

  @override
  String intakeFailed({required Object error}) {
    return '无法接收文件：$error';
  }

  @override
  String intakeFolderUnreadable({required Object name}) {
    return '无法读取拖入的文件夹“$name”，请改拖文件夹里的文件';
  }

  @override
  String intakeTooMuch({required Object files, required Object megabytes}) {
    return '文件太多或太大，没有导入任何文件。一次最多 $files 个、共 $megabytes MB。';
  }

  @override
  String get jobAssociating => '关联事件中';

  @override
  String get jobCancel => '取消';

  @override
  String get jobCentroid => '形心深度搜索';

  @override
  String jobChannels({required Object done, required Object total}) {
    return '$done / $total 通道';
  }

  @override
  String get jobDepthPhases => '叠加深度震相中';

  @override
  String get jobFarPicking => '拾取远方台站中';

  @override
  String get jobFarRepicking => '按新震源再拾取远方台站中';

  @override
  String get jobGlobalAdding => '加入全球台站';

  @override
  String get jobGlobalQuery => '查询全球台站';

  @override
  String get jobGreens => '格林函数';

  @override
  String get jobLoading => '加载波形数据';

  @override
  String get jobLocating => '定位中';

  @override
  String get jobMagnitudes => '计算震级中';

  @override
  String get jobModel => '加载自动拾取模型';

  @override
  String get jobPicking => '自动拾取中';

  @override
  String jobStations({required Object done, required Object total}) {
    return '$done / $total 站';
  }

  @override
  String get keysAssociate => '把高亮的拾取加入当前事件';

  @override
  String get keysBack => '返回上一个时间窗';

  @override
  String get keysClickToRecord => '点击录制新的快捷键';

  @override
  String keysConflict({required Object action, required Object key}) {
    return '“$key”已用于“$action”，请改按其他按键。';
  }

  @override
  String get keysCustomised => '已自定义';

  @override
  String get keysDelete => '删除高亮的拾取';

  @override
  String get keysEscape => '关闭菜单或对话框 → 取消拖动 → 取消 P/S → 清除选择';

  @override
  String get keysFilter => '滤波开／关';

  @override
  String get keysGoto => '跳到时间';

  @override
  String get keysGroupGlobal => '全局';

  @override
  String get keysGroupHelicorder => '连续记录图';

  @override
  String get keysGroupWave => '波形窗格';

  @override
  String get keysHeliNow => '回到现在';

  @override
  String get keysHeliScrollLeft => '向前滚动四分之一总长';

  @override
  String get keysHeliScrollRight => '向后滚动四分之一总长';

  @override
  String get keysKindParticle => '选中行改为质点运动';

  @override
  String get keysKindSpectra => '选中行改为频谱';

  @override
  String get keysKindSpectrogram => '选中行改为频谱图';

  @override
  String get keysKindWave => '选中行改为波形';

  @override
  String get keysLive => '回到实时';

  @override
  String get keysNew => '新增空白事件，设为当前事件';

  @override
  String get keysPanLeft => '向前平移 20%';

  @override
  String get keysPanRight => '向后平移 20%';

  @override
  String get keysPickP => '在十字线处标记 P 波';

  @override
  String get keysPickS => '在十字线处标记 S 波';

  @override
  String get keysPolarityDown => '高亮拾取的极性：下 ▼';

  @override
  String get keysPolarityUnknown => '高亮拾取的极性：不明 ?';

  @override
  String get keysPolarityUp => '高亮拾取的极性：上 ▲';

  @override
  String get keysRecordHint => '点击按键栏位即可录制，按 Esc 取消。';

  @override
  String get keysRecording => '按下按键…';

  @override
  String get keysRecordingTip => '请按下新的快捷键组合，或按 Esc 取消';

  @override
  String get keysRedo => '重做';

  @override
  String get keysResetAll => '全部恢复默认';

  @override
  String get keysResetOne => '恢复此项默认值';

  @override
  String get keysSave => '保存事件';

  @override
  String get keysSelectAll => '全选波形行';

  @override
  String get keysSelectDown => '选择下一行';

  @override
  String get keysSelectUp => '选择上一行';

  @override
  String get keysSettings => '设置';

  @override
  String get keysShortcuts => '快捷键一览';

  @override
  String get keysUnassociate => '把高亮的拾取移出事件';

  @override
  String get keysUndo => '撤销（拾取、震源与震级）';

  @override
  String get keysWeight => '高亮拾取的权重 0–4';

  @override
  String get keysZoomIn => '以中心放大 ×2';

  @override
  String get keysZoomOut => '以中心缩小 ×2';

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
  String get liveAlertLabel => '地震警报';

  @override
  String liveAlertMoreTip({required Object n}) {
    return '还有 $n 条警报，关闭这条后显示下一条';
  }

  @override
  String get liveAlertReview => '审阅';

  @override
  String get liveAlertReviewTip => '在审阅台打开这个事件';

  @override
  String get liveEventsDetails => '详情';

  @override
  String get liveEventsFilter => '事件来源';

  @override
  String liveEventsGroupError({required Object group, required Object text}) {
    return '$group：$text';
  }

  @override
  String get liveEventsGroupSaved => '已存';

  @override
  String get liveEventsNoneSelected => '点击列表中的事件即可查看摘要';

  @override
  String get liveEventsReview => '审阅';

  @override
  String get liveEventsReviewTip => '在审阅台打开此事件';

  @override
  String get liveEventsReviewed => '已审阅';

  @override
  String get liveEventsReviewedTip => '已审阅：这个自动事件已审阅并保存';

  @override
  String get liveHealthClearTip => '再次点击显示全部台站';

  @override
  String get liveHealthDanger => '异常';

  @override
  String liveHealthFilterTip({required Object state}) {
    return '只显示“$state”的台站';
  }

  @override
  String get liveHealthLabel => '台站状态';

  @override
  String liveHealthLag({required Object s}) {
    return '延迟 $s s';
  }

  @override
  String get liveHealthNone => '无数据';

  @override
  String get liveHealthOk => '正常';

  @override
  String get liveHealthWarn => '注意';

  @override
  String get liveShellOpenReview => '打开审阅台';

  @override
  String get liveShellOpenReviewTip =>
      '打开审阅台，可拉取历史波形或导入文件进行拾取、定位与震级计算（实时监视会持续运行）';

  @override
  String get liveShellRoleTip => '实时监视：数据流、自动监测与警报；编辑请到审阅台';

  @override
  String get logAll => '全部';

  @override
  String get logAutoscroll => '自动滚动';

  @override
  String get logClear => '清除';

  @override
  String get logCopied => '已复制';

  @override
  String get logCopy => '复制';

  @override
  String get logEmpty => '没有消息。';

  @override
  String logFailed({required Object error}) {
    return '无法获取日志：$error';
  }

  @override
  String get logHeader => '运行日志';

  @override
  String get logHint => '长按一行可以复制。密码与令牌会遮住。';

  @override
  String get logOpenFolder => '打开日志文件夹';

  @override
  String get logSearch => '搜索模块或消息…';

  @override
  String get logShareNone => '还没有日志文件';

  @override
  String get mapAutoHint => '点击打开这个自动事件';

  @override
  String get mapBase => '底图';

  @override
  String get mapBaseStandard => '标准';

  @override
  String get mapBaseStreets => '街道';

  @override
  String get mapBaseTerrain => '地形';

  @override
  String get mapCatalogHint => '点击加载这个地震';

  @override
  String get mapFitEvent => '事件';

  @override
  String get mapFitEventTip => '移到震源，没有震源时移到目录参考';

  @override
  String get mapFitStations => '全部台站';

  @override
  String get mapFitStationsTip => '缩放到所有台站';

  @override
  String mapIntensityCaption({
    required Object end,
    required Object measured,
    required Object start,
    required Object total,
  }) {
    return '$start–$end · 测得 $measured/$total 站';
  }

  @override
  String mapIntensityError({required Object error}) {
    return '烈度计算失败：$error';
  }

  @override
  String mapIntensityProgress({required Object done, required Object total}) {
    return '计算台站 $done/$total';
  }

  @override
  String get mapIntensityReading => '正在计算烈度…';

  @override
  String get mapIntensityWindowTooLong => '时间窗超过 30 分钟，请缩小范围后再计算烈度';

  @override
  String get mapLegend => '图例';

  @override
  String get mapLegendAuto => '自动检测：定案、更新中';

  @override
  String get mapLegendAutoNewest => '最新自动检测';

  @override
  String mapLegendBelowScale({required Object step}) {
    return '未达 $step';
  }

  @override
  String get mapLegendCatalog => '目录地震';

  @override
  String get mapLegendCircleP => 'P 到时定位圆';

  @override
  String get mapLegendCircleS => 'S 到时定位圆';

  @override
  String get mapLegendErh => '水平误差（ERH）';

  @override
  String get mapLegendEvent => '当前事件';

  @override
  String get mapLegendEvents => '事件';

  @override
  String get mapLegendReference => '目录震源';

  @override
  String get mapLegendSize => '震级（圆的大小）';

  @override
  String get mapLegendSource => '当前事件的来源';

  @override
  String get mapLegendStationHidden => '无波形行';

  @override
  String get mapLegendStationMag => '参与震级计算';

  @override
  String get mapLegendStationShown => '有波形行';

  @override
  String get mapLegendStationUsed => '参与定位';

  @override
  String get mapLegendStations => '台站';

  @override
  String get mapLegendWorkspace => '其他事件';

  @override
  String get mapMode => '地图模式';

  @override
  String get mapModeIntensity => '烈度';

  @override
  String get mapModeLocate => '定位';

  @override
  String get mapNoChannels => '没有通道';

  @override
  String get mapNoEvent => '还没有震源或目录参考';

  @override
  String get mapNoStations => '还没有台站位置';

  @override
  String get mapScale => '烈度标准';

  @override
  String get mapScaleCsis => '中国 CSIS 烈度';

  @override
  String get mapScaleCwa => '台湾 CWA 2020';

  @override
  String get mapScaleCwaOld => 'CWA 旧制（2020 年以前）';

  @override
  String get mapScaleJma => '日本 JMA 震度';

  @override
  String get mapScaleLpgm => '日本 LPGM 长周期';

  @override
  String get mapScaleMmi => '美国 USGS MMI';

  @override
  String get mapShareCopiedNotice => '已复制 1920×1080 烈度分布图到剪贴板。';

  @override
  String get mapShareHint => '纯 Rust 无头矢量绘制，按当前烈度标准画出时间窗内各台站的烈度。';

  @override
  String get mapShareIntensity => '分享烈度图';

  @override
  String get mapShareIntensityEmpty => '此时间窗内没有台站测得烈度';

  @override
  String get mapShareIntensityReading => '仍在计算烈度，有台站测得烈度后才能分享';

  @override
  String get mapShareIntensityTip => '将当前显示的烈度分布图导出为 1920×1080 图片分享';

  @override
  String get mapShareRendering => '正在绘制高分辨率烈度分布图…';

  @override
  String get mapShareSavedNotice => '已保存烈度分布图。';

  @override
  String get mapShareTitle => '分享烈度分布图';

  @override
  String get mapShowCatalog => '目录地震';

  @override
  String get mapShowCircles => '定位圆';

  @override
  String get mapShowLabels => '台站代码';

  @override
  String get mapStationAnomaly => '异常台站（已排除）';

  @override
  String get mapStationHint => '点击加入或移除垂直分量；长按打开菜单';

  @override
  String get mapStationLocateUsed => '已参与定位';

  @override
  String get mapStationMagUsed => '已参与震级计算';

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
    return '单轴 PGA $pga gal · PGV $pgv cm/s';
  }

  @override
  String mapTipSva({required Object value}) {
    return 'Sva $value cm/s';
  }

  @override
  String get mapWorkspaceCurrent => '当前事件';

  @override
  String get mapWorkspaceHint => '点击设为当前事件';

  @override
  String get modeAnalyzeInManual => '在手动模式重新分析';

  @override
  String get modeAnalyzeWindowManual => '在手动模式分析此时间窗…';

  @override
  String get modeFile => '文件';

  @override
  String get modeHistory => '历史';

  @override
  String get modeManual => '手动';

  @override
  String get modeManualEmptyTitle => '手动分析模式';

  @override
  String monitorAlertDepth({required Object km}) {
    return '深 $km km';
  }

  @override
  String monitorAlertTitle({required Object mag}) {
    return '$mag 自动定位';
  }

  @override
  String get monitorControlTip => '自动监测：点击查看状态、开始或停止';

  @override
  String get monitorCycleMs => '周期耗时';

  @override
  String get monitorDelete => '删除自动事件';

  @override
  String get monitorDeleteBody => '确定要删除此自动事件吗？列表记录与对应的 XML 定位文件将一并删除，且无法恢复。';

  @override
  String get monitorDeleteConfirm => '删除';

  @override
  String get monitorDeleteTitle => '删除自动事件';

  @override
  String get monitorDepth => '深度';

  @override
  String get monitorEventsToday => '今日事件数';

  @override
  String get monitorInvalidInteger => '请输入整数';

  @override
  String get monitorInvalidNumber => '请输入数字';

  @override
  String monitorInvalidRange({required Object max, required Object min}) {
    return '须介于 $min 到 $max 之间';
  }

  @override
  String monitorInvalidStation({required Object code}) {
    return '“$code”不是 NET.STA 台站代码';
  }

  @override
  String monitorInvalidWindowStep({required Object min}) {
    return '至少要是周期的两倍（$min 秒）';
  }

  @override
  String get monitorLabel => '自动监测';

  @override
  String get monitorLag => '延迟';

  @override
  String get monitorLastCycle => '上一轮';

  @override
  String get monitorNone => '尚无自动事件';

  @override
  String get monitorNoneHint => '在顶栏“自动监测”按开始，会从实时数据自动定位地震。';

  @override
  String get monitorNotReported => '引擎尚未报告监测状态';

  @override
  String get monitorOpenFolder => '打开自动事件文件夹';

  @override
  String get monitorOpenHint => '点击打开为当前事件';

  @override
  String get monitorPicks10m => '近 10 分钟拾取数';

  @override
  String monitorPicksTip({required Object picks, required Object stations}) {
    return '$picks 个拾取 · $stations 个台站';
  }

  @override
  String get monitorQuality => '定位质量';

  @override
  String get monitorReplay => '回放中';

  @override
  String get monitorReplayWindow => '回放时间窗';

  @override
  String get monitorStart => '开始';

  @override
  String get monitorStateError => '错误';

  @override
  String get monitorStateNoData => '台站不足';

  @override
  String get monitorStateRunning => '运行中';

  @override
  String get monitorStateStopped => '已停止';

  @override
  String get monitorStations => '监测台站';

  @override
  String get monitorStatusFinal => '定案';

  @override
  String monitorStatusOpen({required Object revision}) {
    return '更新中 r$revision';
  }

  @override
  String get monitorStatusWithdrawn => '撤销';

  @override
  String get monitorStop => '停止';

  @override
  String get monitorToastClose => '关闭通知';

  @override
  String get monitorUnread => '上次查看后有变更';

  @override
  String get notifyGone => '自动事件里已经没有这个地震，可能已删除，或超过保留期限。';

  @override
  String get notifyNoAnswer => '引擎没有响应。请稍后从自动事件列表打开。';

  @override
  String get notifyOpenFailed => '无法打开这个地震';

  @override
  String get panelChannels => '台站';

  @override
  String panelCloseNamed({required Object name}) {
    return '关闭“$name”面板';
  }

  @override
  String get panelCollapse => '收起面板';

  @override
  String get panelExpand => '展开面板';

  @override
  String get panelHelicorder => '连续记录图';

  @override
  String get panelLog => '日志';

  @override
  String get panelMap => '地图';

  @override
  String panelOpenNamed({required Object name}) {
    return '打开“$name”面板';
  }

  @override
  String get panelResize => '拖动调整面板宽度';

  @override
  String get panelTapToClose => '点击关闭面板';

  @override
  String get pickAssociate => '加入当前事件';

  @override
  String pickEvent({required Object number}) {
    return '事件 #$number';
  }

  @override
  String pickSwitchEvent({required Object number}) {
    return '切换到事件 #$number';
  }

  @override
  String pickTip({
    required Object method,
    required Object owner,
    required Object probability,
  }) {
    return '$owner · $method · 概率 $probability';
  }

  @override
  String get pickUnassociate => '移出事件';

  @override
  String get pickUnassociated => '未关联';

  @override
  String get pickbarDeselect => '取消选中';

  @override
  String get pickbarDragHint => '拖动已选中的标记可移动到时';

  @override
  String pickbarEarlier({required Object step}) {
    return '提前 $step 秒';
  }

  @override
  String pickbarLater({required Object step}) {
    return '延后 $step 秒';
  }

  @override
  String get pickbarSelectHint => '点击波形上的拾取标记即可修改';

  @override
  String pickbarSelected({
    required Object phase,
    required Object station,
    required Object time,
  }) {
    return '已选中 $station 的 $phase，$time';
  }

  @override
  String get pickbarTitle => '拾取操作';

  @override
  String pickbarWeightValue({required Object n}) {
    return '权重 $n';
  }

  @override
  String get qcReasonBaselineDrift => '长时间基线漂移';

  @override
  String get qcReasonClipped => '波形削波饱和';

  @override
  String get qcReasonDeadChannel => '通道无信号／异常';

  @override
  String get qcReasonTeleseismic => '远地地震长周期波，仪器正常';

  @override
  String get responsesClear => '清空';

  @override
  String get responsesClearConfirm => '确认清空';

  @override
  String get responsesDeleteEpoch => '删除此时段';

  @override
  String get responsesDropHint => '松开以导入响应文件或文件夹（同时段自动覆盖）';

  @override
  String get responsesEpochOpen => '至今';

  @override
  String get responsesImport => '导入文件';

  @override
  String get responsesImportFolder => '导入文件夹';

  @override
  String responsesImportResult({
    required Object added,
    required Object files,
    required Object replaced,
  }) {
    return '导入完成：扫描 $files 文件 · 新增 $added 条 · 覆盖 $replaced 条';
  }

  @override
  String responsesInventoryBadge({
    required Object epochs,
    required Object stations,
  }) {
    return '响应库：$stations 站 · $epochs 时段';
  }

  @override
  String responsesLastImport({
    required Object added,
    required Object files,
    required Object replaced,
  }) {
    return '上次导入：扫描 $files 文件 · 新增 $added 条 · 覆盖 $replaced 条';
  }

  @override
  String get responsesSearchEmpty => '未找到匹配的响应记录';

  @override
  String get responsesSearchPlaceholder => '搜索台网、台站、通道或源文件…';

  @override
  String get responsesSectionHint =>
      '支持 SEED RESP、SeisComP XML、StationXML 导入；重复的（通道、起始时间）会自动覆盖。';

  @override
  String get responsesSectionTitle => '仪器响应数据库';

  @override
  String responsesSummaryCounts({
    required Object channels,
    required Object epochs,
    required Object stations,
  }) {
    return '$stations 站 · $channels 通道 · $epochs 时段';
  }

  @override
  String get responsesTemporaryBadge => '暂时';

  @override
  String responsesTemporaryCounts({required Object epochs}) {
    return '另有暂时 $epochs 时段';
  }

  @override
  String get responsesTemporaryRemove => '移除';

  @override
  String get responsesTemporaryRemoveAll => '全部移除';

  @override
  String get responsesTemporaryResponse => '暂时响应';

  @override
  String get responsesTemporarySave => '保存';

  @override
  String get responsesTemporarySaveAll => '全部保存';

  @override
  String get responsesTemporaryTitle => '暂时使用中（关闭 QuakeNeko 后移除）';

  @override
  String responsesUseFiles({required Object count, required Object names}) {
    return '$count 个响应文件：$names';
  }

  @override
  String get responsesUseSaved => '保存到响应库';

  @override
  String get responsesUseSavedHint => '之后每次都会使用，可在 设置 › 仪器响应 管理。';

  @override
  String get responsesUseTemporary => '暂时使用';

  @override
  String get responsesUseTemporaryHint =>
      '只在本次打开期间有效，关闭 QuakeNeko 后自动移除，不会写入响应库。';

  @override
  String get responsesUseTitle => '要如何使用这些仪器响应？';

  @override
  String get reviewInspectorNoOrigin => '尚未定位';

  @override
  String get reviewInspectorSummary => '摘要';

  @override
  String get reviewShellByDistance => '按震中距排序';

  @override
  String get reviewShellDataTab => '数据';

  @override
  String get reviewShellEmptyHint =>
      '在左侧“数据”拉取历史波形，或直接导入／拖入 MiniSEED、SAC、SEG-Y、TXT、CSV 文件。';

  @override
  String get reviewShellRole => '审阅';

  @override
  String get reviewShellRoleReference => '目录地震公布的震级，仅供参考；此审阅台尚未计算震级';

  @override
  String get reviewShellRoleTip => '审阅台：加载事件的数据，拾取、定位、计算震级并保存';

  @override
  String reviewShellScopeAuto({required Object id}) {
    return '自动事件 $id';
  }

  @override
  String reviewShellScopeCatalog({required Object id}) {
    return '目录地震 $id';
  }

  @override
  String get reviewShellScopeFailed => '拉取失败';

  @override
  String reviewShellScopeLoading({
    required Object done,
    required Object percent,
    required Object total,
  }) {
    return '拉取中 $done / $total · $percent%';
  }

  @override
  String get reviewShellScopeNone => '尚未加载数据';

  @override
  String get reviewShellScopeQuery => '历史查询';

  @override
  String reviewShellScopeSaved({required Object id}) {
    return '已存事件 $id';
  }

  @override
  String get reviewShellScopeTip => '这个审阅台加载的数据；点击切换到“数据”标签页，拉取历史波形或导入文件';

  @override
  String get reviewDeskClose => '关闭审阅台';

  @override
  String reviewDeskFailed({required Object error}) {
    return '引擎拒绝了请求：$error';
  }

  @override
  String get reviewDeskFailedTitle => '审阅台无法使用';

  @override
  String get reviewDeskMapHint => '点一下台站即可选取，再点一下取消';

  @override
  String get reviewDeskOpening => '正在打开审阅台…';

  @override
  String get reviewDeskProbeFailed => '没有任何数据源响应，请检查网络后重试。';

  @override
  String get reviewDeskUnsavedClose => '关闭审阅台会丢失这些更改。';

  @override
  String get reviewDeskWindowAtNow => '时间窗已到现在';

  @override
  String get settingsAboutCommit => '提交版本';

  @override
  String get settingsAboutData => '数据、模型与字体';

  @override
  String get settingsAboutDataHint => 'QuakeNeko 使用的数据与各自的许可条件。点一下可打开来源。';

  @override
  String get settingsAboutEngine => '引擎';

  @override
  String get settingsAboutFonts => '报告图的字体';

  @override
  String get settingsAboutLicense =>
      '本程序是自由软件，采用 GNU Affero 通用公共许可证第 3 版（AGPL-3.0-only）。';

  @override
  String get settingsAboutLicenseText => '许可证全文';

  @override
  String get settingsAboutLicenseTitle => '许可证';

  @override
  String settingsAboutLinkFailed({required Object error}) {
    return '无法打开链接：$error';
  }

  @override
  String get settingsAboutMaps => '地图';

  @override
  String get settingsAboutPackages => '软件包许可证';

  @override
  String get settingsAboutPicking => '自动拾取与深度';

  @override
  String get settingsAboutSource => '源代码';

  @override
  String get settingsAboutVelocity => '速度模型与走时表';

  @override
  String get settingsBackgroundRun => '后台运行';

  @override
  String get settingsBackgroundRunLabel => '关闭窗口时最小化到系统托盘继续监测';

  @override
  String get settingsBackgroundRunTip =>
      '关闭主窗口后程序仍在后台运行并接收地震信号；可从系统托盘图标再次打开或退出。';

  @override
  String get settingsBackupNothingTicked => '请先勾选至少一个项目';

  @override
  String settingsBackupShared({required Object name, required Object size}) {
    return '已导出 $name（$size）';
  }

  @override
  String get settingsCatAbout => '关于';

  @override
  String get settingsCatBackup => '备份';

  @override
  String get settingsCatDiscord => 'Discord 通知';

  @override
  String get settingsCatDisplay => '显示与波形';

  @override
  String get settingsCatGeneral => '常规';

  @override
  String get settingsCatMonitor => '自动监测';

  @override
  String get settingsCatSources => '数据来源';

  @override
  String get settingsCatTime => '时间与网络';

  @override
  String get settingsDensity => '密度';

  @override
  String get settingsDensityCompact => '紧凑';

  @override
  String get settingsDensitySpacious => '宽松';

  @override
  String get settingsDensityStandard => '标准';

  @override
  String get settingsDensityTip => '文字、按钮、列表行与波形标签的大小。紧凑放得最多；标准更容易点击；宽松适合平板与演示';

  @override
  String get settingsEventFolder => '事件文件夹';

  @override
  String get settingsHardwareAcceleration => '硬件加速';

  @override
  String get settingsHardwareAccelerationLabel => '启用 GPU 硬件加速';

  @override
  String get settingsHardwareAccelerationRestart => '更改将在重新启动后完全生效';

  @override
  String get settingsHardwareAccelerationTip =>
      '使用 GPU 加速波形、频谱图与地图绘制（默认开启）；如遇画面异常或黑屏可关闭。';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsLanguageSystem => '跟随系统';

  @override
  String get settingsLogFolder => '日志文件夹';

  @override
  String get settingsLogRotationHint =>
      '每日或单文件达 10 MB 换新文件，保留最近 7 天（上限 30 个文件）';

  @override
  String get settingsMonitor => '自动监测';

  @override
  String get settingsMonitorAdvanced => '高级';

  @override
  String get settingsMonitorAutostart => '启动时自动开始';

  @override
  String get settingsMonitorExclude => '排除台站';

  @override
  String get settingsMonitorExcludeHint => '以逗号分隔的 NET.STA，例如 TW.NACB, IU.TATO';

  @override
  String get settingsMonitorPopup => '自动定位到地震时发出系统通知';

  @override
  String get settingsMonitorPopupTip =>
      '新地震达到通知阈值时发出系统通知，离开 App 也看得到。系统会先询问权限。';

  @override
  String get settingsMonitorSound => '提示音';

  @override
  String get settingsMonitorSoundTest => '测试音效';

  @override
  String get settingsMonitorStep => '周期（s）';

  @override
  String get settingsMonitorThreshold => '通知阈值';

  @override
  String get settingsMonitorThresholdTip => '震级达到这个值时通知（优先用 ML）';

  @override
  String get settingsMonitorWindow => '关联时间窗（s）';

  @override
  String get settingsNotificationsAllow => '允许通知';

  @override
  String get settingsNotificationsDenied =>
      '系统目前不允许 QuakeNeko 发出通知。可以在这里允许；如果之前拒绝过，请到系统设置开启。';

  @override
  String get settingsNtp => 'NTP 服务器';

  @override
  String get settingsNtpBuiltin => '内置（time.exptech.com.tw）';

  @override
  String settingsNtpInUse({required Object server}) {
    return '使用中：$server';
  }

  @override
  String get settingsNtpInvalid => '服务器名称无效';

  @override
  String get settingsNtpSet => '应用';

  @override
  String settingsNtpSynced({required Object ms}) {
    return '已同步，时差 $ms 毫秒';
  }

  @override
  String get settingsNtpUnsynced => '尚未同步';

  @override
  String get settingsPaletteGrayscale => '灰度（传统地震仪）';

  @override
  String get settingsPaletteInferno => 'Inferno（熔岩）';

  @override
  String get settingsPaletteMagma => 'Magma（岩浆）';

  @override
  String get settingsPalettePlasma => 'Plasma（电浆）';

  @override
  String get settingsPaletteSwarm => 'Swarm（经典 Jet）';

  @override
  String get settingsPaletteTurbo => 'Turbo（高对比彩虹）';

  @override
  String get settingsPaletteViridis => 'Viridis（翠蓝）';

  @override
  String get settingsResponsesTab => '仪器响应';

  @override
  String get settingsSpectroPalette => '频谱图配色样式';

  @override
  String get settingsSpectroPaletteTip => '即时切换所有频谱图与色阶图例的配色';

  @override
  String get settingsStartupSpan => '启动时默认时长';

  @override
  String get settingsStartupSpanTip => '每次启动实时模式时波形窗格默认显示的时长（默认 10 分钟）';

  @override
  String get settingsTheme => '主题';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsThemeLight => '浅色';

  @override
  String get settingsThemeSystem => '跟随系统';

  @override
  String get settingsTimezone => '时区';

  @override
  String get settingsTimezoneTaipei => 'UTC+8（台北）';

  @override
  String get settingsTimezoneUtc => 'UTC';

  @override
  String get shareButton => '分享定位图片…';

  @override
  String get shareButtonShort => '分享';

  @override
  String get shareCopied => '已复制';

  @override
  String get shareCopiedNotice => '已复制 1920×1080 定位报告图片到剪贴板。';

  @override
  String get shareCopy => '复制图片';

  @override
  String get shareCopyFailed => '复制图片失败。';

  @override
  String get shareCopyUnsupported => '此环境不支持直接复制图片，请改用“保存 PNG…”。';

  @override
  String get shareHint => '纯 Rust 无头矢量绘制，含台湾底图、误差圈、震源机制与波形。';

  @override
  String get shareLocateFirst => '请先完成地震定位再分享图片';

  @override
  String get shareRendering => '正在绘制高分辨率定位图…';

  @override
  String get shareSave => '保存 PNG…';

  @override
  String get shareSavedNotice => '已保存定位报告图片。';

  @override
  String get shareTheme => '图片主题';

  @override
  String get shareThemeDark => '深色主题';

  @override
  String get shareThemeLight => '浅色主题';

  @override
  String get shareTitle => '分享地震定位报告图片';

  @override
  String get sourceConnected => '已连接';

  @override
  String get sourceConnecting => '连接中…';

  @override
  String get sourceDisconnected => '已断开';

  @override
  String sourceError({required Object detail}) {
    return '错误：$detail';
  }

  @override
  String get sourceReconnecting => '重新连接中…';

  @override
  String get sourceStarting => '启动中…';

  @override
  String get sourcesAdd => '新增来源';

  @override
  String get sourcesAddTitle => '新增数据来源';

  @override
  String get sourcesApply => '应用并连接';

  @override
  String get sourcesAutoConnect => '启动时自动连接';

  @override
  String get sourcesAutoConnectHint => '关闭时程序启动不会自动连接此来源，需手动连接';

  @override
  String get sourcesBrowseGlobal => '浏览服务器全球台站';

  @override
  String get sourcesBrowserApply => '应用订阅';

  @override
  String get sourcesBrowserAvailable => '可订阅';

  @override
  String sourcesBrowserChannelCount({required Object n}) {
    return '$n 个通道';
  }

  @override
  String get sourcesBrowserEmpty => '当前没有已连接的 SeedLink 服务器台站。';

  @override
  String get sourcesBrowserFilterAll => '全部';

  @override
  String get sourcesBrowserFilterUnsubscribed => '未订阅';

  @override
  String get sourcesBrowserFocusWorld => '全球';

  @override
  String get sourcesBrowserLoading => '正在加载服务器台站列表…';

  @override
  String sourcesBrowserMapHint({required Object n}) {
    return '已标注 $n 站 · 点击切换订阅，或点击“框选”后拖动';
  }

  @override
  String get sourcesBrowserSearchHint => '搜索台站代码、台网或站名…';

  @override
  String sourcesBrowserSelectedCount({required Object n}) {
    return '已订阅 $n 站';
  }

  @override
  String get sourcesBrowserSubscribed => '已订阅';

  @override
  String sourcesBrowserSummary({
    required Object nets,
    required Object stations,
  }) {
    return '$stations 站 · $nets 网';
  }

  @override
  String get sourcesBrowserTitle => '浏览服务器全球台站';

  @override
  String sourcesBrowserTruncated({required Object n}) {
    return '还有 $n 个台站未显示，请输入更精确的关键词或切换到地图选择。';
  }

  @override
  String get sourcesBuiltin => '默认';

  @override
  String sourcesChannelCount({required Object n}) {
    return '$n 通道';
  }

  @override
  String get sourcesConnectAll => '全部连接';

  @override
  String get sourcesDelete => '删除来源';

  @override
  String get sourcesDisable => '停用来源';

  @override
  String get sourcesDisconnectAll => '全部断开';

  @override
  String get sourcesDisconnectOne => '断开';

  @override
  String get sourcesDragHandle => '拖动调整排序';

  @override
  String get sourcesDragPriorityHint => '拖动调整 FDSN 优先顺序';

  @override
  String get sourcesEditTitle => '编辑数据来源';

  @override
  String get sourcesEnable => '启用来源';

  @override
  String get sourcesEnabled => '启用此来源';

  @override
  String sourcesEnabledCount({required Object n}) {
    return '已启用 $n 个来源';
  }

  @override
  String get sourcesEnabledHint => '关闭时仅保存设置，暂不连接使用';

  @override
  String get sourcesEndpointFdsn => 'FDSN 基础网址（不含 /fdsnws）';

  @override
  String get sourcesEndpointHost => '服务器地址（host:port）';

  @override
  String get sourcesFilter => '通道筛选规则（选填）';

  @override
  String get sourcesFilterHint =>
      '支持通配符 * 与 ?，以逗号分隔（例：TW.*.*.BH?, IU.TATO.00.BH?）；留空则自动发现。';

  @override
  String get sourcesIntro => '可同时启用多个 SeedLink、FDSN、Winston 或 Earthworm 来源。';

  @override
  String get sourcesManage => '管理数据来源…';

  @override
  String get sourcesName => '名称';

  @override
  String get sourcesNamePlaceholder => 'GEOFON / 本地 SeedLink';

  @override
  String get sourcesNoMatch => '没有匹配的台站。';

  @override
  String get sourcesNoStations => '暂无台站。请连接数据源或刷新台站。';

  @override
  String get sourcesNoneEnabled => '尚未启用任何来源';

  @override
  String get sourcesPairedFdsn => '辅助 FDSN 网址（选填，用于台站坐标与历史回补）';

  @override
  String get sourcesPollSecs => '实时轮询间隔（秒）';

  @override
  String get sourcesPresets => '快速添加常用公开／本地来源';

  @override
  String get sourcesProtoEarthworm => 'Earthworm WaveServerV';

  @override
  String get sourcesProtoFdsn => 'FDSN Web Services';

  @override
  String get sourcesProtoSeedlink => 'SeedLink v3/v4';

  @override
  String get sourcesProtoWinston => 'Winston Wave Server (WWS)';

  @override
  String get sourcesProtocol => '通信协议';

  @override
  String get sourcesRefreshFdsn => '强制刷新 FDSN';

  @override
  String get sourcesRefreshFdsnDone => '已清除缓存并重新拉取此来源的 FDSN 台站与数据';

  @override
  String get sourcesRefreshingFdsn => '刷新中…';

  @override
  String get sourcesSaveItem => '保存来源';

  @override
  String get sourcesSearchHint => '搜索台站、名称、通道';

  @override
  String get sourcesSectionDisabled => '未启用';

  @override
  String get sourcesSectionEnabled => '已启用';

  @override
  String get sourcesServerMatches => '服务器可用通道';

  @override
  String get sourcesShowChannel => '显示于波形';

  @override
  String get sourcesSubscribeStation => '订阅';

  @override
  String sourcesSubscribedOfTotal({
    required Object channels,
    required Object stations,
    required Object total,
  }) {
    return '已订阅 $stations/$total 站 · $channels 通道';
  }

  @override
  String sourcesSubscribedSummary({
    required Object channels,
    required Object stations,
  }) {
    return '已订阅 $stations 站 · $channels 通道';
  }

  @override
  String get sourcesTest => '测试连接';

  @override
  String get sourcesTesting => '测试中…';

  @override
  String get sourcesTransportHint => '可单独开关 SeedLink 与 FDSN（不可同时关闭，停用请点左侧 −）';

  @override
  String get stationAddThree => '加入三分量';

  @override
  String get stationAddVertical => '加入垂直分量';

  @override
  String stationOpenAnalysisBand({required Object band}) {
    return '高级地动与烈度分析（$band）';
  }

  @override
  String get stationRemoveAll => '从波形行移除';

  @override
  String get stationRemoveImported => '从工作区移除此台站';

  @override
  String stationRemoveImportedBand({required Object band}) {
    return '从工作区移除 $band';
  }

  @override
  String get stationShowHelicorder => '在连续记录图显示';

  @override
  String get stationShowMap => '在地图上显示';

  @override
  String get stationUnsubscribe => '取消订阅此台站';

  @override
  String stationUnsubscribeBand({required Object band}) {
    return '取消订阅 $band';
  }

  @override
  String get statusCounts => 'counts';

  @override
  String statusLatency({required Object t}) {
    return '延迟 $t';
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
    return '$n 包/秒';
  }

  @override
  String get statusProblemsTip => '引擎问题；点击打开日志';

  @override
  String statusSMinusP({required Object km, required Object s}) {
    return 'S−P $s s ≈ $km km';
  }

  @override
  String get tables3dAuto => '自动构建走时表';

  @override
  String tables3dAutoHint({required Object n}) {
    return '为有拾取的台站逐一构建 3-D 走时表，打开 App 后累计最多 $n 站。每站在电脑上约需 6–25 秒，手机可能更久；期间手机会发热，并多用至少 300 MB 内存。完成后每站占约 8 MB 内存与存储空间。走时表完成前的定位不会自动重做，请按“重新定位”。';
  }

  @override
  String get topGoto => '跳到时间';

  @override
  String get topGotoApply => '前往';

  @override
  String get topGotoEnd => '终点';

  @override
  String get topGotoFuture => '不可选择晚于当前的时间';

  @override
  String get topGotoInvalid =>
      '无法识别这个时间。可输入 2026-11-10 03:43、03:43:20、-10m 或 now。';

  @override
  String get topGotoMid => '中点';

  @override
  String get topGotoOutOfRange => '超出已加载数据范围';

  @override
  String get topGotoRange => '已加载数据范围';

  @override
  String get topGotoSnap => '对齐边界';

  @override
  String get topGotoStart => '起点';

  @override
  String get topGotoTime => '时间';

  @override
  String topProblems({required Object n}) {
    return '$n 个未读问题；点击打开日志';
  }

  @override
  String get topShortcuts => '快捷键';

  @override
  String get touchBoxZoomHint => '长按波形后拖动，放大框选的时间';

  @override
  String get touchMenuHint => '长按打开菜单';

  @override
  String get touchReadoutHint => '按住波形可查看该时间的读数';

  @override
  String get updateCheck => '检查更新';

  @override
  String get updateChecking => '检查中…';

  @override
  String get updateDownloading => '下载中…';

  @override
  String updateDownloadingPct({required Object pct}) {
    return '下载中 $pct%';
  }

  @override
  String updateFailed({required Object detail}) {
    return '检查更新失败：$detail';
  }

  @override
  String updateReadyTip({required Object version}) {
    return 'QuakeNeko $version 已下载完成。点击立即重启安装，或于下次启动时自动替换。';
  }

  @override
  String updateRestartButton({required Object version}) {
    return '重启更新 $version';
  }

  @override
  String updateStagedNote({required Object version}) {
    return '$version 已下载完成，将在下次启动时自动更新。';
  }

  @override
  String get updateUpToDate => '当前已是最新版本。';

  @override
  String get velocityModelAk135 => 'AK135';

  @override
  String get velocityModelAk135DepthPhases => 'AK135 深度震相';

  @override
  String get velocityModelIasp91 => 'IASP91';

  @override
  String get velocityModelJma2001 => 'JMA2001';

  @override
  String get velocityModelJma2020a => 'JMA2020A 东北太平洋近海';

  @override
  String get velocityModelJma2020b => 'JMA2020B 东北外缘隆起';

  @override
  String get velocityModelJma2020c => 'JMA2020C 南海海槽';

  @override
  String get velocityModelNcsChamoli => 'NCS 查莫利';

  @override
  String get velocityModelNcsDelhi => 'NCS 德里';

  @override
  String get velocityModelNcsIndia => 'NCS 印度';

  @override
  String get velocityModelNeicCia => 'NEIC 亚平宁中部';

  @override
  String get velocityModelNeicCus => 'NEIC 美国中部';

  @override
  String get velocityModelNeicOgs => 'NEIC 俄克拉何马';

  @override
  String get velocityModelNeicWus => 'NEIC 美国西部';

  @override
  String get velocityModelScsnHk => 'SCSN Hadley–金森';

  @override
  String get velocityModelSwarmDefault => 'Swarm 默认';

  @override
  String get velocityModelTaiwan1d => '台湾 1-D';

  @override
  String get velocityModelTaiwanH141d => '台湾 H14 1-D';

  @override
  String get velocityModelTwPsH14 => 'TW-PS-H14 3-D';

  @override
  String get waveAllChannels => '全部通道';

  @override
  String get waveAllChannelsEmpty => '尚未加载台站通道';

  @override
  String get waveAllChannelsOnlyZ => '仅垂直 Z';

  @override
  String get waveAxisFrequency => '频率（Hz）';

  @override
  String get waveBack => '回到上一个时间窗';

  @override
  String get waveBackEmpty => '没有上一个时间窗';

  @override
  String get waveBackToLiveTip => '回到实时';

  @override
  String get waveChannelActionHeli => '连续记录图';

  @override
  String get waveChannelActionMap => '地图';

  @override
  String get waveChannelDetailsMenu => '通道详情…';

  @override
  String get waveChannelPresetsTip => '快速切换显示的通道组合或清空波形';

  @override
  String get waveChannelSettingsCustomized => '已自定义';

  @override
  String get waveChannelSettingsMenu => '通道设置…';

  @override
  String get waveChannelSettingsReset => '还原默认';

  @override
  String waveChannelSettingsTip({required Object channel}) {
    return '打开 $channel 的通道设置（视图、窗长与 dB 范围）';
  }

  @override
  String get waveChannelsNone => '未显示';

  @override
  String waveChannelsShown({required Object n}) {
    return '通道（$n）';
  }

  @override
  String get waveDeletePick => '删除拾取';

  @override
  String get waveFilter => '滤波';

  @override
  String get waveFilterApply => '应用';

  @override
  String get waveFilterBadFilterOrder => '阶数须为 1–20 的整数';

  @override
  String get waveFilterBadNumber => '请输入大于 0 的数字';

  @override
  String get waveFilterBadOrder => '低频须小于高频';

  @override
  String get waveFilterCausal => '单向滤波';

  @override
  String get waveFilterCustom => '自定义…';

  @override
  String get waveFilterDirection => '滤波方向';

  @override
  String get waveFilterEmpty => '至少填一个频率';

  @override
  String get waveFilterHigh => '高频 Hz';

  @override
  String get waveFilterLow => '低频 Hz';

  @override
  String get waveFilterOrder => '阶数（Butterworth）';

  @override
  String get waveFilterType => '类型';

  @override
  String get waveFilterTypeBandpass => '带通';

  @override
  String get waveFilterTypeHighpass => '高通';

  @override
  String get waveFilterTypeLowpass => '低通';

  @override
  String get waveFilterZeroPhase => '双向滤波';

  @override
  String get waveFilterZeroPhaseStaticOnly => '双向零相位仅在历史／静态画面可用';

  @override
  String get waveFilterZeroPhaseTip => '双向零相位（前向＋反向滤波，无相位延迟）';

  @override
  String get waveKindParticle => '质点运动';

  @override
  String get waveKindSpectra => '频谱';

  @override
  String get waveKindSpectrogram => '频谱图';

  @override
  String get waveKindWave => '波形';

  @override
  String get waveLabelTip => '点击选中或取消选中行；双击在连续记录图显示；长按更多';

  @override
  String get waveLegendPredP => '理论 P';

  @override
  String get waveLegendPredS => '理论 S';

  @override
  String get waveLegendTip =>
      '实线：拾取到时（P／S）· 灰色虚线：未关联的拾取 · 彩色虚线：定位模型理论到时（理论 P／理论 S）';

  @override
  String get waveLiveTip => '跟随当前时间';

  @override
  String get waveMoveDown => '下移';

  @override
  String get waveMoveUp => '上移';

  @override
  String get waveNoTime => '这一行没有时间轴';

  @override
  String get waveOpenAnalysis => '高级地动与烈度分析';

  @override
  String get wavePanBack => '往前 20%';

  @override
  String get wavePanForward => '往后 20%';

  @override
  String get wavePanForwardLive => '实时已显示到现在';

  @override
  String get wavePhase => '震相';

  @override
  String get wavePicks => '拾取';

  @override
  String get wavePicksAll => '全部';

  @override
  String get wavePicksCurrent => '当前事件';

  @override
  String get wavePicksShow => '显示';

  @override
  String get wavePicksTip => '拾取：只显示当前事件的，或全部';

  @override
  String get wavePlaceP => '在此标 P';

  @override
  String get wavePlaceS => '在此标 S';

  @override
  String get wavePolarity => '极性';

  @override
  String get wavePolarityDown => '下';

  @override
  String get wavePolarityUnknown => '不明';

  @override
  String get wavePolarityUp => '上';

  @override
  String get wavePresetClearShort => '全部移除';

  @override
  String get wavePresetGroupBand => '频带';

  @override
  String get wavePresetGroupComponent => '分量';

  @override
  String get wavePresetGroupInstrument => '仪器';

  @override
  String get wavePresetGroupScope => '范围';

  @override
  String get wavePresetGroupSensor => '传感器';

  @override
  String get wavePresetOptAccel => '加速度计（N/L）';

  @override
  String get wavePresetOptAll => '全部';

  @override
  String get wavePresetOptAllInstruments => '全部仪器';

  @override
  String get wavePresetOptBandB => '宽频（B）';

  @override
  String get wavePresetOptBandH => '高采样（H）';

  @override
  String get wavePresetOptBandS => '短周期（S/E）';

  @override
  String get wavePresetOptHorizontal => '仅水平（N/E）';

  @override
  String get wavePresetOptPrimaryOnly => '每站仅主仪器';

  @override
  String get wavePresetOptVelocity => '速度计（H）';

  @override
  String get wavePresetOptZ => '仅垂直（Z）';

  @override
  String get wavePresetScopeShown => '当前显示台站';

  @override
  String wavePresetShownOfTotal({
    required Object shown,
    required Object total,
  }) {
    return '已显示 $shown / $total 通道';
  }

  @override
  String get wavePresetsAllStations => '全部台站';

  @override
  String get waveReasonAnomaly => '异常';

  @override
  String get waveReasonIncompleteData => '有缺口';

  @override
  String get waveReasonLowSampleRate => '低采样';

  @override
  String get waveReasonMissingChannels => '缺分量';

  @override
  String get waveReasonMissingResponse => '无响应';

  @override
  String get waveReasonNoData => '无数据';

  @override
  String get waveReasonNoLocation => '无坐标';

  @override
  String get waveReasonTeleseismic => '远地干扰';

  @override
  String get waveReasonVerticalOnly => '仅垂直';

  @override
  String get waveRemoveRow => '移除此行';

  @override
  String get waveRowHeight => '行高';

  @override
  String get waveRowHeightAuto => '自动';

  @override
  String get waveRowHeightAutoTip => '按窗格高度平均分配各行';

  @override
  String get waveRowHeightDecrease => '减小行高';

  @override
  String get waveRowHeightIncrease => '增大行高';

  @override
  String get waveRowHeightResizeTip => '拖动调整行高；双击恢复为自动';

  @override
  String get waveRowHeightTip => '调整每一行的高度（48–360 px，或自动适应窗格）';

  @override
  String waveSeconds({required Object n}) {
    return '$n 秒';
  }

  @override
  String get waveShowHelicorder => '在连续记录图显示';

  @override
  String get waveShowMap => '在地图上显示';

  @override
  String get waveSort => '排序';

  @override
  String get waveSortDistance => '震中距';

  @override
  String get waveSortNeedOrigin => '请先定位或加载目录参考';

  @override
  String get waveSortP => 'P 到时';

  @override
  String get waveSortStation => '台站代码';

  @override
  String get waveSpan => '时长';

  @override
  String get waveSpectroDb => '频谱图参数（窗长与 dB）';

  @override
  String get waveSpectroDbAuto => '自动';

  @override
  String get waveSpectroDbButtonAuto => 'dB 自动';

  @override
  String get waveSpectroDbCapture => '套用当前';

  @override
  String get waveSpectroDbCaptureTip => '将当前频谱图的自动 dB 范围带入为手动上下限';

  @override
  String get waveSpectroDbChannelCustom => '单独';

  @override
  String get waveSpectroDbChannelGlobal => '跟随全局';

  @override
  String waveSpectroDbCustomCount({required Object n}) {
    return '$n 个通道使用单独设置';
  }

  @override
  String get waveSpectroDbFollowGlobal => '跟随全局';

  @override
  String get waveSpectroDbGlobalHint => '全局自动与手动互斥，适用于所有未启用单独设置的通道。';

  @override
  String get waveSpectroDbManageSolo => '管理单独';

  @override
  String get waveSpectroDbManual => '手动';

  @override
  String get waveSpectroDbMax => '上限';

  @override
  String get waveSpectroDbMin => '下限';

  @override
  String get waveSpectroDbOffscreen => '未显示';

  @override
  String waveSpectroDbRange({required Object max, required Object min}) {
    return '$min–$max dB';
  }

  @override
  String get waveSpectroDbRef => 'dB re 1 count²/Hz';

  @override
  String get waveSpectroDbResetChannels => '全部重置';

  @override
  String get waveSpectroDbShort => 'dB 范围';

  @override
  String get waveSpectroDbSolo => '单独';

  @override
  String get waveSpectroDbSoloAuto => '单独自动';

  @override
  String get waveSpectroDbSoloBadge => '单独';

  @override
  String get waveSpectroDbSoloEmpty => '当前没有显示中的频谱图通道。';

  @override
  String get waveSpectroDbSoloHint => '单独设置会覆盖全局（窗长与 dB），并在通道旁显示标记。';

  @override
  String get waveSpectroDbSoloManual => '单独手动';

  @override
  String get waveSpectroDbTip => '调整频谱图窗长（默认 5 s）与色彩映射 dB 范围，支持全局与单独通道覆盖';

  @override
  String get waveSpectroWindow => '窗长';

  @override
  String waveStaleBanner({required Object age}) {
    return '数据中断：显示的是 $age 前的数据';
  }

  @override
  String get waveStatusAnomaly => '异常（QC）';

  @override
  String get waveStatusDescAnomaly => '死通道／饱和削波／基线漂移，已排除于自动拾取、定位与震级计算';

  @override
  String get waveStatusDescIncompleteData => '时间窗内存在波形缺口、中断或尚在加载中的区段';

  @override
  String get waveStatusDescLowSampleRate => '采样率低于 20 Hz，无法执行 AI 自动拾取（仅供手动／观测）';

  @override
  String get waveStatusDescMissingChannels =>
      '缺少三分量之一（缺 Z 或缺两个水平分量），影响三分量拾取与水平分量分析';

  @override
  String get waveStatusDescMissingResponse => '未匹配有效仪器响应或响应超期，无法去响应与计算震级／烈度';

  @override
  String get waveStatusDescNoData => '当前时间窗没有波形样本（等待数据流、空值或读取失败）';

  @override
  String get waveStatusDescNoLocation => '台站缺少经纬度坐标，无法定位与标注于地图';

  @override
  String get waveStatusDescReady => '所有项目均通过，可完整参与拾取、定位、震级与烈度分析';

  @override
  String get waveStatusDescTeleseismic =>
      '远方大地震的长周期波使基线摆动；仪器正常，仍参与自动拾取、定位与震级计算';

  @override
  String get waveStatusDescVerticalOnly => '台站只登记垂直分量，没有缺少分量；它的 P 波可用于定位与远震震级';

  @override
  String get waveStatusIncompleteData => '数据不完整';

  @override
  String waveStatusLine({required Object detail, required Object status}) {
    return '$status：$detail';
  }

  @override
  String get waveStatusLowSampleRate => '低采样率';

  @override
  String get waveStatusMissingChannels => '缺少分量';

  @override
  String get waveStatusMissingResponse => '缺少响应';

  @override
  String get waveStatusNoData => '无波形数据';

  @override
  String get waveStatusNoLocation => '缺少地理信息';

  @override
  String waveStatusNote({required Object note, required Object status}) {
    return '$status（$note）';
  }

  @override
  String get waveStatusReady => '正常（就绪）';

  @override
  String get waveStatusSubGaps => '波形有缺口';

  @override
  String get waveStatusTeleseismic => '远地干扰';

  @override
  String get waveStatusVerticalOnly => '仅垂直分量';

  @override
  String get waveToolbar => '波形工具栏';

  @override
  String get waveToolbarChannels => '通道';

  @override
  String get waveToolbarFilter => '滤波';

  @override
  String get waveToolbarMore => '更多工具';

  @override
  String get waveToolbarPickTools => '拾取工具';

  @override
  String get waveToolbarViewScope => '应用于';

  @override
  String get waveView => '视图';

  @override
  String get waveViewApplyAll => '将此视图应用于全部通道';

  @override
  String get waveViewMixed => '视图类型不同，点击 W/S/G/O 可统一';

  @override
  String get waveViewNeedRows => '请先添加波形行';

  @override
  String get waveViewScopeAll => '全部';

  @override
  String get waveViewScopeAllTip => '当前 W/S/G/O 将应用于全部通道；点击行标签或此处可切换为单个通道';

  @override
  String waveViewScopeSelected({required Object n}) {
    return '已选 $n';
  }

  @override
  String get waveViewScopeSelectedTip => '当前 W/S/G/O 仅应用于已选通道；点击取消选中并改为应用全部通道';

  @override
  String get waveWaiting => '等待数据…';

  @override
  String get waveWeight => '权重';

  @override
  String waveWithKey({required Object key, required Object label}) {
    return '$label（$key）';
  }

  @override
  String get waveZoomIn => '时间范围 ÷2';

  @override
  String get waveZoomOut => '时间范围 ×2';

  @override
  String get wavesArchiveEmpty => '无数据';

  @override
  String get wavesArchiveLoading => '加载中…';

  @override
  String get wavesArmTip => '下一次在波形上点击即标记此震相（再次点击此按钮取消）';

  @override
  String get wavesBackToLive => '回到实时';

  @override
  String get wavesEmpty => '在左侧“台站”点击分量，或在地图上点击台站，把波形加进来。';

  @override
  String get wavesFailed => '失败';

  @override
  String get wavesLive => '实时';

  @override
  String xyBaz({required Object deg}) {
    return 'BAZ $deg°';
  }

  @override
  String get xyEnd => '终点';

  @override
  String xyEventBearing({required Object deg, required Object km}) {
    return '事件反方位角 $deg° · Δ $km km';
  }

  @override
  String xyMissing({required Object channels}) {
    return '缺少分量：$channels';
  }

  @override
  String get xyNoSamples => '样本不足';

  @override
  String xyPeak({required Object db, required Object freq}) {
    return '峰值 $freq Hz · $db dB';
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
    return '$freq Hz（$period s）  $db dB';
  }

  @override
  String get xyResponseMissing => 'counts：无仪器响应，不绘制 NLNM/NHNM';

  @override
  String get xyResponseOutOfRange => 'counts：没有覆盖此时段的仪器响应，不绘制 NLNM/NHNM';

  @override
  String get xyResponseRemoved => '已去除仪器响应';

  @override
  String get xyResponseUnsupported => 'counts：此仪器响应无法换算为加速度，不绘制 NLNM/NHNM';

  @override
  String get xyStart => '起点';

  @override
  String xyWelch({
    required Object overlap,
    required Object seconds,
    required Object segments,
  }) {
    return 'Welch 法，Hann 窗 $seconds s × $segments 段，重叠 $overlap%';
  }
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get a11yBack => '返回';

  @override
  String get a11yClearSearch => '清除搜尋';

  @override
  String a11yCrosshair({required Object time}) {
    return '十字線在 $time';
  }

  @override
  String a11yEventMarker({required Object magnitude, required Object time}) {
    return '地震 $magnitude，$time';
  }

  @override
  String get a11yMapZoomIn => '放大地圖';

  @override
  String get a11yMapZoomOut => '縮小地圖';

  @override
  String get a11yMore => '更多選項';

  @override
  String get a11yPanelTabs => '面板分頁';

  @override
  String a11yPickMarker({
    required Object phase,
    required Object station,
    required Object time,
  }) {
    return '$station 的 $phase 挑選，$time';
  }

  @override
  String a11yPlot({required Object channel, required Object kind}) {
    return '$channel：$kind';
  }

  @override
  String a11yRowLabel({required Object channel, required Object status}) {
    return '$channel，$status';
  }

  @override
  String a11yStationMarker({required Object station, required Object status}) {
    return '測站 $station，$status';
  }

  @override
  String a11yUnread({required Object n}) {
    return '$n 個未讀';
  }

  @override
  String get aboutVersion => '版本';

  @override
  String get actionClose => '關閉';

  @override
  String get actionConnect => '連線';

  @override
  String get actionDisconnect => '中斷連線';

  @override
  String get actionDone => '完成';

  @override
  String get actionNext => '下一步';

  @override
  String get actionQuit => '結束';

  @override
  String get actionRestart => '重新啟動';

  @override
  String get actionSettings => '設定';

  @override
  String get analysisAcc => '加速度';

  @override
  String get analysisAriasIntensity => 'Arias 強度（Iₐ）';

  @override
  String get analysisAvailableEpochs => '資料庫現有時段';

  @override
  String get analysisAxisAriasPercent => 'Arias 強度（%）';

  @override
  String get analysisAxisFourierAmplitude => '傅立葉振幅';

  @override
  String get analysisAxisJmaIntensity => 'JMA 計測震度';

  @override
  String get analysisBadge1comp => '單分量';

  @override
  String get analysisBadge3comp => '三分量合成';

  @override
  String get analysisBracketedDuration => '括號持時';

  @override
  String get analysisCalAuto => '自動去響應（響應庫／FDSN）';

  @override
  String get analysisCalGdms => 'GDMS 預校準（10⁴ counts/gal）';

  @override
  String get analysisCalibrationMode => '校準模式';

  @override
  String get analysisColStandard => '標準 / 物理量';

  @override
  String get analysisColVector => '三分量合成';

  @override
  String get analysisComputing => '正在去除響應並計算地動與各國震度…';

  @override
  String analysisDeconvParams({
    required Object preFilt,
    required Object waterLevel,
  }) {
    return '預濾波 = [$preFilt] Hz · 水位 = $waterLevel dB';
  }

  @override
  String get analysisDisp => '位移';

  @override
  String get analysisDominantFreq => '卓越頻率';

  @override
  String get analysisDropNoResponse =>
      '這些檔案不是儀器響應檔（SEED RESP、SeisComP XML、StationXML）';

  @override
  String get analysisDropRelease => '放開以加入響應檔，接著選擇暫時使用或保存';

  @override
  String get analysisDurationTableTitle => '各級震度持續時間（CWA / JMA）';

  @override
  String get analysisEngTableTitle => '工程地震參數';

  @override
  String get analysisFourierTitle => '傅立葉振幅譜';

  @override
  String get analysisGmTableTitle => '各國標準地動最大值對照';

  @override
  String get analysisHorizontal => '水平';

  @override
  String get analysisHusidTitle => 'Husid 累積正規化能量（Arias）';

  @override
  String get analysisHvsrNeed3comp => '需三分量才能計算 H/V';

  @override
  String get analysisHvsrTitle => 'H/V 場址頻譜比（HVSR）';

  @override
  String get analysisJmaRtTitle => 'JMA 即時震度時序（參考值）';

  @override
  String analysisLpgmClass({required Object n}) {
    return '階級$n';
  }

  @override
  String analysisMetaDamping({required Object h}) {
    return '阻尼比 h = $h';
  }

  @override
  String analysisMetaWindow({
    required Object dur,
    required Object end,
    required Object start,
  }) {
    return '時窗 $start–$end（$dur s）';
  }

  @override
  String get analysisMissingRespDesc =>
      '此頻道在目前波形時間點沒有可用的儀器響應，已中止計算以免產生錯誤震度與物理量。';

  @override
  String get analysisMissingRespDropHint =>
      '把響應檔拖到這一頁，或在「儀器響應」匯入 SEED RESP、SeisComP XML、StationXML 檔案／資料夾；匯入後會自動重新分析。';

  @override
  String get analysisMissingRespGdmsHint =>
      '若波形已是 GDMS 預校準（10⁴ counts/gal），可在右上角切換為 GDMS 預校準模式。';

  @override
  String get analysisMissingRespTitle => '缺少儀器響應，無法進行分析';

  @override
  String get analysisOutOfRangeTitle => '儀器響應時間範圍不符，無法進行分析';

  @override
  String get analysisParzenSmoothing => '0.4 Hz Parzen 平滑';

  @override
  String get analysisPgaSeriesTitle => 'PGA（三分量合成）· CWA PGA 分級';

  @override
  String analysisPgaSingleAxis({required Object pga}) {
    return '單軸 PGA $pga gal';
  }

  @override
  String get analysisPgvNoteUnder80 => 'PGA 未達 80 gal：CWA 震度依 PGA 判定';

  @override
  String get analysisPgvSeriesTitle => 'PGV（三分量合成）· CWA PGV 分級（PGA ≥ 80 gal）';

  @override
  String get analysisRateTooLow => '取樣率不足';

  @override
  String get analysisRespColAxis => '分量';

  @override
  String get analysisRespColEpoch => '響應有效時間範圍';

  @override
  String get analysisRespColFile => '響應來源檔案';

  @override
  String get analysisRespColSensitivity => '靈敏度';

  @override
  String get analysisRespColStatus => '狀態';

  @override
  String get analysisRespColUnits => '單位';

  @override
  String analysisRespFileStages({
    required Object file,
    required Object format,
    required Object n,
  }) {
    return '$file（$format，$n 級）';
  }

  @override
  String get analysisRespTableTitle => '儀器響應去除詳情';

  @override
  String get analysisResponseSpectraHeading => '反應譜（0.05–20 s）';

  @override
  String get analysisRmsAcc => 'RMS 加速度（D₅₋₉₅）';

  @override
  String get analysisSaTitle => '偽加速度反應譜（Sa）';

  @override
  String analysisSampleCount({required Object n}) {
    return '$n 個取樣點';
  }

  @override
  String get analysisScaleCsis => '中國 CSIS 烈度';

  @override
  String get analysisScaleCwa => '台灣 CWA 2020';

  @override
  String get analysisScaleCwaOld => 'CWA 舊制（2020 年以前）';

  @override
  String get analysisScaleJma => '日本 JMA 震度';

  @override
  String get analysisScaleLpgm => '日本 LPGM 長週期';

  @override
  String get analysisScaleMmi => '美國 USGS MMI';

  @override
  String get analysisShareBtn => '分享圖';

  @override
  String get analysisShareCopied => '已複製 2400×1760 詳細分析分享圖至剪貼簿。';

  @override
  String get analysisShareTitle => '詳細地動與震度分析分享圖';

  @override
  String get analysisShareWatermark => 'QuakeNeko 地動與震度分析報告';

  @override
  String get analysisStatusCalibrated => '已完成物理去響應校準';

  @override
  String get analysisStatusUncalibrated =>
      '尚未套用有效響應檔（可匯入 RESP / SeisComP XML / StationXML）';

  @override
  String get analysisSvTitle => '相對速度反應譜（Sv）';

  @override
  String get analysisTabHusid => 'Arias / Husid';

  @override
  String get analysisTabHvsr => 'HVSR 場址比';

  @override
  String get analysisTabLpgm => 'LPGM 長週期';

  @override
  String get analysisVel => '速度';

  @override
  String get analysisWaveformTime => '波形時間窗';

  @override
  String get analysisWindowFull => '全部緩衝';

  @override
  String get analysisWindowTitle => '地動與震度分析';

  @override
  String get analysisWindowViewport => '目前時間窗';

  @override
  String get appName => 'QuakeNeko Pocket';

  @override
  String armCancel({required Object phase}) {
    return '取消標記 $phase';
  }

  @override
  String armHint({required Object phase}) {
    return '點波形標記 $phase；按住可先看時間，放開才標記';
  }

  @override
  String armRelease({required Object phase}) {
    return '放開即標記 $phase';
  }

  @override
  String get axisEastCounts => '東（counts）';

  @override
  String get axisFrequencyHz => '頻率（Hz）';

  @override
  String get axisH1Counts => '水平 1（counts）';

  @override
  String get axisH2Counts => '水平 2（counts）';

  @override
  String get axisNorthCounts => '北（counts）';

  @override
  String get axisPeriodS => '週期（s）';

  @override
  String get axisPsdAcceleration => 'PSD（dB re 1 (m/s²)²/Hz）';

  @override
  String get axisPsdCounts => 'PSD（dB re 1 count²/Hz）';

  @override
  String get backgroundBlocked =>
      'QuakeNeko 或「背景監測」的通知被關掉了，所以離開 App 後監測會停止。請在這裡或系統設定允許。';

  @override
  String get backgroundChannel => '背景監測';

  @override
  String get backgroundDenied =>
      '背景監測必須顯示通知，但系統沒有允許，所以沒有開啟。請在這裡允許通知；之前拒絕過的話，請到系統設定允許。';

  @override
  String get backgroundIosNote =>
      'iOS 不讓 App 在背景持續監測：切到背景或鎖定螢幕後，自動監測會停止，也不會通知。';

  @override
  String get backgroundKeep => '在背景繼續監測';

  @override
  String get backgroundKeepTip =>
      '切到背景或鎖定螢幕後，仍繼續接收資料並定位地震。會多用電池與行動數據；監測期間會一直顯示一則通知，可以從通知停止。';

  @override
  String get backgroundMonitorNote => '自動監測只在 App 開著時運作；切到背景或鎖定螢幕後會停止，也不會通知。';

  @override
  String get backgroundMonitorNoteKept =>
      '切到背景或鎖定螢幕後，自動監測會繼續運作；在最近使用的 App 清單滑掉 App 就會結束。';

  @override
  String get backgroundNoticeError => '自動監測出錯';

  @override
  String get backgroundNoticeErrorBody => '請開啟 App 查看執行紀錄。';

  @override
  String get backgroundNoticeNoData => '測站不足，無法定位地震';

  @override
  String get backgroundNoticeOffline => '沒有連上測站';

  @override
  String get backgroundNoticeOfflineBody => '恢復接收資料之前，偵測不到地震。';

  @override
  String get backgroundNoticeRunning => '自動監測運作中';

  @override
  String get backgroundRefused => '系統不讓 QuakeNeko 在背景執行，所以離開 App 後監測會停止。';

  @override
  String get backgroundRestricted =>
      '系統限制了 QuakeNeko 的電池用量，所以離開 App 後監測會停止。請到系統設定更改這個 App 的電池用量。';

  @override
  String backgroundStations({required Object live, required Object total}) {
    return '$total 個測站中有 $live 個正在傳送即時資料';
  }

  @override
  String get backgroundStop => '停止監測';

  @override
  String backupApplied({required Object n}) {
    return '已匯入 $n 個項目';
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
    return '套用（$n）';
  }

  @override
  String get backupCancel => '取消';

  @override
  String backupChangesFor({required Object mode}) {
    return '顯示的是「$mode」的變更';
  }

  @override
  String get backupExpired => '預覽已逾時，請重新匯入檔案。';

  @override
  String get backupExport => '匯出…';

  @override
  String get backupExportHint => '將勾選的項目存成 .json.gz 檔。視窗位置與儀器響應預設不匯出，需要時再勾選。';

  @override
  String get backupExportTitle => '匯出設定';

  @override
  String backupExported({required Object path, required Object size}) {
    return '已儲存至 $path（$size）';
  }

  @override
  String backupFailed({required Object detail}) {
    return '備份失敗：$detail';
  }

  @override
  String backupFileMeta({required Object created, required Object version}) {
    return '由 QuakeNeko $version 儲存 · $created';
  }

  @override
  String get backupImport => '匯入…';

  @override
  String get backupImportHint => '開啟設定檔並預覽會變更的內容；按下套用之前不會有任何改變。';

  @override
  String get backupImportTitle => '匯入設定';

  @override
  String get backupIncludeDownloaded => '包含已下載的儀器響應';

  @override
  String backupIncludeDownloadedCount({
    required Object items,
    required Object size,
  }) {
    return '$items 個時段 · $size';
  }

  @override
  String get backupLoading => '正在讀取設定…';

  @override
  String get backupMode => '匯入方式';

  @override
  String get backupModeMerge => '合併';

  @override
  String get backupModeOverwrite => '覆寫';

  @override
  String get backupModeSkip => '略過';

  @override
  String get backupNoChange => '沒有變更';

  @override
  String get backupProblemAppliesOnRestart => '重新啟動後生效';

  @override
  String get backupProblemCorruptGzip => '壓縮檔已損毀';

  @override
  String get backupProblemDroppedReference => '部分參照將被移除';

  @override
  String get backupProblemDuplicateKey => '項目重複';

  @override
  String get backupProblemInvalidJson => 'JSON 格式錯誤';

  @override
  String get backupProblemInvalidSection => '項目格式錯誤';

  @override
  String get backupProblemInvalidValue => '數值無效';

  @override
  String get backupProblemMissingField => '缺少必要欄位';

  @override
  String get backupProblemNewerSchema => '由較新版本的 QuakeNeko 儲存';

  @override
  String get backupProblemNotAnArchive => '不是 QuakeNeko 設定檔';

  @override
  String get backupProblemNotGzipOrJson => '不是 gzip 或 JSON 檔';

  @override
  String get backupProblemTooLarge => '檔案太大';

  @override
  String get backupProblemUnknownSection => '這個版本不認得此項目';

  @override
  String get backupProblemUnsupportedVersion => '這個版本無法讀取此檔案格式';

  @override
  String get backupReadOnly => '由較新版本的 QuakeNeko 儲存，無法匯出';

  @override
  String backupRedacted({required Object ids}) {
    return '已移除這些來源網址中的登入資訊：$ids';
  }

  @override
  String get backupRestartNeeded => '部分匯入的設定要重新啟動後才會生效。';

  @override
  String get backupSectionChannelPrefs => '個別頻道顯示';

  @override
  String get backupSectionDisplay => '顯示與波形';

  @override
  String get backupSectionGeneral => '一般';

  @override
  String get backupSectionKeybindings => '快捷鍵';

  @override
  String get backupSectionLocate => '挑選與定位';

  @override
  String get backupSectionMap => '地圖';

  @override
  String get backupSectionMonitor => '自動監測';

  @override
  String get backupSectionResponses => '儀器響應';

  @override
  String get backupSectionSources => '資料來源';

  @override
  String get backupSectionStations => '測站選擇';

  @override
  String get backupSectionSubscriptions => '訂閱頻道';

  @override
  String get backupSectionTime => '時間伺服器';

  @override
  String get backupSectionWindow => '視窗位置';

  @override
  String get backupSectionWorkspace => '主視窗版面';

  @override
  String backupSummaryChannelPrefsOne({required Object count}) {
    return '$count 個頻道';
  }

  @override
  String backupSummaryChannelPrefsOther({required Object count}) {
    return '$count 個頻道';
  }

  @override
  String backupSummaryDisplay({
    required Object density,
    required Object palette,
    required Object picks,
    required Object window,
  }) {
    return '密度：$density、挑選顯示：$picks、配色：$palette、頻譜圖窗長 $window s';
  }

  @override
  String get backupSummaryEmpty => '—';

  @override
  String backupSummaryGeneral({
    required Object locale,
    required Object theme,
    required Object timezone,
  }) {
    return '$locale、$timezone、$theme主題';
  }

  @override
  String backupSummaryKeybindingsOne({required Object count}) {
    return '已變更 $count 個快捷鍵';
  }

  @override
  String backupSummaryKeybindingsOther({required Object count}) {
    return '已變更 $count 個快捷鍵';
  }

  @override
  String backupSummaryLocate({required Object model, required Object terms}) {
    return '$model、$terms';
  }

  @override
  String backupSummaryMap({required Object base_}) {
    return '底圖：$base_';
  }

  @override
  String backupSummaryMonitor({
    required Object magnitude,
    required Object step,
    required Object window,
  }) {
    return '每 $step s 分析最近 $window s，規模 $magnitude 以上通知';
  }

  @override
  String backupSummaryNewerSchema({required Object schema}) {
    return '由較新版本的 QuakeNeko 儲存（結構版本 $schema）';
  }

  @override
  String get backupSummaryNtpBuiltIn => '內建 NTP 伺服器';

  @override
  String backupSummaryNtpServer({required Object host}) {
    return 'NTP 伺服器 $host';
  }

  @override
  String backupSummaryResponsesOne({
    required Object count,
    required Object downloaded,
    required Object imported,
    required Object stations,
  }) {
    return '$count 個響應時段（匯入 $imported、下載 $downloaded），共 $stations 個測站';
  }

  @override
  String backupSummaryResponsesOther({
    required Object count,
    required Object downloaded,
    required Object imported,
    required Object stations,
  }) {
    return '$count 個響應時段（匯入 $imported、下載 $downloaded），共 $stations 個測站';
  }

  @override
  String get backupSummarySeparator => '、';

  @override
  String backupSummarySourcesOne({
    required Object count,
    required Object names,
  }) {
    return '$count 個資料來源：$names';
  }

  @override
  String backupSummarySourcesOther({
    required Object count,
    required Object names,
  }) {
    return '$count 個資料來源：$names';
  }

  @override
  String get backupSummaryStationTermsOff => '不使用測站校正';

  @override
  String get backupSummaryStationTermsOn => '使用測站校正';

  @override
  String backupSummaryStationsOne({
    required Object count,
    required Object picker,
  }) {
    return '歷史資料 $count 站，選站模式：$picker';
  }

  @override
  String backupSummaryStationsOther({
    required Object count,
    required Object picker,
  }) {
    return '歷史資料 $count 站，選站模式：$picker';
  }

  @override
  String backupSummarySubscriptions({
    required Object pinned,
    required Object unpinned,
  }) {
    return '手動訂閱 $pinned 個頻道、取消訂閱 $unpinned 個頻道';
  }

  @override
  String backupSummaryWindowOne({required Object count}) {
    return '$count 個視窗';
  }

  @override
  String backupSummaryWindowOther({required Object count}) {
    return '$count 個視窗';
  }

  @override
  String backupSummaryWorkspaceOne({required Object count}) {
    return '$count 列頻道';
  }

  @override
  String backupSummaryWorkspaceOther({required Object count}) {
    return '$count 列頻道';
  }

  @override
  String backupWhyError({required Object reason}) {
    return '無法匯入：$reason';
  }

  @override
  String get backupWhyUnknown => '這個版本不認得此項目，將會略過';

  @override
  String catalogDepth({required Object km}) {
    return '深度 $km 公里';
  }

  @override
  String catalogFetchFailed({required Object text}) {
    return '目錄更新失敗：$text';
  }

  @override
  String get catalogLoading => '載入目錄中…';

  @override
  String get catalogNone => '近 7 天沒有 M3 以上的地震';

  @override
  String get catalogRefresh => '重新整理';

  @override
  String get catalogRetry => '重試';

  @override
  String get catalogSource => 'USGS・台灣周邊・近 7 天・M≥3';

  @override
  String catalogUpdatedAt({required Object time}) {
    return '更新於 $time';
  }

  @override
  String get cdBufferSpan => '緩衝區段';

  @override
  String get cdColorLegendPriority => '依優先序由高到低';

  @override
  String get cdColorLegendTitle => '左側色條顏色說明';

  @override
  String get cdCoords => '座標（緯／經）';

  @override
  String get cdCopyAll => '複製詳情';

  @override
  String get cdDuration => '緩衝總長';

  @override
  String get cdElev => '高程';

  @override
  String get cdEndpoint => '伺服器端點';

  @override
  String get cdEvDistAz => '震央距離／方位角';

  @override
  String get cdEvLocate => '參與定位';

  @override
  String get cdEvMagnitudes => '參與規模';

  @override
  String get cdEvNoOrigin => '目前事件尚未定位';

  @override
  String get cdEvNone => '無';

  @override
  String get cdEvNotUsed => '未使用';

  @override
  String get cdEvUsed => '已使用';

  @override
  String get cdEvent => '目前事件';

  @override
  String get cdLatency => '即時延遲';

  @override
  String get cdLoading => '正在讀取頻道詳情…';

  @override
  String get cdMode => '運作模式';

  @override
  String get cdModeFile => '本地檔案';

  @override
  String get cdModeHistory => '歷史資料';

  @override
  String get cdModeLive => '即時串流';

  @override
  String get cdNoData => '無資料';

  @override
  String get cdOrientation => '方位角／傾角';

  @override
  String get cdProtocol => '通訊協定';

  @override
  String get cdQcClippedPct => '削波飽和比例';

  @override
  String get cdQcDrift10s => '10 s 基線漂移（90%）';

  @override
  String get cdQcDriftIqr => '2 s 基線漂移（IQR）';

  @override
  String get cdQcDriftP95 => '2 s 基線漂移（90%）';

  @override
  String get cdQcEncoding => '樣本型態';

  @override
  String get cdQcFloat => '浮點數';

  @override
  String get cdQcInteger => '整數 ADC';

  @override
  String get cdQcLocalAc => '2 s 背景振幅';

  @override
  String get cdQcMean => '平均值（DC 偏移）';

  @override
  String get cdQcMinMax => '最小／最大值';

  @override
  String get cdQcNoSamples => '檢視的時間窗內沒有可用的波形樣本。';

  @override
  String get cdQcP2p => '峰峰值範圍';

  @override
  String get cdQcPass => '通過';

  @override
  String get cdQcSamePct => '連續相同樣本';

  @override
  String get cdQcStationExcluded => '本頻道通過・測站已排除';

  @override
  String get cdQcStatus => 'QC 狀態';

  @override
  String get cdQcWindow => 'QC 檢視時長';

  @override
  String get cdRefresh => '重新整理';

  @override
  String get cdRespEpoch => '響應有效時間範圍';

  @override
  String get cdRespFormat => '格式與來源';

  @override
  String get cdRespMatchedDb => '響應庫已套用';

  @override
  String get cdRespMatchedMetadata => '來源元資料已套用';

  @override
  String get cdRespMissing => '缺少儀器響應';

  @override
  String get cdRespMissingHint =>
      '尚未找到此頻道的儀器響應，請在設定匯入 SEED RESP／SeisComP XML／StationXML。';

  @override
  String get cdRespOpenEnd => '至今';

  @override
  String get cdRespOutOfRange => '響應時間超出範圍';

  @override
  String get cdRespOutOfRangeHint => '響應庫有此頻道紀錄，但有效時間範圍未涵蓋目前波形時刻：';

  @override
  String get cdRespScalarOnly => '僅純量靈敏度（無 PAZ）';

  @override
  String get cdRespSensitivity => '總靈敏度';

  @override
  String get cdRespStages => '濾波級數';

  @override
  String get cdRespUnits => '輸入物理單位';

  @override
  String get cdResponse => '儀器響應';

  @override
  String get cdSampleRate => '取樣率';

  @override
  String get cdSamplesGaps => '樣本／區段／缺口';

  @override
  String cdSamplesGapsFmt({
    required Object gaps,
    required Object samples,
    required Object segments,
  }) {
    return '$samples 筆 · $segments 段 · $gaps 缺口';
  }

  @override
  String get cdSecEvent => '目前事件關聯';

  @override
  String get cdSecIdentity => '測站與頻道';

  @override
  String get cdSecQc => '波形品質控制（QC）';

  @override
  String get cdSecResponse => '儀器響應';

  @override
  String get cdSecSource => '資料來源與緩衝';

  @override
  String get cdSecStatus => '頻道狀態總覽';

  @override
  String get cdSiblings => '同站頻道';

  @override
  String get cdSource => '資料來源';

  @override
  String get cdSourceName => '來源名稱';

  @override
  String get cdStation => '測站';

  @override
  String cdStationQcBanner({required Object reason}) {
    return '提醒：此測站的所有垂直分量皆未通過 QC（$reason），整站已排除於自動挑選與規模計算。';
  }

  @override
  String cdStatusDetailGaps({required Object n}) {
    return '緩衝內有 $n 處波形缺口';
  }

  @override
  String cdStatusDetailLowRate({required Object hz}) {
    return '取樣率 $hz Hz（低於 20 Hz，無法執行 AI 自動挑選）';
  }

  @override
  String get cdStatusDetailRespOutOfRange => '儀器響應有效時間範圍不含目前波形區段，請確認匯入檔案的時間範圍';

  @override
  String get cdTitle => '頻道詳情';

  @override
  String get cdUnknown => '未知';

  @override
  String channelsStationCount({required Object n}) {
    return '$n 站';
  }

  @override
  String get clockLocal => '本地';

  @override
  String get clockNtp => 'NTP';

  @override
  String get clockUtc => 'UTC';

  @override
  String confirmAutopickBody({required Object n}) {
    return '目前有 $n 筆手動挑選。執行自動挑選會清除所有手動挑選並重新挑選，確定要繼續嗎？';
  }

  @override
  String get confirmAutopickConfirm => '清除並自動挑選';

  @override
  String get confirmAutopickTitle => '清除手動挑選並自動挑選';

  @override
  String get confirmCancel => '取消';

  @override
  String get confirmDiscard => '捨棄';

  @override
  String get confirmSaveContinue => '儲存後繼續';

  @override
  String get confirmSeparator => '、';

  @override
  String get confirmTitle => '未儲存的變更';

  @override
  String confirmUnsavedMany({required Object events}) {
    return '事件 $events 有未儲存的變更。';
  }

  @override
  String confirmUnsavedOne({required Object events}) {
    return '事件 $events 有未儲存的變更。';
  }

  @override
  String get crashReload => '重新整理';

  @override
  String get crashTitle => 'QuakeNeko 介面發生錯誤';

  @override
  String desksFull({required Object n}) {
    return '最多同時開 $n 個審閱台。選一個關閉，就能繼續。';
  }

  @override
  String get desksFullTitle => '審閱台已達上限';

  @override
  String get desksNew => '新的審閱台';

  @override
  String get desksSwitch => '切換審閱台';

  @override
  String desksUnsavedClose({required Object desk}) {
    return '關閉「$desk」會失去這些變更。';
  }

  @override
  String get discordAdd => '新增 webhook';

  @override
  String discordAddMax({required Object max}) {
    return '最多 $max 個 webhook';
  }

  @override
  String get discordDelete => '刪除 webhook';

  @override
  String get discordEmpty => '尚未設定 webhook';

  @override
  String get discordEnabled => '啟用';

  @override
  String get discordErrorDuplicate => '這個 webhook 已經在清單中';

  @override
  String discordErrorLabel({required Object max}) {
    return '名稱最多 $max 個字';
  }

  @override
  String discordErrorMagnitude({required Object max, required Object min}) {
    return '規模門檻須介於 $min 到 $max';
  }

  @override
  String get discordErrorUrl =>
      '不是 Discord webhook URL（https://discord.com/api/webhooks/…）';

  @override
  String get discordImageTheme => '報告圖配色';

  @override
  String get discordIntro => '自動定位的每一報會發到已啟用、且規模達到門檻的 webhook。';

  @override
  String get discordLabel => '名稱';

  @override
  String get discordLabelPlaceholder => '名稱（選填）';

  @override
  String get discordMinMagnitude => '規模門檻';

  @override
  String get discordMinMagnitudeTip => '規模達到這個值才發到這個 webhook';

  @override
  String get discordModeEdit => '編輯同一則訊息';

  @override
  String get discordModeEditHint => '每個地震一則訊息，後續各報直接更新它；最多每 10 秒一次';

  @override
  String get discordModeNew => '每報發新訊息';

  @override
  String get discordModeNewHint => '每一報都發一則新訊息；更新報最多每 30 秒一則';

  @override
  String get discordSecretHint => 'Webhook URL 是機密：只儲存在這台裝置，不會包含在設定匯出檔中。';

  @override
  String get discordTest => '測試';

  @override
  String get discordTestOk => '已送出測試訊息，請到 Discord 頻道確認';

  @override
  String get discordTestTip => '發一則測試訊息到這個 webhook';

  @override
  String get discordTestingHint => '正在傳送測試訊息，最多可能需要 90 秒';

  @override
  String get discordUpdateMode => '更新方式';

  @override
  String get discordUrl => 'Webhook URL';

  @override
  String get discordUrlHide => '隱藏 URL';

  @override
  String get discordUrlPlaceholder => 'https://discord.com/api/webhooks/…';

  @override
  String get discordUrlShow => '顯示 URL';

  @override
  String get discordWebhooks => 'Webhook';

  @override
  String engineVersion({required Object version}) {
    return '引擎 $version';
  }

  @override
  String get eventAddGlobalStations => '加入全球測站';

  @override
  String get eventAddGlobalStationsTip =>
      '向 FDSN 測站服務查詢距震央 2°–100° 的全球寬頻測站網（IU、II、IC、CU、GT）垂直分量測站，依方位挑選最多 30 站加入範圍，再計算規模；不會自動挑選或重新定位。';

  @override
  String eventAutoLocateIn({required Object seconds}) {
    return '$seconds 秒後自動定位';
  }

  @override
  String get eventAutoLocating => '定位中…';

  @override
  String eventAutoRelocateIn({required Object seconds}) {
    return '$seconds 秒後自動重新定位';
  }

  @override
  String eventAutoResult({
    required Object associated,
    required Object events,
    required Object unassociated,
  }) {
    return '$events 個事件 · $associated 筆已關聯 · $unassociated 筆未關聯';
  }

  @override
  String eventAutoResultMissing({
    required Object associated,
    required Object channels,
    required Object events,
    required Object unassociated,
  }) {
    return '$events 個事件 · $associated 筆已關聯 · $unassociated 筆未關聯；這些頻道沒有資料：$channels';
  }

  @override
  String eventAutopickHint({required Object rows}) {
    return '用波形窗格目前的 $rows 列與畫面上的時間窗自動挑選';
  }

  @override
  String get eventAutopickNoClock => '等待引擎時鐘…';

  @override
  String get eventAutopickNoRows => '波形窗格沒有列：請先在左側「測站」加入波形';

  @override
  String eventBuildingTables({required Object queued}) {
    return '正在建立 3-D 走時表（$queued 站排隊中）';
  }

  @override
  String get eventBusy => '請先等目前的步驟完成';

  @override
  String get eventCancelled => '已取消，挑選與震源沒有變更';

  @override
  String get eventCmtAxesTip => 'P 軸（壓縮）與 T 軸（張力）的方位 / 傾角';

  @override
  String get eventCmtComponents => '分量';

  @override
  String get eventCmtQuality => '品質';

  @override
  String eventCmtReasonLowSnrDetail({
    required Object band,
    required Object min,
    required Object n,
  }) {
    return '低頻訊雜比不足（$band，合格 $n/$min 站）';
  }

  @override
  String get eventCmtReasonMagDisagreement => '反演 Mw* 與參考規模差距過大';

  @override
  String eventCmtReasonMagDisagreementDetail({required Object detail}) {
    return '反演規模差距過大（$detail）';
  }

  @override
  String get eventCmtReasonNoOrigin => '尚未定位，無法反演震源機制與波形擬合';

  @override
  String get eventCmtReasonNotRun => '尚未執行震源機制反演（請重新定位）';

  @override
  String get eventCmtReasonOutOfRange => '寬頻測站距離超出格林函數庫範圍';

  @override
  String eventCmtReasonOutOfRangeDetail({required Object range}) {
    return '寬頻測站不在適用距離內（需 $range）';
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
  String get eventColResidual => '殘差';

  @override
  String get eventColStation => '站';

  @override
  String get eventColStations => '站數';

  @override
  String get eventColTime => '時間';

  @override
  String get eventColType => '類型';

  @override
  String get eventColValue => '數值';

  @override
  String get eventColWeight => '權重';

  @override
  String get eventDepthPhasesAmbiguous => '深度相位：無法判定（多個可能深度）';

  @override
  String get eventDepthPhasesNoPeak => '深度相位：無法判定（沒有清楚的峰值）';

  @override
  String eventDepthPhasesResolved({
    required Object count,
    required Object depth,
  }) {
    return '深度相位：$count 站測得 $depth km';
  }

  @override
  String eventDepthPhasesTooFew({required Object count, required Object min}) {
    return '深度相位：無法判定（可用測站不足（$count/$min））';
  }

  @override
  String get eventDepthPhasesUnavailable => '深度相位：無法判定（沒有深度相位走時表）';

  @override
  String get eventDepthPhasesUnpaired => '深度相位：無法判定（相位不成對）';

  @override
  String get eventDepthPhasesUnstable => '深度相位：無法判定（結果不穩定）';

  @override
  String get eventEmptyPicks => '點工具列的 P 或 S，再點波形上的到時；或用自動挑選。';

  @override
  String get eventEmptyPicksManual => '點工具列的 P 或 S，再點波形上的到時來標記。';

  @override
  String eventError({required Object text}) {
    return '發生錯誤：$text';
  }

  @override
  String eventExportFailed({required Object format, required Object text}) {
    return '匯出 $format 失敗：$text';
  }

  @override
  String eventExported({required Object format, required Object path}) {
    return '已匯出 $format：$path';
  }

  @override
  String get eventFallback1d => '3-D 走時表尚未就緒，這次以 1-D 模型定位';

  @override
  String eventFarPicksRelocated({
    required Object model,
    required Object picked,
  }) {
    return '$picked 個遠方測站讀到 P 波，已重新定位（$model）';
  }

  @override
  String eventFarPicksRelocatedAgain({
    required Object again,
    required Object model,
    required Object picked,
  }) {
    return '$picked 個遠方測站讀到 P 波，其中 $again 站是依新震源再挑一次讀到的，已重新定位（$model）';
  }

  @override
  String get eventFocalMechanismTitle => '震源機制';

  @override
  String get eventFocalMechanismUnavailable => '無震源機制解';

  @override
  String eventGlobalModel({
    required Object misfit,
    required Object model,
    required Object regional,
    required Object regionalMisfit,
  }) {
    return '改以全球走時表 $model 定位，它更符合這些挑選：誤差 $misfit s（$regional $regionalMisfit s）';
  }

  @override
  String eventGlobalModelOnly({required Object misfit, required Object model}) {
    return '以全球走時表 $model 定位：誤差 $misfit s（區域模型都無法定位）';
  }

  @override
  String eventGlobalModelOutside({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '測站超出 $chosenModel 與其他區域模型的範圍，這次以全球走時表 $model 定位（誤差 $misfit s）';
  }

  @override
  String eventGlobalStationsAdded({
    required Object bins,
    required Object count,
    required Object max,
    required Object min,
    required Object of_,
  }) {
    return '已加入 $count 個全球測站（$min°–$max°），方位涵蓋 $bins/$of_';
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
    return '已加入 $count 個全球測站（$min°–$max°），方位涵蓋 $bins/$of_；$missing 站沒有資料';
  }

  @override
  String get eventGlobalStationsAllInScope => '找到的全球測站都已在範圍內';

  @override
  String eventGlobalStationsFailed({required Object text}) {
    return '無法連線任何 FDSN 測站服務：$text';
  }

  @override
  String eventGlobalStationsFetchFailed({required Object text}) {
    return '無法下載全球測站的波形：$text';
  }

  @override
  String get eventGlobalStationsNoData => '選出的全球測站都沒有這個事件的波形';

  @override
  String get eventGlobalStationsNoFdsn =>
      '沒有可查詢的 FDSN 測站服務：請先從 FDSN 來源撈取歷史資料，或在設定中啟用 FDSN 來源';

  @override
  String eventGlobalStationsNone({required Object services}) {
    return 'FDSN 測站服務（$services）在距震央 2°–100° 內找不到全球寬頻測站';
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
    return '已加入 $count 個全球測站（$min°–$max°），方位涵蓋 $bins/$of_；$picked 站讀到 P 波，已重新定位（$model）';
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
    return '已加入 $count 個全球測站（$min°–$max°），方位涵蓋 $bins/$of_；$picked 站讀到 P 波，其中 $again 站是依新震源再挑一次讀到的，已重新定位（$model）';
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
    return '已加入 $count 個全球測站（$min°–$max°），方位涵蓋 $bins/$of_；$missing 站沒有資料；$picked 站讀到 P 波，已重新定位（$model）';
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
    return '已加入 $count 個全球測站（$min°–$max°），方位涵蓋 $bins/$of_；$missing 站沒有資料；$picked 站讀到 P 波，其中 $again 站是依新震源再挑一次讀到的，已重新定位（$model）';
  }

  @override
  String get eventGlobalStationsSuggest => '以全球走時表定位：加入全球測站可為遠震規模補足方位涵蓋';

  @override
  String get eventLoading => '正在載入此時間窗的資料…';

  @override
  String get eventLocateFirst => '請先定位';

  @override
  String eventLocatedFar({
    required Object far,
    required Object misfit,
    required Object model,
  }) {
    return '以 $model 定位，含 $far 筆 1000 km 外的到時，權重只看挑選品質（誤差 $misfit s）';
  }

  @override
  String get eventMagBoundCornerBelowBand =>
      '下限值：擬合的角頻率落在可用頻帶下緣（不超過最低可用頻率的 2 倍）';

  @override
  String get eventMagBoundMbBbSaturation => '下限值：寬頻 P 波速度在 mB_BB 8.0 以上會飽和';

  @override
  String get eventMagBoundMbSaturation => '下限值：短週期 P 波振幅在 mb 6.0 以上會飽和';

  @override
  String get eventMagBoundMjSaturation => '下限值：5 秒位移振幅在 Mj 8.0 以上會飽和';

  @override
  String get eventMagBoundMlSaturation => '下限值：Wood-Anderson 振幅在 6.5 以上會飽和';

  @override
  String get eventMagBoundMs20Saturation => '下限值：20 秒表面波振幅在 Ms_20 8.0 以上會飽和';

  @override
  String get eventMagBoundMsBbSaturation => '下限值：寬頻表面波速度在 Ms_BB 8.0 以上會飽和';

  @override
  String get eventMagBoundMwpSaturation => '下限值：P 波位移積分在 Mwp 7.5 以上會飽和';

  @override
  String get eventMagBoundPdSaturation => '下限值：3 秒 P 波最大位移（Pd）在 Mpd 6.0 以上會飽和';

  @override
  String get eventMagBoundPlateauBelowBand =>
      '下限值：多數測站的最低擬合頻率落在 0.2 Hz 下限，而此規模的 Brune 角頻率低於該下限的 2 倍，頻譜平台落在頻帶以下';

  @override
  String get eventMagBoundSpectralSaturation => '下限值：Brune 頻譜 Mw 在 6.0 以上會飽和';

  @override
  String get eventMagBoundStressDropImplausible =>
      '下限值：擬合角頻率隱含的應力降超過 100 MPa，此角頻率並非震源的，頻譜平台落在頻帶以下';

  @override
  String get eventMagDeepSource => '震源深度超過 60 km，Mj 公式適用於淺源地震，僅供參考。';

  @override
  String get eventMagLowerBound => '下限值：此規模在大地震時會飽和，實際規模可能更大';

  @override
  String get eventMagLowerBoundNote => '≥ 表示下限值：該方法已飽和，實際規模可能更大。';

  @override
  String get eventMagMbBbNote =>
      'mB_BB 為 IASPEI（2013）寬頻體波規模：垂直向寬頻記錄上 P 波的最大地動速度（0.2–30 秒），適用於震央距 20°–100° 的測站。';

  @override
  String get eventMagMbNote =>
      'mb 為 IASPEI（2013）短週期體波規模：模擬 WWSSN 短週期垂直向地震儀上週期小於 3 秒的 P 波最大振幅，適用於震央距 20°–100° 的測站，約在 6 以上飽和。';

  @override
  String get eventMagMdNote => 'Md 依據尾波持續時間計算，不需儀器響應。';

  @override
  String get eventMagMjNote =>
      'Mj 為日本氣象廳位移規模（坪井 1954）：模擬 5 秒位移地震儀的水平最大振幅，以日本資料校正，適用於 2000 km 內的淺源地震。';

  @override
  String get eventMagMs20Note =>
      'Ms_20 為 IASPEI（2013）20 秒表面波規模：模擬 WWSSN 長週期垂直向地震儀上 18–22 秒雷利波的振幅，適用於震央距 20°–160° 的測站及深度 60 km 以內的震源。';

  @override
  String get eventMagMsBbNote =>
      'Ms_BB 為 IASPEI（2013）寬頻表面波規模：垂直向寬頻記錄上雷利波的最大地動速度（3–60 秒），適用於震央距 2°–160° 的測站及深度 60 km 以內的震源。';

  @override
  String get eventMagMwpNote =>
      'Mwp 為 P 波地震矩規模（Tsuboi et al. 1995），依 INGV Early-est 的作法計算：取垂直向寬頻記錄 P 波位移積分在 P 後 120 秒內（S 之前）的峰值，適用於震央距 5°–105° 的測站，並加上 Bernardi et al.（2015）的距離修正，取至少 4 站的中位數。約 7.5 以上會低估。';

  @override
  String get eventMagMwpdNote =>
      'Mwpd 為持續時間—振幅地震矩規模（Lomax & Michelini 2009），依 INGV Early-est 的作法計算：由 P 波 1–5 Hz 包絡求出各測站的震源持續時間 T0，取 T0 內（S 之前）垂直向 P 波位移正、負面積中較大者求地震矩，適用於震央距 5°–90° 的測站，並加上 Bernardi et al.（2015）的距離修正與深度修正，T0 中位數超過 90 秒時再加大地震修正，取至少 4 站的中位數。Early-est 僅在 Mwp 與 Mwpd 都達到約 7.0 時採用，7.2 以上優先使用。';

  @override
  String get eventMagMwwNote =>
      'Mww 為 W 相位地震矩規模（Kanamori & Rivera 2008），依 USGS 與 Duputel et al.（2012）的作法計算：以震央距 5°–90° 寬頻測站垂直向記錄中 P 波到 P + 15 秒/度 × 震央距的 W 相位，配合 IRIS Syngine（PREM）格林函數反演偏量矩張量，同時求出震源機制，取至少 5 站。長週期的 W 相位不易飽和，USGS 對規模約 6 以上的地震多以 Mww 為代表規模。';

  @override
  String get eventMagOutOfRegion => '震央位於台灣以外，ML 公式以台灣資料校正，ML／ML* 僅供參考。';

  @override
  String get eventMagOutOfRegionMj => '震央位於日本以外，Mj（坪井公式）以日本資料校正，僅供參考。';

  @override
  String get eventMagReasonClipped => '波形削波／異常';

  @override
  String get eventMagReasonGreensFailed => '無法取得格林函數（IRIS Syngine）';

  @override
  String get eventMagReasonInsufficientWaveform => '波形長度或資料不足';

  @override
  String get eventMagReasonLowSnr => '訊雜比不足';

  @override
  String get eventMagReasonMissingBroadband3c => '缺少寬頻三分量';

  @override
  String get eventMagReasonMissingHorizontal => '缺少水平分量';

  @override
  String get eventMagReasonNoDataInWindow => '記錄在量測時間窗之前就結束';

  @override
  String eventMagReasonNoDataInWindowDetail({required Object minutes}) {
    return '記錄在量測時間窗之前就結束：需涵蓋到地震發生後 $minutes 分鐘';
  }

  @override
  String get eventMagReasonNoGf => '缺少格林函數庫';

  @override
  String get eventMagReasonNoPPicks => '缺少 P 波挑選';

  @override
  String get eventMagReasonNoResponse => '缺少儀器響應';

  @override
  String get eventMagReasonNoWaveforms => '無可用波形資料';

  @override
  String get eventMagReasonOutOfRange => '測站超出公式適用距離';

  @override
  String eventMagReasonOutOfRangeDetail({required Object range}) {
    return '測站超出公式適用距離（需 $range）';
  }

  @override
  String get eventMagReasonPeriodOutOfRange => '週期超出規模的適用範圍';

  @override
  String eventMagReasonPeriodOutOfRangeDetail({required Object range}) {
    return '週期超出規模的適用範圍（$range）';
  }

  @override
  String eventMagReasonPoorFit({required Object misfit}) {
    return 'W 相位擬合不佳（誤差 $misfit）';
  }

  @override
  String get eventMagReasonQualityFailed => '波形擬合未達標';

  @override
  String get eventMagReasonRecordEndsEarly => '記錄太短：訊號結束前就截止';

  @override
  String get eventMagReasonRecordEndsEarlyCoda => '記錄太短：尾波結束前就截止';

  @override
  String get eventMagReasonRecordEndsEarlyPeak => '記錄太短：振幅尚未達到峰值就截止';

  @override
  String get eventMagReasonRecordStartsLate => '記錄起點太晚（觸發式記錄）';

  @override
  String eventMagReasonRecordStartsLateDetail({required Object need}) {
    return '記錄起點太晚（觸發式記錄）：需在 P 波前 $need 開始';
  }

  @override
  String eventMagReasonRecordTooShort({required Object time}) {
    return '資料到 $time 才足夠';
  }

  @override
  String get eventMagReasonSaturated => '已飽和或受記錄長度限制';

  @override
  String get eventMagReasonSaturatedAboveLimit => '已飽和（Md 超過 4.5，不採用）';

  @override
  String get eventMagReasonSaturatedRecordLimited => '受記錄長度限制（尾波長於記錄，不採用）';

  @override
  String get eventMagReasonTooDeep => '震源太深，不適用表面波規模';

  @override
  String eventMagReasonTooDeepDetail({required Object limit}) {
    return '震源太深，不適用表面波規模（需 $limit）';
  }

  @override
  String eventMagReasonTooFewStations({
    required Object min,
    required Object n,
  }) {
    return '合格站不足（$n/$min）';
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
  String get eventMagReasonWrongBand => '沒有可用的垂直向地震儀（頻帶或儀器類型不符）';

  @override
  String eventMagWarningBelowLowerBound({
    required Object bound,
    required Object diff,
    required Object scale,
  }) {
    return '比 $scale 的下限值 $bound 低 $diff';
  }

  @override
  String eventMagWarningFewStations({required Object n}) {
    return '測站數少：僅 $n 站';
  }

  @override
  String eventMagWarningMomentMismatch({
    required Object count,
    required Object diff,
    required Object median,
  }) {
    return '與其他矩規模中位數 $median 相差 $diff（$count 個矩規模）';
  }

  @override
  String eventMagWarningNearRupture({
    required Object length,
    required Object magnitude,
    required Object n,
    required Object near,
  }) {
    return '$n 站中有 $near 站距震央不到一個破裂長度（規模 $magnitude 約 $length km）';
  }

  @override
  String eventMagWarningScatter({required Object n, required Object sigma}) {
    return '測站間離散度大：σ $sigma（$n 站）';
  }

  @override
  String eventMagWarningShortWindow({
    required Object duration,
    required Object n,
    required Object short,
  }) {
    return '近場 Mw：$n 站中有 $short 站的 S 波時窗短於震源持續時間（$duration 秒）';
  }

  @override
  String get eventMagWarningUnknown => '此值可能不準確';

  @override
  String eventMagWarningLabel({required Object reasons}) {
    return '可能不準確：$reasons';
  }

  @override
  String get eventMagWarningNote => '可能不準確，點一下看原因';

  @override
  String get eventMagWarningSep => '；';

  @override
  String get eventMagWarningTitle => '可能不準確';

  @override
  String get eventMagnitudesStale => '震源或挑選已變更，規模可能過時';

  @override
  String get eventMethodAi => 'AI 挑選';

  @override
  String get eventMethodManual => '手動';

  @override
  String eventModelInRegion({required Object model, required Object region}) {
    return '$model（$region）';
  }

  @override
  String eventModelWithFar({required Object farModel, required Object model}) {
    return '$model（1000 km 外用 $farModel）';
  }

  @override
  String eventModelWithTerms({required Object model}) {
    return '$model + 測站校正';
  }

  @override
  String eventMwwSkipClipped({required Object n}) {
    return '$n 站削波';
  }

  @override
  String eventMwwSkipGaps({required Object n}) {
    return '$n 站記錄有缺口';
  }

  @override
  String eventMwwSkipGreensFailed({required Object n}) {
    return '$n 站無法取得格林函數';
  }

  @override
  String eventMwwSkipMedianScreen({required Object n}) {
    return '$n 站振幅偏離中位數過多';
  }

  @override
  String eventMwwSkipMisfitScreen({required Object n}) {
    return '$n 站擬合不佳';
  }

  @override
  String eventMwwSkipNoPTime({required Object n}) {
    return '$n 站沒有 P 波到時';
  }

  @override
  String eventMwwSkipNoPolesZeros({required Object n}) {
    return '$n 站的響應沒有極零點（僅有靈敏度）';
  }

  @override
  String eventMwwSkipNoResponse({required Object n}) {
    return '$n 站缺少儀器響應';
  }

  @override
  String eventMwwSkipOutOfRange({required Object n}) {
    return '$n 站超出 5°–90°';
  }

  @override
  String eventMwwSkipRecordStartsLate({required Object n}) {
    return '$n 站記錄起點太晚';
  }

  @override
  String eventMwwSkipRecordTooShort({required Object n}) {
    return '$n 站記錄太短';
  }

  @override
  String get eventMwwSkipSeparator => '、';

  @override
  String eventMwwSkipWrongBand({required Object n}) {
    return '$n 站不是寬頻地震儀';
  }

  @override
  String eventNeedPicks({required Object picks, required Object stations}) {
    return '請先挑選至少 4 筆、涵蓋 3 個以上測站（目前 $picks 筆挑選、$stations 個測站）';
  }

  @override
  String get eventNoChannels => '此事件沒有頻道';

  @override
  String eventNoData({required Object channels}) {
    return '這些頻道沒有資料：$channels';
  }

  @override
  String eventNoEarthquake({required Object rejected}) {
    return '此時間窗未偵測到地震（$rejected 筆挑選未關聯）';
  }

  @override
  String eventNoEarthquakeMissing({
    required Object channels,
    required Object rejected,
  }) {
    return '此時間窗未偵測到地震（$rejected 筆挑選未關聯）；這些頻道沒有資料：$channels';
  }

  @override
  String get eventNoEventsDir => '沒有設定事件資料夾，無法儲存或開啟';

  @override
  String get eventNoMagnitude => '無法計算規模：缺少測站儀器響應或振幅';

  @override
  String get eventNoStationCoordinates => '缺少測站座標，無法定位';

  @override
  String get eventNoStationsForTables => '沒有可建立走時表的測站';

  @override
  String eventNoSuchEvent({required Object id}) {
    return '找不到事件 $id';
  }

  @override
  String get eventNoSuchPick => '找不到這筆挑選';

  @override
  String get eventNothingToRedo => '沒有可重做的操作';

  @override
  String get eventNothingToUndo => '沒有可復原的操作';

  @override
  String get eventOpenAnalyzeWindow => '請先開啟分析時間窗';

  @override
  String eventOpenFailed({required Object name, required Object text}) {
    return '無法開啟 $name：$text';
  }

  @override
  String eventOpened({required Object name}) {
    return '已開啟 $name';
  }

  @override
  String get eventOriginStale => '挑選已變更，結果可能過時';

  @override
  String eventOtherModel({
    required Object chosenMisfit,
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '改以其他地區的模型 $model 定位，它更符合這些挑選：誤差 $misfit s（$chosenModel $chosenMisfit s）';
  }

  @override
  String eventOtherModelOnly({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '改以其他地區的模型 $model 定位：誤差 $misfit s（$chosenModel 無法定位）';
  }

  @override
  String eventOtherModelOutside({
    required Object chosenModel,
    required Object misfit,
    required Object model,
  }) {
    return '測站超出 $chosenModel 的範圍，這次以測站所在地區的模型 $model 定位（誤差 $misfit s）';
  }

  @override
  String eventPickerModel({required Object path, required Object text}) {
    return '無法載入自動挑選模型（$path）：$text';
  }

  @override
  String get eventPickerNotBuilt => '挑選器尚未準備好';

  @override
  String eventPolarityCycle({required Object value}) {
    return '極性 $value，點一下切換 ▲ ▼ ?';
  }

  @override
  String get eventRegionGeneric => '通用';

  @override
  String get eventRegionGlobal => '全球';

  @override
  String get eventRegionIndia => '印度';

  @override
  String get eventRegionItaly => '義大利';

  @override
  String get eventRegionJapan => '日本';

  @override
  String get eventRegionTaiwan => '台灣';

  @override
  String get eventRegionUsa => '美國';

  @override
  String get eventRelocate => '重新定位';

  @override
  String eventSaveFailed({required Object text}) {
    return '儲存失敗：$text';
  }

  @override
  String eventSaved({required Object path}) {
    return '已儲存：$path';
  }

  @override
  String get eventTablesBuild => '建立';

  @override
  String eventUnknownCatalogId({required Object id}) {
    return '目錄中找不到此事件（$id）';
  }

  @override
  String eventUnknownModel({required Object name}) {
    return '未知的速度模型：$name';
  }

  @override
  String get eventWaveformFitCcTip =>
      '觀測與合成的相關係數（CC）：0.6 以上 ✓，0.3 以上 ⚠，未達 0.3 ✕';

  @override
  String eventWaveformFitMeta({required Object hi, required Object lo}) {
    return '位移，振幅依測站正規化 · $lo–$hi Hz';
  }

  @override
  String get eventWaveformFitNotSaved => '此事件未儲存擬合波形，重新定位即可產生。';

  @override
  String get eventWaveformFitObs => '觀測';

  @override
  String eventWaveformFitRowTip({
    required Object az,
    required Object dist,
    required Object shift,
    required Object station,
  }) {
    return '$station：震央距離 $dist km，方位角 $az°，時間偏移 $shift s';
  }

  @override
  String get eventWaveformFitSyn => '合成';

  @override
  String get eventWaveformFitTitle => '波形擬合';

  @override
  String get eventWaveformFitUnavailable => '無波形擬合結果';

  @override
  String eventWeightCycle({required Object value}) {
    return '權重 $value，點一下切換 0–4';
  }

  @override
  String eventWphaseCentroidDepth({required Object depth}) {
    return '形心深度 $depth km';
  }

  @override
  String get eventWphaseLabel => 'W 相位';

  @override
  String get eventWphaseMisfit => '誤差';

  @override
  String eventpanelBeachballLabel({
    required Object dip,
    required Object rake,
    required Object strike,
  }) {
    return '震源機制 NP1 $strike/$dip/$rake';
  }

  @override
  String get eventpanelCollapse => '收合事件面板';

  @override
  String eventpanelCopyPhases({
    required Object n,
    required Object p,
    required Object s,
  }) {
    return '${p}P/${s}S（$n 站）';
  }

  @override
  String eventpanelDepth({required Object depth}) {
    return '深 $depth';
  }

  @override
  String eventpanelDepthFixed({required Object depth}) {
    return '$depth（固定）';
  }

  @override
  String get eventpanelDepthFixedHint => '測站離震央太遠，無法解出深度，已固定深度';

  @override
  String get eventpanelDepthFixedShort => '固定';

  @override
  String eventpanelDepthPhases({required Object depth}) {
    return '$depth（深度相位）';
  }

  @override
  String get eventpanelDepthPhasesHint => '由遠地測站的 pP、sP 深度相位測得深度';

  @override
  String eventpanelDepthPhasesMeasuredHint({
    required Object count,
    required Object error,
  }) {
    return '由 $count 站遠地測站的 pP、sP 深度相位測得，±$error km';
  }

  @override
  String get eventpanelDepthPhasesShort => '深度相位';

  @override
  String eventpanelDepthPrior({required Object depth}) {
    return '$depth（區域歷史深度）';
  }

  @override
  String get eventpanelDepthPriorHint =>
      '測站離震央太遠，到時無法解出深度；採用此處歷史地震的深度中位數（ISC 預設深度法）';

  @override
  String get eventpanelDepthPriorShort => '區域歷史深度';

  @override
  String eventpanelDepthUser({required Object depth}) {
    return '$depth（手動固定）';
  }

  @override
  String get eventpanelDepthUserHint => '深度由使用者手動固定';

  @override
  String get eventpanelDepthUserShort => '手動固定';

  @override
  String get eventpanelDetails => '詳細參數';

  @override
  String get eventpanelEmpty => '空白';

  @override
  String get eventpanelExit => '退出事件';

  @override
  String get eventpanelExitTip => '退出目前事件並還原原本的頻道與即時畫面';

  @override
  String get eventpanelExpand => '展開事件面板';

  @override
  String get eventpanelExport => '匯出';

  @override
  String get eventpanelMenu => '事件選單';

  @override
  String get eventpanelNew => '新事件';

  @override
  String get eventpanelNoMagnitudeYet => '尚未計算規模';

  @override
  String get eventpanelOpenSaved => '開啟已儲存…';

  @override
  String get eventpanelReference => '目錄參考';

  @override
  String get eventpanelSave => '儲存';

  @override
  String get eventpanelSaved => '已儲存';

  @override
  String get eventpanelSettings => '定位設定';

  @override
  String get eventpanelTabArrivals => '到時';

  @override
  String get eventpanelTabOverview => '概覽';

  @override
  String get eventpanelTabPicks => '挑選';

  @override
  String get eventpanelTitle => '事件';

  @override
  String get eventpanelUnsaved => '未儲存';

  @override
  String get eventsAssociateAll => '全部關聯';

  @override
  String get eventsAuto => '自動';

  @override
  String get eventsBusy => '工作進行中';

  @override
  String get eventsCatalog => '目錄';

  @override
  String get eventsChipStale => '過期';

  @override
  String get eventsChipUnlocated => '未定位';

  @override
  String get eventsClear => '清空工作區';

  @override
  String get eventsColMethod => '方法';

  @override
  String get eventsColProbability => '機率';

  @override
  String get eventsDeleteUnassociated => '刪除全部未關聯挑選';

  @override
  String get eventsDetected => '本次偵測';

  @override
  String get eventsDetectedNone => '尚未偵測到地震，請先撈取或匯入波形並點「自動挑選」。';

  @override
  String get eventsFitAll => '完整波形';

  @override
  String get eventsFocusWave => '跳轉波形到此地震';

  @override
  String get eventsList => '事件清單';

  @override
  String eventsListSummary({required Object events}) {
    return '$events 個事件';
  }

  @override
  String get eventsMenu => '事件清單選單';

  @override
  String eventsMultiCount({required Object n}) {
    return '$n 起地震';
  }

  @override
  String get eventsNextEvent => '下一起地震';

  @override
  String eventsPicksTip({required Object picks, required Object stations}) {
    return '$picks 筆挑選 · $stations 站';
  }

  @override
  String get eventsPrevEvent => '上一起地震';

  @override
  String get eventsRemoveAll => '移除事件與挑選';

  @override
  String get eventsRemoveKeep => '移除事件（挑選改為未關聯）';

  @override
  String get eventsRowMenu => '事件選單';

  @override
  String get eventsSaved => '已儲存';

  @override
  String get eventsSavedLoading => '讀取事件資料夾中…';

  @override
  String get eventsSavedNone => '還沒有已儲存的事件。';

  @override
  String eventsSavedPicks({required Object n}) {
    return '$n 筆挑選';
  }

  @override
  String get eventsSavedRefresh => '重新整理事件資料夾';

  @override
  String eventsUnassociated({required Object count}) {
    return '未關聯挑選 $count 筆';
  }

  @override
  String get eventsUnassociatedNone => '沒有未關聯的挑選';

  @override
  String get fileAppend => '加入檔案';

  @override
  String get fileAppendTip =>
      '再匯入其他地震波形檔（MiniSEED / SAC / SEG-Y / SU / JMA CSV / NIED CSV / TXT / CSV）並合併至目前的資料';

  @override
  String get fileEmptyHint =>
      '支援 MiniSEED（.mseed/.seed）、SAC（二進位與 ASCII）、SEG-Y / SU、JMA 強震 CSV（UTF-8 / Shift-JIS）、NIED K-NET/KiK-net CSV、ObsPy ASCII、CWA / GDMS TXT 與一般 CSV，可一次選多個檔案，或從其他 App 拖進來。';

  @override
  String get fileFitRange => '完整波形';

  @override
  String get fileFitRangeTip => '縮放回已匯入波形的完整時間範圍';

  @override
  String get fileImport => '匯入波形';

  @override
  String get fileImportTip =>
      '選取本機地震波形檔（MiniSEED / SAC / SEG-Y / SU / JMA CSV / NIED CSV / TXT / CSV）檢視、自動挑選、定位與震度分析';

  @override
  String fileLoadedSummary({required Object channels, required Object files}) {
    return '已載入 $files 檔 · $channels 頻道';
  }

  @override
  String get fileReplace => '取代波形';

  @override
  String get fileReplaceTip => '清空目前波形並重新匯入新的地震波形檔';

  @override
  String get filesChoose => '選擇檔案…';

  @override
  String filesPickerFailed({required Object error}) {
    return '無法開啟檔案選擇器：$error';
  }

  @override
  String filesReadFailed({required Object error, required Object name}) {
    return '無法讀取「$name」：$error';
  }

  @override
  String get filesReading => '讀取檔案中…';

  @override
  String get filesSaveToDevice => '儲存到裝置…';

  @override
  String filesSaved({required Object name}) {
    return '已儲存 $name';
  }

  @override
  String get filesShare => '分享檔案…';

  @override
  String filesShareFailed({required Object error}) {
    return '無法分享：$error';
  }

  @override
  String get filesShareImage => '分享圖片…';

  @override
  String get filesShareLog => '分享紀錄檔…';

  @override
  String filterBandpassHz({required Object high, required Object low}) {
    return '帶通 $low–$high Hz';
  }

  @override
  String get filterCausalShort => '單向';

  @override
  String filterHighpassHz({required Object low}) {
    return '高通 $low Hz';
  }

  @override
  String filterLowpassHz({required Object high}) {
    return '低通 $high Hz';
  }

  @override
  String get filterNone => '不濾波';

  @override
  String filterOrderShort({required Object n}) {
    return '$n 階';
  }

  @override
  String get filterZeroPhaseShort => '雙向';

  @override
  String get gestureArm => '點 P 或 S，再點波形';

  @override
  String get gestureArmDoes => '標記到時';

  @override
  String get gestureBox => '長按後拖曳';

  @override
  String get gestureBoxDoes => '放大框選的時間';

  @override
  String get gestureDoubleTapLabel => '點兩下列標籤';

  @override
  String get gestureDoubleTapLabelDoes => '在連續記錄圖顯示';

  @override
  String get gestureDragPick => '拖曳已選取的挑選標記';

  @override
  String get gestureDragPickDoes => '移動到時';

  @override
  String get gestureHold => '單指按住';

  @override
  String get gestureHoldDoes => '十字線與讀數跟著手指';

  @override
  String get gestureLongPress => '長按不移動';

  @override
  String get gestureLongPressDoes => '開啟列、挑選或測站的選單';

  @override
  String get gesturePan => '單指左右拖曳';

  @override
  String get gesturePanDoes => '前後移動時間';

  @override
  String get gesturePinch => '雙指捏合或張開';

  @override
  String get gesturePinchDoes => '以兩指中心縮放時間';

  @override
  String get gestureScroll => '單指上下拖曳';

  @override
  String get gestureScrollDoes => '捲動波形列';

  @override
  String get gestureTapLabel => '點列標籤';

  @override
  String get gestureTapLabelDoes => '選取或取消選取該列';

  @override
  String get gestureTapPick => '點挑選標記';

  @override
  String get gestureTapPickDoes => '選取挑選並顯示動作列';

  @override
  String get gestureTapPlot => '點波形';

  @override
  String get gestureTapPlotDoes => '只選取這一列，十字線留在該時間';

  @override
  String get gestureTitle => '手勢一覽';

  @override
  String heliAnalyzeSelection({required Object time}) {
    return '在手動模式分析 $time';
  }

  @override
  String get heliAtNow => '已經是最新的時間';

  @override
  String get heliAxisMinutes => '分鐘';

  @override
  String get heliBack => '較早：捲動四分之一總長';

  @override
  String get heliChannel => '頻道';

  @override
  String get heliChannelNone => '選頻道';

  @override
  String get heliClickHint => '點一下標記時間 · 點兩下直接以手動模式開啟分析';

  @override
  String get heliFilter => '連續記錄圖濾波（與波形窗格分開）';

  @override
  String get heliFollow => '跟隨選取列';

  @override
  String get heliFollowTip => '勾選時，頻道跟著第一個選取的波形列';

  @override
  String get heliForward => '較晚：捲動四分之一總長';

  @override
  String heliHeaderAmplitude({
    required Object clip,
    required Object half,
    required Object unit,
  }) {
    return '振幅每行 ±$half $unit（超過 ±$clip 截斷）';
  }

  @override
  String heliHeaderLine({required Object n}) {
    return '每行 $n 分鐘';
  }

  @override
  String heliHours({required Object n}) {
    return '$n 小時';
  }

  @override
  String get heliLineLength => '每行';

  @override
  String heliMinutes({required Object n}) {
    return '$n 分鐘';
  }

  @override
  String heliNoData({required Object channel}) {
    return '$channel 在這段時間沒有資料';
  }

  @override
  String get heliNow => '現在';

  @override
  String get heliNowTip => '回到現在';

  @override
  String get heliSpan => '總長';

  @override
  String get heliWaiting => '選一個頻道。';

  @override
  String get historyAgo12h => '12 小時前';

  @override
  String get historyAgo15m => '15 分前';

  @override
  String get historyAgo1h => '1 小時前';

  @override
  String get historyAgo24h => '24 小時前';

  @override
  String get historyAgo30m => '30 分前';

  @override
  String get historyAgo3h => '3 小時前';

  @override
  String get historyDuration => '時長';

  @override
  String get historyEtaEstimating => '計算剩餘時間…';

  @override
  String historyEtaMinutes({required Object m, required Object s}) {
    return '預計剩餘約 $m 分 $s 秒';
  }

  @override
  String historyEtaSeconds({required Object s}) {
    return '預計剩餘約 $s 秒';
  }

  @override
  String get historyEtaSoon => '即將完成';

  @override
  String get historyFetch => '撈取歷史';

  @override
  String get historyFitRangeTip => '縮放回已撈取歷史波形的完整時間範圍';

  @override
  String historyLoadedSummary({required Object channels}) {
    return '歷史波形 · $channels 頻道';
  }

  @override
  String get historyLoading => '正在從伺服器撈取歷史波形…';

  @override
  String get historyLoadingShort => '撈取中…';

  @override
  String get historyMapBoxSelect => '框選';

  @override
  String get historyMapBoxTip => '在圖面上拖曳框選多個測站';

  @override
  String get historyMapHintBox => '拖曳框選範圍內的測站；再點一下「框選」回到拖曳地圖';

  @override
  String get historyMapHintClick => '點一下測站即可選取／取消選取，或點「框選」後拖曳';

  @override
  String get historyMapLegendSelected => '已選';

  @override
  String historyMapLegendVerified({required Object n}) {
    return '有資料（$n）';
  }

  @override
  String get historyMapResetView => '台灣';

  @override
  String get historyMapScanNone => '此區在這個時間窗沒有可用波形';

  @override
  String get historyMapScanning => '掃描中…';

  @override
  String historyMapSelectAvailable({required Object n}) {
    return '全選可用（$n）';
  }

  @override
  String get historyMapViewJapan => '日本';

  @override
  String get historyMapZoomInHint => '請放大至目標區域（如台灣、日本），自動顯示該時間窗可用的測站';

  @override
  String get historyNoneLoaded => '尚未撈取歷史波形';

  @override
  String get historyPickerList => '清單';

  @override
  String get historyPickerMap => '地圖';

  @override
  String get historyPickerMode => '選站模式';

  @override
  String get historyReasonEmpty => '時間窗內沒有樣本';

  @override
  String get historyReasonError => '錯誤';

  @override
  String historyReasonHttp({required Object status}) {
    return 'HTTP $status';
  }

  @override
  String get historyReasonNoChannels => '測站服務查無可用頻道';

  @override
  String get historyReasonNoData => '無資料';

  @override
  String historyReasonNoDataStatus({required Object status}) {
    return '無資料（HTTP $status）';
  }

  @override
  String get historyReasonOk => '有資料';

  @override
  String get historyReasonTimeout => '逾時';

  @override
  String get historyReasonTransport => '連線失敗';

  @override
  String historyReportFallback({required Object n}) {
    return '$n 站改由其他來源取得';
  }

  @override
  String historyReportMissing({required Object n}) {
    return '$n 站無資料';
  }

  @override
  String get historyReportNone => '無資料';

  @override
  String get historyReportTip => '查看各站嘗試過的來源與原因';

  @override
  String historyReportTitle({
    required Object loaded,
    required Object requested,
  }) {
    return '撈取結果 · $loaded/$requested 站有資料';
  }

  @override
  String historyReportVia({required Object source}) {
    return '改由 $source 取得';
  }

  @override
  String get historySpan10m => '10 分鐘';

  @override
  String get historySpan1h => '1 小時';

  @override
  String get historySpan2h => '2 小時';

  @override
  String get historySpan30m => '30 分鐘';

  @override
  String get historySpan5m => '5 分鐘';

  @override
  String get historySpan6h => '6 小時';

  @override
  String get historyStageDiscovering => '正在查詢測站與頻道清單…';

  @override
  String get historyStageFallback => '正在改由其他來源撈取無資料的測站…';

  @override
  String get historyStageResponses => '正在取得儀器響應…';

  @override
  String get historyStartTime => '歷史開始時間';

  @override
  String historyStationsBtn({required Object n}) {
    return '測站 · $n 站';
  }

  @override
  String get historyStationsClear => '清空';

  @override
  String get historyStationsEmpty => '沒有符合條件的測站';

  @override
  String get historyStationsNone => '選擇測站';

  @override
  String get historyStationsRefresh => '重新整理測站清單';

  @override
  String get historyStationsSearch => '搜尋來源、測站、名稱…';

  @override
  String get historyStationsSelectAll => '全選';

  @override
  String historyStationsSelectedSummary({
    required Object sources,
    required Object stations,
  }) {
    return '已選 $stations 站（來自 $sources 個來源）';
  }

  @override
  String get historyTimeQuick => '快速選擇';

  @override
  String get historyTimeStepNext => '往後移動時間窗';

  @override
  String get historyTimeStepPrev => '往前移動時間窗';

  @override
  String get inputKeyboardOnly => '快捷鍵要在本機接上實體鍵盤才能使用。';

  @override
  String get inspectorBuildTables => '建立 3-D 走時表';

  @override
  String get inspectorCopied => '已複製';

  @override
  String get inspectorCopySummary => '複製摘要';

  @override
  String get inspectorDepth => '深度';

  @override
  String get inspectorDmin => 'DMIN（最近測站距離）';

  @override
  String get inspectorErh => 'ERH（水平誤差）';

  @override
  String get inspectorErz => 'ERZ（深度誤差）';

  @override
  String get inspectorGap => 'GAP（方位角間隙）';

  @override
  String get inspectorModel => '速度模型';

  @override
  String get inspectorPhases => '震相數';

  @override
  String get inspectorPickAuto => '自動';

  @override
  String get inspectorPickDelete => '刪除挑選';

  @override
  String get inspectorQuality => '定位品質';

  @override
  String inspectorResultOrigin({
    required Object depth,
    required Object lat,
    required Object lon,
  }) {
    return '$lat N $lon E · 深 $depth';
  }

  @override
  String inspectorResultPicks({
    required Object picks,
    required Object stations,
  }) {
    return '$picks 筆 · $stations 站';
  }

  @override
  String get inspectorRms => 'RMS 殘差';

  @override
  String get inspectorRunAuto => '自動挑選';

  @override
  String get inspectorShowOnMap => '在地圖上顯示';

  @override
  String get inspectorStationTerms => '測站校正';

  @override
  String get inspectorStations => '測站數';

  @override
  String get inspectorStepLocate => '定位';

  @override
  String get inspectorStepMagnitude => '規模';

  @override
  String get inspectorStepPick => '挑選';

  @override
  String inspectorTablesFailed({required Object failed}) {
    return '$failed 站建立失敗';
  }

  @override
  String get inspectorTablesNeeded => '尚未建立走時表，定位會以 1-D 模型代替';

  @override
  String inspectorTablesProgress({
    required Object ready,
    required Object requested,
  }) {
    return '走時表 $ready/$requested 站完成';
  }

  @override
  String get inspectorUnreliableErrors => '定位不可靠：誤差無法求出';

  @override
  String get inspectorUnreliableRms => '定位不可靠：RMS 過大';

  @override
  String get inspectorVelocityModel => '速度模型';

  @override
  String get intakeDeskRelease => '放開以載入波形檔；儀器響應檔會接著問要暫時使用或保存';

  @override
  String intakeFailed({required Object error}) {
    return '無法接收檔案：$error';
  }

  @override
  String intakeFolderUnreadable({required Object name}) {
    return '無法讀取拖入的資料夾「$name」，請改拖資料夾裡的檔案';
  }

  @override
  String intakeTooMuch({required Object files, required Object megabytes}) {
    return '檔案太多或太大，沒有匯入任何檔案。一次最多 $files 個、共 $megabytes MB。';
  }

  @override
  String get jobAssociating => '關聯事件中';

  @override
  String get jobCancel => '取消';

  @override
  String get jobCentroid => '形心深度搜尋';

  @override
  String jobChannels({required Object done, required Object total}) {
    return '$done / $total 頻道';
  }

  @override
  String get jobDepthPhases => '疊加深度相位中';

  @override
  String get jobFarPicking => '挑選遠方測站中';

  @override
  String get jobFarRepicking => '依新震源再挑選遠方測站中';

  @override
  String get jobGlobalAdding => '加入全球測站';

  @override
  String get jobGlobalQuery => '查詢全球測站';

  @override
  String get jobGreens => '格林函數';

  @override
  String get jobLoading => '載入波形資料';

  @override
  String get jobLocating => '定位中';

  @override
  String get jobMagnitudes => '計算規模中';

  @override
  String get jobModel => '載入自動挑選模型';

  @override
  String get jobPicking => '自動挑選中';

  @override
  String jobStations({required Object done, required Object total}) {
    return '$done / $total 站';
  }

  @override
  String get keysAssociate => '把標示中的挑選加入目前事件';

  @override
  String get keysBack => '回到上一個時間窗';

  @override
  String get keysClickToRecord => '點一下錄製新的快捷鍵';

  @override
  String keysConflict({required Object action, required Object key}) {
    return '「$key」已用於「$action」，請改按其他按鍵。';
  }

  @override
  String get keysCustomised => '已自訂';

  @override
  String get keysDelete => '刪除標示中的挑選';

  @override
  String get keysEscape => '關閉選單或對話框 → 取消拖曳 → 取消 P/S → 清除選取';

  @override
  String get keysFilter => '濾波開／關';

  @override
  String get keysGoto => '跳到時間';

  @override
  String get keysGroupGlobal => '全域';

  @override
  String get keysGroupHelicorder => '連續記錄圖';

  @override
  String get keysGroupWave => '波形窗格';

  @override
  String get keysHeliNow => '回到現在';

  @override
  String get keysHeliScrollLeft => '往前捲動四分之一總長';

  @override
  String get keysHeliScrollRight => '往後捲動四分之一總長';

  @override
  String get keysKindParticle => '選取列改為質點運動';

  @override
  String get keysKindSpectra => '選取列改為頻譜';

  @override
  String get keysKindSpectrogram => '選取列改為頻譜圖';

  @override
  String get keysKindWave => '選取列改為波形';

  @override
  String get keysLive => '回到即時';

  @override
  String get keysNew => '新增空白事件，設為目前事件';

  @override
  String get keysPanLeft => '往前平移 20%';

  @override
  String get keysPanRight => '往後平移 20%';

  @override
  String get keysPickP => '在十字線處標記 P 波';

  @override
  String get keysPickS => '在十字線處標記 S 波';

  @override
  String get keysPolarityDown => '標示中挑選的極性：下 ▼';

  @override
  String get keysPolarityUnknown => '標示中挑選的極性：不明 ?';

  @override
  String get keysPolarityUp => '標示中挑選的極性：上 ▲';

  @override
  String get keysRecordHint => '點一下按鍵欄位即可錄製，按 Esc 取消。';

  @override
  String get keysRecording => '按下按鍵…';

  @override
  String get keysRecordingTip => '請按下新的快捷鍵組合，或按 Esc 取消';

  @override
  String get keysRedo => '重做';

  @override
  String get keysResetAll => '全部還原預設';

  @override
  String get keysResetOne => '還原此項預設值';

  @override
  String get keysSave => '儲存事件';

  @override
  String get keysSelectAll => '全選波形列';

  @override
  String get keysSelectDown => '選下一列';

  @override
  String get keysSelectUp => '選上一列';

  @override
  String get keysSettings => '設定';

  @override
  String get keysShortcuts => '快捷鍵一覽';

  @override
  String get keysUnassociate => '把標示中的挑選移出事件';

  @override
  String get keysUndo => '復原（挑選、震源與規模）';

  @override
  String get keysWeight => '標示中挑選的權重 0–4';

  @override
  String get keysZoomIn => '以中央放大 ×2';

  @override
  String get keysZoomOut => '以中央縮小 ×2';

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
  String get liveAlertLabel => '地震警報';

  @override
  String liveAlertMoreTip({required Object n}) {
    return '還有 $n 則警報，關閉這則後顯示下一則';
  }

  @override
  String get liveAlertReview => '審閱';

  @override
  String get liveAlertReviewTip => '在審閱台開啟這個事件';

  @override
  String get liveEventsDetails => '詳情';

  @override
  String get liveEventsFilter => '事件來源';

  @override
  String liveEventsGroupError({required Object group, required Object text}) {
    return '$group：$text';
  }

  @override
  String get liveEventsGroupSaved => '已存';

  @override
  String get liveEventsNoneSelected => '點一下列表中的事件即可查看摘要';

  @override
  String get liveEventsReview => '審閱';

  @override
  String get liveEventsReviewTip => '在審閱台開啟此事件';

  @override
  String get liveEventsReviewed => '已審閱';

  @override
  String get liveEventsReviewedTip => '已審閱：這個自動事件已審閱並儲存';

  @override
  String get liveHealthClearTip => '再點一下顯示全部測站';

  @override
  String get liveHealthDanger => '異常';

  @override
  String liveHealthFilterTip({required Object state}) {
    return '只顯示「$state」的測站';
  }

  @override
  String get liveHealthLabel => '測站狀態';

  @override
  String liveHealthLag({required Object s}) {
    return '延遲 $s s';
  }

  @override
  String get liveHealthNone => '無資料';

  @override
  String get liveHealthOk => '正常';

  @override
  String get liveHealthWarn => '注意';

  @override
  String get liveShellOpenReview => '開啟審閱台';

  @override
  String get liveShellOpenReviewTip =>
      '開啟審閱台，可撈取歷史波形或匯入檔案進行挑選、定位與規模計算（即時監看會持續運作）';

  @override
  String get liveShellRoleTip => '即時監看：串流、自動監測與警報；編輯請到審閱台';

  @override
  String get logAll => '全部';

  @override
  String get logAutoscroll => '自動捲動';

  @override
  String get logClear => '清除';

  @override
  String get logCopied => '已複製';

  @override
  String get logCopy => '複製';

  @override
  String get logEmpty => '沒有訊息。';

  @override
  String logFailed({required Object error}) {
    return '無法取得紀錄：$error';
  }

  @override
  String get logHeader => '執行紀錄';

  @override
  String get logHint => '長按一行可以複製。密碼與權杖會遮起來。';

  @override
  String get logOpenFolder => '開啟紀錄檔資料夾';

  @override
  String get logSearch => '搜尋模組或訊息…';

  @override
  String get logShareNone => '還沒有紀錄檔';

  @override
  String get mapAutoHint => '點一下開啟這個自動事件';

  @override
  String get mapBase => '底圖';

  @override
  String get mapBaseStandard => '標準';

  @override
  String get mapBaseStreets => '街道';

  @override
  String get mapBaseTerrain => '地形';

  @override
  String get mapCatalogHint => '點一下載入這個地震';

  @override
  String get mapFitEvent => '事件';

  @override
  String get mapFitEventTip => '移到震源，沒有震源時移到目錄參考';

  @override
  String get mapFitStations => '全部測站';

  @override
  String get mapFitStationsTip => '縮放到所有測站';

  @override
  String mapIntensityCaption({
    required Object end,
    required Object measured,
    required Object start,
    required Object total,
  }) {
    return '$start–$end · 測得 $measured/$total 站';
  }

  @override
  String mapIntensityError({required Object error}) {
    return '震度計算失敗：$error';
  }

  @override
  String mapIntensityProgress({required Object done, required Object total}) {
    return '計算測站 $done/$total';
  }

  @override
  String get mapIntensityReading => '計算震度中…';

  @override
  String get mapIntensityWindowTooLong => '時間窗超過 30 分鐘，請縮小範圍再計算震度';

  @override
  String get mapLegend => '圖例';

  @override
  String get mapLegendAuto => '自動偵測：定案、更新中';

  @override
  String get mapLegendAutoNewest => '最新自動偵測';

  @override
  String mapLegendBelowScale({required Object step}) {
    return '未達 $step';
  }

  @override
  String get mapLegendCatalog => '目錄地震';

  @override
  String get mapLegendCircleP => 'P 到時定位圓';

  @override
  String get mapLegendCircleS => 'S 到時定位圓';

  @override
  String get mapLegendErh => '水平誤差（ERH）';

  @override
  String get mapLegendEvent => '目前事件';

  @override
  String get mapLegendEvents => '事件';

  @override
  String get mapLegendReference => '目錄震源';

  @override
  String get mapLegendSize => '規模（圓的大小）';

  @override
  String get mapLegendSource => '目前事件的來源';

  @override
  String get mapLegendStationHidden => '無波形列';

  @override
  String get mapLegendStationMag => '參與規模計算';

  @override
  String get mapLegendStationShown => '有波形列';

  @override
  String get mapLegendStationUsed => '參與定位';

  @override
  String get mapLegendStations => '測站';

  @override
  String get mapLegendWorkspace => '其他事件';

  @override
  String get mapMode => '地圖模式';

  @override
  String get mapModeIntensity => '震度';

  @override
  String get mapModeLocate => '定位';

  @override
  String get mapNoChannels => '沒有頻道';

  @override
  String get mapNoEvent => '還沒有震源或目錄參考';

  @override
  String get mapNoStations => '還沒有測站位置';

  @override
  String get mapScale => '震度分級';

  @override
  String get mapScaleCsis => '中國 CSIS 烈度';

  @override
  String get mapScaleCwa => '台灣 CWA 2020';

  @override
  String get mapScaleCwaOld => 'CWA 舊制（2020 年以前）';

  @override
  String get mapScaleJma => '日本 JMA 震度';

  @override
  String get mapScaleLpgm => '日本 LPGM 長週期';

  @override
  String get mapScaleMmi => '美國 USGS MMI';

  @override
  String get mapShareCopiedNotice => '已複製 1920×1080 震度分布圖到剪貼簿。';

  @override
  String get mapShareHint => '純 Rust 無頭向量繪製，依目前的震度分級畫出時間窗內各測站的震度。';

  @override
  String get mapShareIntensity => '分享震度圖';

  @override
  String get mapShareIntensityEmpty => '這個時間窗沒有測站測得震度';

  @override
  String get mapShareIntensityReading => '震度還在計算中，有測站測得震度後才能分享';

  @override
  String get mapShareIntensityTip => '將目前顯示的震度分布圖輸出成 1920×1080 圖片分享';

  @override
  String get mapShareRendering => '正在繪製高解析震度分布圖…';

  @override
  String get mapShareSavedNotice => '已儲存震度分布圖。';

  @override
  String get mapShareTitle => '分享震度分布圖';

  @override
  String get mapShowCatalog => '目錄地震';

  @override
  String get mapShowCircles => '定位圓';

  @override
  String get mapShowLabels => '測站代碼';

  @override
  String get mapStationAnomaly => '異常測站（已排除）';

  @override
  String get mapStationHint => '點一下加入或移除垂直分量；長按開選單';

  @override
  String get mapStationLocateUsed => '已參與定位';

  @override
  String get mapStationMagUsed => '已參與規模計算';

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
    return '單軸 PGA $pga gal · PGV $pgv cm/s';
  }

  @override
  String mapTipSva({required Object value}) {
    return 'Sva $value cm/s';
  }

  @override
  String get mapWorkspaceCurrent => '目前事件';

  @override
  String get mapWorkspaceHint => '點一下設為目前事件';

  @override
  String get modeAnalyzeInManual => '在手動模式重新分析';

  @override
  String get modeAnalyzeWindowManual => '在手動模式分析此時間窗…';

  @override
  String get modeFile => '檔案';

  @override
  String get modeHistory => '歷史';

  @override
  String get modeManual => '手動';

  @override
  String get modeManualEmptyTitle => '手動分析模式';

  @override
  String monitorAlertDepth({required Object km}) {
    return '深 $km km';
  }

  @override
  String monitorAlertTitle({required Object mag}) {
    return '$mag 自動定位';
  }

  @override
  String get monitorControlTip => '自動監測：點一下看狀態、開始或停止';

  @override
  String get monitorCycleMs => '週期耗時';

  @override
  String get monitorDelete => '刪除自動事件';

  @override
  String get monitorDeleteBody => '確定要刪除此自動事件嗎？列表紀錄與對應的 XML 定位檔將一併刪除，且無法復原。';

  @override
  String get monitorDeleteConfirm => '刪除';

  @override
  String get monitorDeleteTitle => '刪除自動事件';

  @override
  String get monitorDepth => '深度';

  @override
  String get monitorEventsToday => '今日事件數';

  @override
  String get monitorInvalidInteger => '請輸入整數';

  @override
  String get monitorInvalidNumber => '請輸入數字';

  @override
  String monitorInvalidRange({required Object max, required Object min}) {
    return '須介於 $min 到 $max 之間';
  }

  @override
  String monitorInvalidStation({required Object code}) {
    return '「$code」不是 NET.STA 測站代碼';
  }

  @override
  String monitorInvalidWindowStep({required Object min}) {
    return '至少要是週期的兩倍（$min 秒）';
  }

  @override
  String get monitorLabel => '自動監測';

  @override
  String get monitorLag => '延遲';

  @override
  String get monitorLastCycle => '上一輪';

  @override
  String get monitorNone => '尚無自動事件';

  @override
  String get monitorNoneHint => '在上方列的「自動監測」按開始，會從即時資料自動定位地震。';

  @override
  String get monitorNotReported => '引擎尚未回報監測狀態';

  @override
  String get monitorOpenFolder => '開啟自動事件資料夾';

  @override
  String get monitorOpenHint => '點一下開啟成目前事件';

  @override
  String get monitorPicks10m => '近 10 分鐘挑選筆數';

  @override
  String monitorPicksTip({required Object picks, required Object stations}) {
    return '$picks 筆挑選 · $stations 站';
  }

  @override
  String get monitorQuality => '定位品質';

  @override
  String get monitorReplay => '重播中';

  @override
  String get monitorReplayWindow => '重播時間窗';

  @override
  String get monitorStart => '開始';

  @override
  String get monitorStateError => '錯誤';

  @override
  String get monitorStateNoData => '測站不足';

  @override
  String get monitorStateRunning => '運作中';

  @override
  String get monitorStateStopped => '已停止';

  @override
  String get monitorStations => '監測測站';

  @override
  String get monitorStatusFinal => '定案';

  @override
  String monitorStatusOpen({required Object revision}) {
    return '更新中 r$revision';
  }

  @override
  String get monitorStatusWithdrawn => '撤銷';

  @override
  String get monitorStop => '停止';

  @override
  String get monitorToastClose => '關閉通知';

  @override
  String get monitorUnread => '上次查看後有變更';

  @override
  String get notifyGone => '自動事件裡已經沒有這個地震，可能已刪除，或超過保留期限。';

  @override
  String get notifyNoAnswer => '引擎沒有回應。請稍後從自動事件清單開啟。';

  @override
  String get notifyOpenFailed => '無法開啟這個地震';

  @override
  String get panelChannels => '測站';

  @override
  String panelCloseNamed({required Object name}) {
    return '關閉「$name」面板';
  }

  @override
  String get panelCollapse => '收合面板';

  @override
  String get panelExpand => '展開面板';

  @override
  String get panelHelicorder => '連續記錄圖';

  @override
  String get panelLog => '紀錄';

  @override
  String get panelMap => '地圖';

  @override
  String panelOpenNamed({required Object name}) {
    return '開啟「$name」面板';
  }

  @override
  String get panelResize => '拖曳調整面板寬度';

  @override
  String get panelTapToClose => '點一下關閉面板';

  @override
  String get pickAssociate => '加入目前事件';

  @override
  String pickEvent({required Object number}) {
    return '事件 #$number';
  }

  @override
  String pickSwitchEvent({required Object number}) {
    return '切換到事件 #$number';
  }

  @override
  String pickTip({
    required Object method,
    required Object owner,
    required Object probability,
  }) {
    return '$owner · $method · 機率 $probability';
  }

  @override
  String get pickUnassociate => '移出事件';

  @override
  String get pickUnassociated => '未關聯';

  @override
  String get pickbarDeselect => '取消選取';

  @override
  String get pickbarDragHint => '拖曳已選取的標記可移動到時';

  @override
  String pickbarEarlier({required Object step}) {
    return '提早 $step 秒';
  }

  @override
  String pickbarLater({required Object step}) {
    return '延後 $step 秒';
  }

  @override
  String get pickbarSelectHint => '點波形上的挑選標記即可修改';

  @override
  String pickbarSelected({
    required Object phase,
    required Object station,
    required Object time,
  }) {
    return '已選取 $station 的 $phase，$time';
  }

  @override
  String get pickbarTitle => '挑選動作';

  @override
  String pickbarWeightValue({required Object n}) {
    return '權重 $n';
  }

  @override
  String get qcReasonBaselineDrift => '長時間基線漂移';

  @override
  String get qcReasonClipped => '波形削波飽和';

  @override
  String get qcReasonDeadChannel => '頻道無訊號／異常';

  @override
  String get qcReasonTeleseismic => '遠地地震長週期波，儀器正常';

  @override
  String get responsesClear => '清空';

  @override
  String get responsesClearConfirm => '確認清空';

  @override
  String get responsesDeleteEpoch => '刪除此時段';

  @override
  String get responsesDropHint => '放開以匯入響應檔案或資料夾（同時段自動覆寫）';

  @override
  String get responsesEpochOpen => '至今';

  @override
  String get responsesImport => '匯入檔案';

  @override
  String get responsesImportFolder => '匯入資料夾';

  @override
  String responsesImportResult({
    required Object added,
    required Object files,
    required Object replaced,
  }) {
    return '匯入完成：掃描 $files 檔 · 新增 $added 筆 · 覆寫 $replaced 筆';
  }

  @override
  String responsesInventoryBadge({
    required Object epochs,
    required Object stations,
  }) {
    return '響應庫：$stations 站 · $epochs 時段';
  }

  @override
  String responsesLastImport({
    required Object added,
    required Object files,
    required Object replaced,
  }) {
    return '上次匯入：掃描 $files 檔 · 新增 $added 筆 · 覆寫 $replaced 筆';
  }

  @override
  String get responsesSearchEmpty => '找不到符合的響應紀錄';

  @override
  String get responsesSearchPlaceholder => '搜尋測站網、測站、頻道或來源檔…';

  @override
  String get responsesSectionHint =>
      '支援 SEED RESP、SeisComP XML、StationXML 匯入；重複的（頻道、起始時間）會自動覆寫。';

  @override
  String get responsesSectionTitle => '儀器響應資料庫';

  @override
  String responsesSummaryCounts({
    required Object channels,
    required Object epochs,
    required Object stations,
  }) {
    return '$stations 站 · $channels 頻道 · $epochs 時段';
  }

  @override
  String get responsesTemporaryBadge => '暫時';

  @override
  String responsesTemporaryCounts({required Object epochs}) {
    return '另有暫時 $epochs 時段';
  }

  @override
  String get responsesTemporaryRemove => '移除';

  @override
  String get responsesTemporaryRemoveAll => '全部移除';

  @override
  String get responsesTemporaryResponse => '暫時響應';

  @override
  String get responsesTemporarySave => '保存';

  @override
  String get responsesTemporarySaveAll => '全部保存';

  @override
  String get responsesTemporaryTitle => '暫時使用中（關閉 QuakeNeko 後移除）';

  @override
  String responsesUseFiles({required Object count, required Object names}) {
    return '$count 個響應檔：$names';
  }

  @override
  String get responsesUseSaved => '保存到響應庫';

  @override
  String get responsesUseSavedHint => '之後每次都會使用，可在 設定 › 儀器響應 管理。';

  @override
  String get responsesUseTemporary => '暫時使用';

  @override
  String get responsesUseTemporaryHint =>
      '只在這次開啟期間有效，關閉 QuakeNeko 後自動移除，不會寫入響應庫。';

  @override
  String get responsesUseTitle => '要如何使用這些儀器響應？';

  @override
  String get reviewInspectorNoOrigin => '尚未定位';

  @override
  String get reviewInspectorSummary => '摘要';

  @override
  String get reviewShellByDistance => '依震央距離排序';

  @override
  String get reviewShellDataTab => '資料';

  @override
  String get reviewShellEmptyHint =>
      '在左側「資料」撈取歷史波形，或直接匯入／拖入 MiniSEED、SAC、SEG-Y、TXT、CSV 檔案。';

  @override
  String get reviewShellRole => '審閱';

  @override
  String get reviewShellRoleReference => '目錄地震公布的規模，僅供參考；這個審閱台尚未計算規模';

  @override
  String get reviewShellRoleTip => '審閱台：載入事件的資料，挑選、定位、計算規模並儲存';

  @override
  String reviewShellScopeAuto({required Object id}) {
    return '自動事件 $id';
  }

  @override
  String reviewShellScopeCatalog({required Object id}) {
    return '目錄地震 $id';
  }

  @override
  String get reviewShellScopeFailed => '撈取失敗';

  @override
  String reviewShellScopeLoading({
    required Object done,
    required Object percent,
    required Object total,
  }) {
    return '撈取中 $done / $total · $percent%';
  }

  @override
  String get reviewShellScopeNone => '尚未載入資料';

  @override
  String get reviewShellScopeQuery => '歷史查詢';

  @override
  String reviewShellScopeSaved({required Object id}) {
    return '已存事件 $id';
  }

  @override
  String get reviewShellScopeTip => '這個審閱台載入的資料；點一下到「資料」分頁撈取歷史波形或匯入檔案';

  @override
  String get reviewDeskClose => '關閉審閱台';

  @override
  String reviewDeskFailed({required Object error}) {
    return '引擎拒絕了要求：$error';
  }

  @override
  String get reviewDeskFailedTitle => '審閱台無法使用';

  @override
  String get reviewDeskMapHint => '點一下測站即可選取，再點一下取消';

  @override
  String get reviewDeskOpening => '正在開啟審閱台…';

  @override
  String get reviewDeskProbeFailed => '沒有任何資料來源回應，請檢查網路後重試。';

  @override
  String get reviewDeskUnsavedClose => '關閉審閱台會失去這些變更。';

  @override
  String get reviewDeskWindowAtNow => '時間窗已到現在';

  @override
  String get settingsAboutCommit => '提交版本';

  @override
  String get settingsAboutData => '資料、模型與字型';

  @override
  String get settingsAboutDataHint => 'QuakeNeko 使用的資料與各自的授權條件。點一下可開啟來源。';

  @override
  String get settingsAboutEngine => '引擎';

  @override
  String get settingsAboutFonts => '報告圖的字型';

  @override
  String get settingsAboutLicense =>
      '本程式是自由軟體，採用 GNU Affero 通用公共授權條款第 3 版（AGPL-3.0-only）。';

  @override
  String get settingsAboutLicenseText => '授權全文';

  @override
  String get settingsAboutLicenseTitle => '授權';

  @override
  String settingsAboutLinkFailed({required Object error}) {
    return '無法開啟連結：$error';
  }

  @override
  String get settingsAboutMaps => '地圖';

  @override
  String get settingsAboutPackages => '套件授權';

  @override
  String get settingsAboutPicking => '自動挑選與深度';

  @override
  String get settingsAboutSource => '原始碼';

  @override
  String get settingsAboutVelocity => '速度模型與走時表';

  @override
  String get settingsBackgroundRun => '背景運作';

  @override
  String get settingsBackgroundRunLabel => '關閉視窗時縮至系統匣繼續監測';

  @override
  String get settingsBackgroundRunTip =>
      '關閉主視窗後程式仍於背景執行並接收地震訊號；可從系統匣圖示再次開啟或結束。';

  @override
  String get settingsBackupNothingTicked => '請先勾選至少一個項目';

  @override
  String settingsBackupShared({required Object name, required Object size}) {
    return '已匯出 $name（$size）';
  }

  @override
  String get settingsCatAbout => '關於';

  @override
  String get settingsCatBackup => '備份';

  @override
  String get settingsCatDiscord => 'Discord 通知';

  @override
  String get settingsCatDisplay => '顯示與波形';

  @override
  String get settingsCatGeneral => '一般';

  @override
  String get settingsCatMonitor => '自動監測';

  @override
  String get settingsCatSources => '資料來源';

  @override
  String get settingsCatTime => '時間與網路';

  @override
  String get settingsDensity => '密度';

  @override
  String get settingsDensityCompact => '緊湊';

  @override
  String get settingsDensitySpacious => '寬鬆';

  @override
  String get settingsDensityStandard => '標準';

  @override
  String get settingsDensityTip => '文字、按鈕、清單列與波形標籤的大小。緊湊放得最多；標準較容易點選；寬鬆適合平板與簡報';

  @override
  String get settingsEventFolder => '事件資料夾';

  @override
  String get settingsHardwareAcceleration => '硬體加速';

  @override
  String get settingsHardwareAccelerationLabel => '啟用 GPU 硬體加速';

  @override
  String get settingsHardwareAccelerationRestart => '變更將在重新啟動後完全生效';

  @override
  String get settingsHardwareAccelerationTip =>
      '使用 GPU 加速波形、頻譜圖與地圖繪製（預設開啟）；若遇畫面異常或擷取黑屏可關閉。';

  @override
  String get settingsLanguage => '語言';

  @override
  String get settingsLanguageSystem => '跟隨系統';

  @override
  String get settingsLogFolder => '紀錄檔資料夾';

  @override
  String get settingsLogRotationHint => '每日或單檔達 10 MB 換新檔，保留最近 7 天（上限 30 檔）';

  @override
  String get settingsMonitor => '自動監測';

  @override
  String get settingsMonitorAdvanced => '進階';

  @override
  String get settingsMonitorAutostart => '啟動時自動開始';

  @override
  String get settingsMonitorExclude => '排除測站';

  @override
  String get settingsMonitorExcludeHint => '以逗號分隔的 NET.STA，例如 TW.NACB, IU.TATO';

  @override
  String get settingsMonitorPopup => '自動定位到地震時發出系統通知';

  @override
  String get settingsMonitorPopupTip =>
      '新地震達到通知門檻時發出系統通知，離開 App 也看得到。系統會先詢問權限。';

  @override
  String get settingsMonitorSound => '提示音';

  @override
  String get settingsMonitorSoundTest => '測試音效';

  @override
  String get settingsMonitorStep => '週期（s）';

  @override
  String get settingsMonitorThreshold => '通知門檻';

  @override
  String get settingsMonitorThresholdTip => '規模達到這個值時通知（優先用 ML）';

  @override
  String get settingsMonitorWindow => '關聯時間窗（s）';

  @override
  String get settingsNotificationsAllow => '允許通知';

  @override
  String get settingsNotificationsDenied =>
      '系統目前不允許 QuakeNeko 發出通知。可以在這裡允許；如果之前拒絕過，請到系統設定開啟。';

  @override
  String get settingsNtp => 'NTP 伺服器';

  @override
  String get settingsNtpBuiltin => '內建（time.exptech.com.tw）';

  @override
  String settingsNtpInUse({required Object server}) {
    return '使用中：$server';
  }

  @override
  String get settingsNtpInvalid => '伺服器名稱無效';

  @override
  String get settingsNtpSet => '套用';

  @override
  String settingsNtpSynced({required Object ms}) {
    return '已同步，時差 $ms 毫秒';
  }

  @override
  String get settingsNtpUnsynced => '尚未同步';

  @override
  String get settingsPaletteGrayscale => '灰階（傳統地震儀）';

  @override
  String get settingsPaletteInferno => 'Inferno（熔岩）';

  @override
  String get settingsPaletteMagma => 'Magma（岩漿）';

  @override
  String get settingsPalettePlasma => 'Plasma（電漿）';

  @override
  String get settingsPaletteSwarm => 'Swarm（經典 Jet）';

  @override
  String get settingsPaletteTurbo => 'Turbo（高對比彩虹）';

  @override
  String get settingsPaletteViridis => 'Viridis（翠藍）';

  @override
  String get settingsResponsesTab => '儀器響應';

  @override
  String get settingsSpectroPalette => '頻譜圖配色樣式';

  @override
  String get settingsSpectroPaletteTip => '即時切換所有頻譜圖與色階圖例的配色';

  @override
  String get settingsStartupSpan => '啟動時預設時長';

  @override
  String get settingsStartupSpanTip => '每次啟動即時模式時波形窗格預設顯示的時長（預設 10 分鐘）';

  @override
  String get settingsTheme => '主題';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsThemeLight => '淺色';

  @override
  String get settingsThemeSystem => '跟隨系統';

  @override
  String get settingsTimezone => '時區';

  @override
  String get settingsTimezoneTaipei => 'UTC+8（台北）';

  @override
  String get settingsTimezoneUtc => 'UTC';

  @override
  String get shareButton => '分享定位圖片…';

  @override
  String get shareButtonShort => '分享';

  @override
  String get shareCopied => '已複製';

  @override
  String get shareCopiedNotice => '已複製 1920×1080 定位報告圖片到剪貼簿。';

  @override
  String get shareCopy => '複製圖片';

  @override
  String get shareCopyFailed => '複製圖片失敗。';

  @override
  String get shareCopyUnsupported => '此環境不支援直接複製圖片，請改用「儲存 PNG…」。';

  @override
  String get shareHint => '純 Rust 無頭向量繪製，含台灣底圖、誤差圈、震源機制與波形。';

  @override
  String get shareLocateFirst => '請先完成地震定位再分享圖片';

  @override
  String get shareRendering => '正在繪製高解析定位圖…';

  @override
  String get shareSave => '儲存 PNG…';

  @override
  String get shareSavedNotice => '已儲存定位報告圖片。';

  @override
  String get shareTheme => '圖片主題';

  @override
  String get shareThemeDark => '深色主題';

  @override
  String get shareThemeLight => '淺色主題';

  @override
  String get shareTitle => '分享地震定位報告圖片';

  @override
  String get sourceConnected => '已連線';

  @override
  String get sourceConnecting => '連線中…';

  @override
  String get sourceDisconnected => '已中斷';

  @override
  String sourceError({required Object detail}) {
    return '錯誤：$detail';
  }

  @override
  String get sourceReconnecting => '重新連線中…';

  @override
  String get sourceStarting => '啟動中…';

  @override
  String get sourcesAdd => '新增來源';

  @override
  String get sourcesAddTitle => '新增資料來源';

  @override
  String get sourcesApply => '套用並連線';

  @override
  String get sourcesAutoConnect => '啟動時自動連線';

  @override
  String get sourcesAutoConnectHint => '關閉時程式啟動不會自動連線此來源，需手動連線';

  @override
  String get sourcesBrowseGlobal => '瀏覽伺服器全球測站';

  @override
  String get sourcesBrowserApply => '套用訂閱';

  @override
  String get sourcesBrowserAvailable => '可訂閱';

  @override
  String sourcesBrowserChannelCount({required Object n}) {
    return '$n 個頻道';
  }

  @override
  String get sourcesBrowserEmpty => '目前沒有已連線的 SeedLink 伺服器測站。';

  @override
  String get sourcesBrowserFilterAll => '全部';

  @override
  String get sourcesBrowserFilterUnsubscribed => '未訂閱';

  @override
  String get sourcesBrowserFocusWorld => '全球';

  @override
  String get sourcesBrowserLoading => '載入伺服器測站清單中…';

  @override
  String sourcesBrowserMapHint({required Object n}) {
    return '已標註 $n 站 · 點一下切換訂閱，或點「框選」後拖曳';
  }

  @override
  String get sourcesBrowserSearchHint => '搜尋測站代碼、測站網或站名…';

  @override
  String sourcesBrowserSelectedCount({required Object n}) {
    return '已訂閱 $n 站';
  }

  @override
  String get sourcesBrowserSubscribed => '已訂閱';

  @override
  String sourcesBrowserSummary({
    required Object nets,
    required Object stations,
  }) {
    return '$stations 站 · $nets 網';
  }

  @override
  String get sourcesBrowserTitle => '瀏覽伺服器全球測站';

  @override
  String sourcesBrowserTruncated({required Object n}) {
    return '尚有 $n 個測站未顯示，請輸入更精確的關鍵字或切換至地圖選擇。';
  }

  @override
  String get sourcesBuiltin => '預設';

  @override
  String sourcesChannelCount({required Object n}) {
    return '$n 頻道';
  }

  @override
  String get sourcesConnectAll => '全部連線';

  @override
  String get sourcesDelete => '刪除來源';

  @override
  String get sourcesDisable => '停用來源';

  @override
  String get sourcesDisconnectAll => '全部中斷';

  @override
  String get sourcesDisconnectOne => '中斷';

  @override
  String get sourcesDragHandle => '拖曳調整排序';

  @override
  String get sourcesDragPriorityHint => '拖曳調整 FDSN 優先順序';

  @override
  String get sourcesEditTitle => '編輯資料來源';

  @override
  String get sourcesEnable => '啟用來源';

  @override
  String get sourcesEnabled => '啟用此來源';

  @override
  String sourcesEnabledCount({required Object n}) {
    return '已啟用 $n 個來源';
  }

  @override
  String get sourcesEnabledHint => '關閉時僅儲存設定，暫不連線使用';

  @override
  String get sourcesEndpointFdsn => 'FDSN 基礎網址（不含 /fdsnws）';

  @override
  String get sourcesEndpointHost => '伺服器位址（host:port）';

  @override
  String get sourcesFilter => '頻道篩選規則（選填）';

  @override
  String get sourcesFilterHint =>
      '支援萬用字元 * 與 ?，以逗號分隔（例：TW.*.*.BH?, IU.TATO.00.BH?）；留空則自動探索。';

  @override
  String get sourcesIntro => '可同時啟用多個 SeedLink、FDSN、Winston 或 Earthworm 來源。';

  @override
  String get sourcesManage => '管理資料來源…';

  @override
  String get sourcesName => '名稱';

  @override
  String get sourcesNamePlaceholder => 'GEOFON / 本地 SeedLink';

  @override
  String get sourcesNoMatch => '沒有符合搜尋的測站。';

  @override
  String get sourcesNoStations => '尚無測站。請連線資料來源或重新整理測站。';

  @override
  String get sourcesNoneEnabled => '尚未啟用任何來源';

  @override
  String get sourcesPairedFdsn => '輔助 FDSN 網址（選填，用於測站座標與歷史回補）';

  @override
  String get sourcesPollSecs => '即時輪詢間隔（秒）';

  @override
  String get sourcesPresets => '快速加入常用公開／本機來源';

  @override
  String get sourcesProtoEarthworm => 'Earthworm WaveServerV';

  @override
  String get sourcesProtoFdsn => 'FDSN Web Services';

  @override
  String get sourcesProtoSeedlink => 'SeedLink v3/v4';

  @override
  String get sourcesProtoWinston => 'Winston Wave Server (WWS)';

  @override
  String get sourcesProtocol => '通訊協定';

  @override
  String get sourcesRefreshFdsn => '強制重新整理 FDSN';

  @override
  String get sourcesRefreshFdsnDone => '已清除快取並重新取得此來源的 FDSN 測站與資料';

  @override
  String get sourcesRefreshingFdsn => '重新整理中…';

  @override
  String get sourcesSaveItem => '儲存來源';

  @override
  String get sourcesSearchHint => '搜尋測站、名稱、頻道';

  @override
  String get sourcesSectionDisabled => '未啟用';

  @override
  String get sourcesSectionEnabled => '已啟用';

  @override
  String get sourcesServerMatches => '伺服器可用頻道';

  @override
  String get sourcesShowChannel => '顯示於波形';

  @override
  String get sourcesSubscribeStation => '訂閱';

  @override
  String sourcesSubscribedOfTotal({
    required Object channels,
    required Object stations,
    required Object total,
  }) {
    return '已訂閱 $stations/$total 站 · $channels 頻道';
  }

  @override
  String sourcesSubscribedSummary({
    required Object channels,
    required Object stations,
  }) {
    return '已訂閱 $stations 站 · $channels 頻道';
  }

  @override
  String get sourcesTest => '測試連線';

  @override
  String get sourcesTesting => '測試中…';

  @override
  String get sourcesTransportHint => '可單獨開關 SeedLink 與 FDSN（不可同時關閉，停用請點左側 −）';

  @override
  String get stationAddThree => '加入三分量';

  @override
  String get stationAddVertical => '加入垂直分量';

  @override
  String stationOpenAnalysisBand({required Object band}) {
    return '進階地動與震度分析（$band）';
  }

  @override
  String get stationRemoveAll => '從波形列移除';

  @override
  String get stationRemoveImported => '從工作區移除此測站';

  @override
  String stationRemoveImportedBand({required Object band}) {
    return '從工作區移除 $band';
  }

  @override
  String get stationShowHelicorder => '在連續記錄圖顯示';

  @override
  String get stationShowMap => '在地圖上顯示';

  @override
  String get stationUnsubscribe => '取消訂閱此測站';

  @override
  String stationUnsubscribeBand({required Object band}) {
    return '取消訂閱 $band';
  }

  @override
  String get statusCounts => 'counts';

  @override
  String statusLatency({required Object t}) {
    return '延遲 $t';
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
    return '$n 封包/秒';
  }

  @override
  String get statusProblemsTip => '引擎問題；點一下開啟紀錄';

  @override
  String statusSMinusP({required Object km, required Object s}) {
    return 'S−P $s s ≈ $km km';
  }

  @override
  String get tables3dAuto => '自動建立走時表';

  @override
  String tables3dAutoHint({required Object n}) {
    return '為有挑選的測站逐一建立 3-D 走時表，開啟 App 後累計最多 $n 站。每站在電腦上約需 6–25 秒，手機可能更久；期間手機會發熱，並多用至少 300 MB 記憶體。完成後每站占約 8 MB 記憶體與儲存空間。走時表完成前的定位不會自動重做，請按「重新定位」。';
  }

  @override
  String get topGoto => '跳到時間';

  @override
  String get topGotoApply => '前往';

  @override
  String get topGotoEnd => '終點';

  @override
  String get topGotoFuture => '不可選擇晚於目前的時間';

  @override
  String get topGotoInvalid =>
      '看不懂這個時間。可輸入 2026-11-10 03:43、03:43:20、-10m 或 now。';

  @override
  String get topGotoMid => '中點';

  @override
  String get topGotoOutOfRange => '超出已載入資料範圍';

  @override
  String get topGotoRange => '已載入資料範圍';

  @override
  String get topGotoSnap => '貼齊邊界';

  @override
  String get topGotoStart => '起點';

  @override
  String get topGotoTime => '時間';

  @override
  String topProblems({required Object n}) {
    return '$n 個未讀問題；點一下開啟紀錄';
  }

  @override
  String get topShortcuts => '快捷鍵';

  @override
  String get touchBoxZoomHint => '長按波形後拖曳，放大框選的時間';

  @override
  String get touchMenuHint => '長按開啟選單';

  @override
  String get touchReadoutHint => '按住波形可看該時間的讀數';

  @override
  String get updateCheck => '檢查更新';

  @override
  String get updateChecking => '檢查中…';

  @override
  String get updateDownloading => '下載中…';

  @override
  String updateDownloadingPct({required Object pct}) {
    return '下載中 $pct%';
  }

  @override
  String updateFailed({required Object detail}) {
    return '檢查更新失敗：$detail';
  }

  @override
  String updateReadyTip({required Object version}) {
    return 'QuakeNeko $version 已下載完成。點一下立即重新啟動並安裝，或於下次啟動時自動替換。';
  }

  @override
  String updateRestartButton({required Object version}) {
    return '重啟更新 $version';
  }

  @override
  String updateStagedNote({required Object version}) {
    return '$version 已下載完成，將在下次啟動時自動更新。';
  }

  @override
  String get updateUpToDate => '目前已是最新版本。';

  @override
  String get velocityModelAk135 => 'AK135';

  @override
  String get velocityModelAk135DepthPhases => 'AK135 深度震相';

  @override
  String get velocityModelIasp91 => 'IASP91';

  @override
  String get velocityModelJma2001 => 'JMA2001';

  @override
  String get velocityModelJma2020a => 'JMA2020A 東北太平洋外海';

  @override
  String get velocityModelJma2020b => 'JMA2020B 東北外緣隆起';

  @override
  String get velocityModelJma2020c => 'JMA2020C 南海海槽';

  @override
  String get velocityModelNcsChamoli => 'NCS 查莫利';

  @override
  String get velocityModelNcsDelhi => 'NCS 德里';

  @override
  String get velocityModelNcsIndia => 'NCS 印度';

  @override
  String get velocityModelNeicCia => 'NEIC 亞平寧中部';

  @override
  String get velocityModelNeicCus => 'NEIC 美國中部';

  @override
  String get velocityModelNeicOgs => 'NEIC 奧克拉荷馬';

  @override
  String get velocityModelNeicWus => 'NEIC 美國西部';

  @override
  String get velocityModelScsnHk => 'SCSN Hadley–金森';

  @override
  String get velocityModelSwarmDefault => 'Swarm 預設';

  @override
  String get velocityModelTaiwan1d => '台灣 1-D';

  @override
  String get velocityModelTaiwanH141d => '台灣 H14 1-D';

  @override
  String get velocityModelTwPsH14 => 'TW-PS-H14 3-D';

  @override
  String get waveAllChannels => '全部頻道';

  @override
  String get waveAllChannelsEmpty => '尚未載入測站頻道';

  @override
  String get waveAllChannelsOnlyZ => '僅垂直 Z';

  @override
  String get waveAxisFrequency => '頻率（Hz）';

  @override
  String get waveBack => '回到上一個時間窗';

  @override
  String get waveBackEmpty => '沒有上一個時間窗';

  @override
  String get waveBackToLiveTip => '回到即時';

  @override
  String get waveChannelActionHeli => '連續記錄圖';

  @override
  String get waveChannelActionMap => '地圖';

  @override
  String get waveChannelDetailsMenu => '頻道詳情…';

  @override
  String get waveChannelPresetsTip => '快速切換顯示的頻道組合或清空波形';

  @override
  String get waveChannelSettingsCustomized => '已自訂';

  @override
  String get waveChannelSettingsMenu => '頻道設定…';

  @override
  String get waveChannelSettingsReset => '還原預設';

  @override
  String waveChannelSettingsTip({required Object channel}) {
    return '開啟 $channel 的頻道設定（檢視、窗長與 dB 範圍）';
  }

  @override
  String get waveChannelsNone => '未顯示';

  @override
  String waveChannelsShown({required Object n}) {
    return '頻道（$n）';
  }

  @override
  String get waveDeletePick => '刪除挑選';

  @override
  String get waveFilter => '濾波';

  @override
  String get waveFilterApply => '套用';

  @override
  String get waveFilterBadFilterOrder => '階數須為 1–20 的整數';

  @override
  String get waveFilterBadNumber => '請輸入大於 0 的數字';

  @override
  String get waveFilterBadOrder => '低頻須小於高頻';

  @override
  String get waveFilterCausal => '單向濾波';

  @override
  String get waveFilterCustom => '自訂…';

  @override
  String get waveFilterDirection => '濾波方向';

  @override
  String get waveFilterEmpty => '至少填一個頻率';

  @override
  String get waveFilterHigh => '高頻 Hz';

  @override
  String get waveFilterLow => '低頻 Hz';

  @override
  String get waveFilterOrder => '階數（Butterworth）';

  @override
  String get waveFilterType => '類型';

  @override
  String get waveFilterTypeBandpass => '帶通';

  @override
  String get waveFilterTypeHighpass => '高通';

  @override
  String get waveFilterTypeLowpass => '低通';

  @override
  String get waveFilterZeroPhase => '雙向濾波';

  @override
  String get waveFilterZeroPhaseStaticOnly => '雙向零相位僅於歷史／靜態畫面可用';

  @override
  String get waveFilterZeroPhaseTip => '雙向零相位（前向＋反向濾波，無相位延遲）';

  @override
  String get waveKindParticle => '質點運動';

  @override
  String get waveKindSpectra => '頻譜';

  @override
  String get waveKindSpectrogram => '頻譜圖';

  @override
  String get waveKindWave => '波形';

  @override
  String get waveLabelTip => '點一下選取或取消選取列；點兩下在連續記錄圖顯示；長按更多';

  @override
  String get waveLegendPredP => '理論 P';

  @override
  String get waveLegendPredS => '理論 S';

  @override
  String get waveLegendTip =>
      '實線：挑選到時（P／S）· 灰色虛線：未關聯的挑選 · 彩色虛線：定位模型理論到時（理論 P／理論 S）';

  @override
  String get waveLiveTip => '跟隨現在時間';

  @override
  String get waveMoveDown => '下移';

  @override
  String get waveMoveUp => '上移';

  @override
  String get waveNoTime => '這一列沒有時間軸';

  @override
  String get waveOpenAnalysis => '進階地動與震度分析';

  @override
  String get wavePanBack => '往前 20%';

  @override
  String get wavePanForward => '往後 20%';

  @override
  String get wavePanForwardLive => '即時已顯示到現在';

  @override
  String get wavePhase => '震相';

  @override
  String get wavePicks => '挑選';

  @override
  String get wavePicksAll => '全部';

  @override
  String get wavePicksCurrent => '目前事件';

  @override
  String get wavePicksShow => '顯示';

  @override
  String get wavePicksTip => '挑選：只顯示目前事件的，或全部';

  @override
  String get wavePlaceP => '在此標 P';

  @override
  String get wavePlaceS => '在此標 S';

  @override
  String get wavePolarity => '極性';

  @override
  String get wavePolarityDown => '下';

  @override
  String get wavePolarityUnknown => '不明';

  @override
  String get wavePolarityUp => '上';

  @override
  String get wavePresetClearShort => '全部移除';

  @override
  String get wavePresetGroupBand => '頻帶';

  @override
  String get wavePresetGroupComponent => '分量';

  @override
  String get wavePresetGroupInstrument => '儀器';

  @override
  String get wavePresetGroupScope => '範圍';

  @override
  String get wavePresetGroupSensor => '感測器';

  @override
  String get wavePresetOptAccel => '加速度計（N/L）';

  @override
  String get wavePresetOptAll => '全部';

  @override
  String get wavePresetOptAllInstruments => '全部儀器';

  @override
  String get wavePresetOptBandB => '寬頻（B）';

  @override
  String get wavePresetOptBandH => '高取樣（H）';

  @override
  String get wavePresetOptBandS => '短週期（S/E）';

  @override
  String get wavePresetOptHorizontal => '僅水平（N/E）';

  @override
  String get wavePresetOptPrimaryOnly => '每站僅主儀器';

  @override
  String get wavePresetOptVelocity => '速度計（H）';

  @override
  String get wavePresetOptZ => '僅垂直（Z）';

  @override
  String get wavePresetScopeShown => '目前顯示測站';

  @override
  String wavePresetShownOfTotal({
    required Object shown,
    required Object total,
  }) {
    return '已顯示 $shown / $total 頻道';
  }

  @override
  String get wavePresetsAllStations => '全部測站';

  @override
  String get waveReasonAnomaly => '異常';

  @override
  String get waveReasonIncompleteData => '有缺口';

  @override
  String get waveReasonLowSampleRate => '低取樣';

  @override
  String get waveReasonMissingChannels => '缺分量';

  @override
  String get waveReasonMissingResponse => '無響應';

  @override
  String get waveReasonNoData => '無資料';

  @override
  String get waveReasonNoLocation => '無座標';

  @override
  String get waveReasonTeleseismic => '遠地干擾';

  @override
  String get waveReasonVerticalOnly => '僅垂直';

  @override
  String get waveRemoveRow => '移除此列';

  @override
  String get waveRowHeight => '列高';

  @override
  String get waveRowHeightAuto => '自動';

  @override
  String get waveRowHeightAutoTip => '依窗格高度平均分配各列';

  @override
  String get waveRowHeightDecrease => '降低列高';

  @override
  String get waveRowHeightIncrease => '增加列高';

  @override
  String get waveRowHeightResizeTip => '拖曳調整列高；點兩下還原為自動';

  @override
  String get waveRowHeightTip => '調整每一列的高度（48–360 px，或自動符合窗格）';

  @override
  String waveSeconds({required Object n}) {
    return '$n 秒';
  }

  @override
  String get waveShowHelicorder => '在連續記錄圖顯示';

  @override
  String get waveShowMap => '在地圖上顯示';

  @override
  String get waveSort => '排序';

  @override
  String get waveSortDistance => '震央距離';

  @override
  String get waveSortNeedOrigin => '請先定位或載入目錄參考';

  @override
  String get waveSortP => 'P 到時';

  @override
  String get waveSortStation => '測站代碼';

  @override
  String get waveSpan => '時長';

  @override
  String get waveSpectroDb => '頻譜圖參數（窗長與 dB）';

  @override
  String get waveSpectroDbAuto => '自動';

  @override
  String get waveSpectroDbButtonAuto => 'dB 自動';

  @override
  String get waveSpectroDbCapture => '帶入目前';

  @override
  String get waveSpectroDbCaptureTip => '將目前頻譜圖的自動 dB 範圍帶入為手動上下限';

  @override
  String get waveSpectroDbChannelCustom => '單獨';

  @override
  String get waveSpectroDbChannelGlobal => '跟隨全域';

  @override
  String waveSpectroDbCustomCount({required Object n}) {
    return '$n 個頻道使用單獨設定';
  }

  @override
  String get waveSpectroDbFollowGlobal => '跟隨全域';

  @override
  String get waveSpectroDbGlobalHint => '全域自動與手動互斥，套用於所有未啟用單獨設定的頻道。';

  @override
  String get waveSpectroDbManageSolo => '管理單獨';

  @override
  String get waveSpectroDbManual => '手動';

  @override
  String get waveSpectroDbMax => '上限';

  @override
  String get waveSpectroDbMin => '下限';

  @override
  String get waveSpectroDbOffscreen => '未顯示';

  @override
  String waveSpectroDbRange({required Object max, required Object min}) {
    return '$min–$max dB';
  }

  @override
  String get waveSpectroDbRef => 'dB re 1 count²/Hz';

  @override
  String get waveSpectroDbResetChannels => '全部重設';

  @override
  String get waveSpectroDbShort => 'dB 範圍';

  @override
  String get waveSpectroDbSolo => '單獨';

  @override
  String get waveSpectroDbSoloAuto => '單獨自動';

  @override
  String get waveSpectroDbSoloBadge => '單獨';

  @override
  String get waveSpectroDbSoloEmpty => '目前沒有顯示中的頻譜圖頻道。';

  @override
  String get waveSpectroDbSoloHint => '單獨設定會覆寫全域（窗長與 dB），並在頻道旁顯示標記。';

  @override
  String get waveSpectroDbSoloManual => '單獨手動';

  @override
  String get waveSpectroDbTip => '調整頻譜圖窗長（預設 5 s）與色彩映射 dB 範圍，可全域設定或由單獨頻道覆寫';

  @override
  String get waveSpectroWindow => '窗長';

  @override
  String waveStaleBanner({required Object age}) {
    return '資料中斷：顯示的是 $age 前的資料';
  }

  @override
  String get waveStatusAnomaly => '異常（QC）';

  @override
  String get waveStatusDescAnomaly => '死頻道／飽和削波／基線漂移，已排除於自動挑選、定位與規模計算';

  @override
  String get waveStatusDescIncompleteData => '時間窗內有波形缺口、中斷或尚在載入的區段';

  @override
  String get waveStatusDescLowSampleRate => '取樣率低於 20 Hz，無法執行 AI 自動挑選（僅供手動／觀測）';

  @override
  String get waveStatusDescMissingChannels =>
      '缺少三分量之一（缺 Z 或缺兩個水平分量），影響三分量挑選與水平分量分析';

  @override
  String get waveStatusDescMissingResponse => '未匹配有效儀器響應或響應超期，無法去響應與計算規模／震度';

  @override
  String get waveStatusDescNoData => '目前時間窗沒有波形樣本（等待串流、空值或讀取失敗）';

  @override
  String get waveStatusDescNoLocation => '測站缺少經緯度座標，無法定位與標示於地圖';

  @override
  String get waveStatusDescReady => '所有項目皆通過，可完整參與挑選、定位、規模與震度分析';

  @override
  String get waveStatusDescTeleseismic =>
      '遠方大地震的長週期波使基線擺動；儀器正常，仍參與自動挑選、定位與規模計算';

  @override
  String get waveStatusDescVerticalOnly => '測站只登錄垂直分量，沒有缺少分量；它的 P 波可用於定位與遠震規模';

  @override
  String get waveStatusIncompleteData => '資料不完整';

  @override
  String waveStatusLine({required Object detail, required Object status}) {
    return '$status：$detail';
  }

  @override
  String get waveStatusLowSampleRate => '低取樣率';

  @override
  String get waveStatusMissingChannels => '缺少分量';

  @override
  String get waveStatusMissingResponse => '缺少響應';

  @override
  String get waveStatusNoData => '無波形資料';

  @override
  String get waveStatusNoLocation => '缺少地理資訊';

  @override
  String waveStatusNote({required Object note, required Object status}) {
    return '$status（$note）';
  }

  @override
  String get waveStatusReady => '正常（就緒）';

  @override
  String get waveStatusSubGaps => '波形有缺口';

  @override
  String get waveStatusTeleseismic => '遠地干擾';

  @override
  String get waveStatusVerticalOnly => '僅垂直分量';

  @override
  String get waveToolbar => '波形工具列';

  @override
  String get waveToolbarChannels => '頻道';

  @override
  String get waveToolbarFilter => '濾波';

  @override
  String get waveToolbarMore => '更多工具';

  @override
  String get waveToolbarPickTools => '挑選工具';

  @override
  String get waveToolbarViewScope => '套用到';

  @override
  String get waveView => '檢視';

  @override
  String get waveViewApplyAll => '套用此檢視至全部頻道';

  @override
  String get waveViewMixed => '檢視類型不同，點一下 W/S/G/O 可統一';

  @override
  String get waveViewNeedRows => '請先加入波形列';

  @override
  String get waveViewScopeAll => '全部';

  @override
  String get waveViewScopeAllTip => '目前 W/S/G/O 會套用至全部頻道；點一下列標籤或這裡，改為只套用單一頻道';

  @override
  String waveViewScopeSelected({required Object n}) {
    return '已選 $n';
  }

  @override
  String get waveViewScopeSelectedTip =>
      '目前 W/S/G/O 只套用至已選取的頻道；點一下取消選取，改為套用全部頻道';

  @override
  String get waveWaiting => '等待資料…';

  @override
  String get waveWeight => '權重';

  @override
  String waveWithKey({required Object key, required Object label}) {
    return '$label（$key）';
  }

  @override
  String get waveZoomIn => '時間範圍 ÷2';

  @override
  String get waveZoomOut => '時間範圍 ×2';

  @override
  String get wavesArchiveEmpty => '無資料';

  @override
  String get wavesArchiveLoading => '載入中…';

  @override
  String get wavesArmTip => '下一次在波形上點一下即標記此震相（再點一次這個按鈕取消）';

  @override
  String get wavesBackToLive => '回到即時';

  @override
  String get wavesEmpty => '在左側「測站」點分量，或在地圖上點測站，把波形加進來。';

  @override
  String get wavesFailed => '失敗';

  @override
  String get wavesLive => '即時';

  @override
  String xyBaz({required Object deg}) {
    return 'BAZ $deg°';
  }

  @override
  String get xyEnd => '終點';

  @override
  String xyEventBearing({required Object deg, required Object km}) {
    return '事件反方位角 $deg° · Δ $km km';
  }

  @override
  String xyMissing({required Object channels}) {
    return '缺少分量：$channels';
  }

  @override
  String get xyNoSamples => '樣本不足';

  @override
  String xyPeak({required Object db, required Object freq}) {
    return '峰值 $freq Hz · $db dB';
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
    return '$freq Hz（$period s）  $db dB';
  }

  @override
  String get xyResponseMissing => 'counts：無儀器響應，不繪 NLNM/NHNM';

  @override
  String get xyResponseOutOfRange => 'counts：沒有涵蓋此時段的儀器響應，不繪 NLNM/NHNM';

  @override
  String get xyResponseRemoved => '已去除儀器響應';

  @override
  String get xyResponseUnsupported => 'counts：此儀器響應無法換算成加速度，不繪 NLNM/NHNM';

  @override
  String get xyStart => '起點';

  @override
  String xyWelch({
    required Object overlap,
    required Object seconds,
    required Object segments,
  }) {
    return 'Welch 法，Hann 窗 $seconds s × $segments 段，重疊 $overlap%';
  }
}
