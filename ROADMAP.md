# QuakeNeko Pocket 開發規劃

QuakeNeko 桌面版的手機版:Flutter、**手機只橫向、平板以橫向設計**、iPhone / iPad / Android 手機與平板。

- **引擎**:直接重用 [QuakeNeko](https://github.com/ExpTechTW/QuakeNeko) 的 Rust crates(`qn-engine`),
  用 flutter_rust_bridge v2 橋接。Flutter 只負責顯示與互動,跟桌面版「前端只顯示,資料與訊號處理在
  `qn-engine`」是同一個原則。
- **規範**:工具鏈(mise)、`tool/` 腳本、CI gate、commit 格式、版本編號全部沿用 DPIP。

## 架構

```text
Flutter (lib/)
  app/ core/ shared/ features/<name>/{data,domain,presentation}   ← DPIP 分層,layering.sh 強制
  core/engine/  EngineHub(監看牆 + 最多四個審閱台)、QNFR 影格解碼、指令與通知型別
  core/workspace/  頁面狀態:列、選取、時間窗、歷史、濾波、面板(桌面 state/workspace.ts)
        ↕ flutter_rust_bridge (FFI)
rust/  (crate qnp_bridge)
  依賴 qn-engine(cargo git 依賴,鎖定 rev)
  移植桌面殼的 hub:一個設定資料庫、一個即時引擎、每個審閱台各一個引擎;
  invoke(視窗, 指令, JSON) 用桌面 Tauri 的指令名稱與參數,frames / notices 轉成 Dart Stream
```

- **指令協定**沿用桌面 Tauri commands(同名、同參數的 JSON);**通知**沿用桌面 `notice_json` 的 `type`
  (`status`、`stations`、`event`、`catalog`、`stats`、`history`…)。兩邊協定一致,日後可抽成 QuakeNeko 的共用 crate。
- **影格**:`QNFR` v1 二進位原樣以 `Uint8List` 傳到 Dart,移植 `apps/desktop/src/engine/frame.ts` 的解碼。
  CustomPainter 畫 `columns`(lo/hi 包絡)、`polyline`、`xy`;頻譜圖用 `apps/desktop/src/wave/spectro.ts`
  的 LUT 上色成 `ui.Image`。所有降採樣、包絡、dB 格都在引擎算好,Dart 不重算。
- **地圖**:地圖套件直接吃 ExpTech 圖磚(basemap `.pbf` z≤9、terrain `.png` z≤11、gsi streets `.pbf` z≤14,
  URL 見 QuakeNeko `apps/desktop/src/map/style.ts`),不移植 `qn-map` 的 wgpu 三角化。
- **同時改兩個 repo**:本機用 gitignored 的 Cargo `[patch]` 指向 `../QuakeNeko`,比照 DPIP 的 `pubspec_overrides`。
  CI 一律用鎖定的 git rev。

## 預設決定

| 項目 | 決定 |
|---|---|
| bundle id / applicationId | `tw.exptech.quakeneko.pocket`(對齊桌面 `tw.exptech.quakeneko.desktop`) |
| Dart package | `quakeneko_pocket` |
| 顯示名稱 | QuakeNeko Pocket |
| Flutter | 3.50.3(同 DPIP) |
| Rust | 1.100.1(同 QuakeNeko `mise.toml`;QuakeNeko 要求 ≥ 1.95、edition 2024) |
| 最低版本 | Android minSdk 26 / iOS 15.0 |
| 方向 | 手機只橫向(iPhone `Info.plist`、Android `sensorLandscape`);平板以橫向設計,直放時改用上下排列的版面 |
| 語系 | 桌面五語(zh_TW、zh_CN、en、ja、ko),字串由 `tool/gen/l10n_from_desktop.sh` 匯入;commit 必填 `zh-Hant` / `en-US` |
| 操作邏輯 | 以桌面 `docs/DESIGN.md` 與釘住版本的程式碼為準,逐條對應;只改輸入方式(觸控)與版面(小螢幕) |
| 版本號 | DPIP 制度(`label` 26.1 / 26w50a、`train`、`code`),`SCHEME=1`(新 app 從未上架,不可抄 DPIP 的 4) |
| 狀態 / 路由 / model | provider + ChangeNotifier、go_router、freezed(同 DPIP) |
| 授權 | AGPL-3.0-only(連結 QuakeNeko 的 AGPL crates) |

> Android 16(targetSdk 36)起,大螢幕(最小寬度 ≥ 600dp)會忽略 App 的方向鎖定;iPadOS 27 也不再理會
> `UIRequiresFullScreen`。平板被轉成直向時 UI 不能壞。

## 階段

每個階段驗收通過(`tool/check.sh` 全綠 + 該階段的驗收條件)才進下一階段。

### Phase 0 — 骨架與基礎建設

| 步驟 | 內容 |
|---|---|
| 0.1 | Flutter 專案、平台識別碼、橫向鎖定、`mise.toml`、`analysis_options.yaml`、`tool/dev/*`、`tool/run.sh` |
| 0.2 | `lib/` 骨架:bootstrap、`Log`、`AppTime`、`SettingKey<T>` / `SettingsStore`、l10n、provider DI、go_router、橫向首頁 |
| 0.3 | gate 與 CI:commits / layering / l10n / storage / wall_clock / pubspec_lock / tooling / workflows、`ci.yml`、`version.sh`、build_info、`.githooks`、`commit.sh`、`check.sh` |
| 0.4 | 文件:`AGENTS.md`、`CLAUDE.md`、`ARCHITECTURE.md`、`DESIGN.md`、`commit.md`、`pr.md` |

驗收:`tool/check.sh` 全綠,`tool/run.sh` 能在模擬器啟動橫向空白首頁。

### Phase 1 — Rust 橋接

| 步驟 | 內容 |
|---|---|
| 1.1 | flutter_rust_bridge + `rust/` crate,git 依賴 `qn-engine`;`engine_info()` 版本字串顯示在首頁。iOS 模擬器與 Android arm64 編得過(先打通 `tract-onnx`、`rusqlite` bundled、`ring`、`tiny-skia` simd) |
| 1.2 | `EngineBridge`:spawn(`data_dir` / `events_dir` 用 App 文件目錄)、send、events stream、frames stream、shutdown;丟掉 viewport id `analyze` 的影格 |
| 1.3 | Dart `QNFR` 解碼器,golden fixture 由 Rust `encode_frame` 產生 |
| 1.4 | CI 加 Rust(fmt / clippy / test)與 `android.yml` / `ios.yml` 建置 |

驗收:模擬器上連 SeedLink,log 印出收到的影格與 rows 數。

### Phase 2 — 即時波形 MVP

- 資料來源設定(預設 EarthScope 台灣)、頻道列表與訂閱
  - 1.2 實測:桌面的 `connect`(`SourceConfig::taiwan()`,自動探索)會把資料 socket 擋到 `INFO STREAMS` 回來,
    30 秒內常拿不到樣本;`connect_sources` 指定單一 explicit stream(`TW.KMNB..BHZ`)約 11 秒就有波形。
    Phase 2 先用 explicit stream 讓畫面出得來,探索改成背景進行
- 波形堆疊(`columns` 繪製)、手勢平移 / 縮放、回到即時、濾波器開關
- 連線狀態;`stale` / `offline` 的資料不能顯示成即時
- 引擎校時(`NetClock`)接到 `AppTime`

驗收(2026-12-16):iOS 模擬器上 8 條預設頻道顯示即時波形,`tool/check.sh` 全綠。
沒做、往後排:背景探索測站與測站搜尋 UI;第二個資料來源(`exptech-studio`);
coverage 短空隙合併與 loading 斜線動畫。

### Phase 3 — 對齊桌面(2026-12-26 開始)

QuakeNeko 在 Phase 2 之後改了 184 個 commit:egui 版刪除、介面改成「監看牆 + 審閱台」、設定與訂閱改由引擎的
資料庫持有。Phase 3 先升到 `1848646`,再照桌面的操作邏輯移植;原本排在 Phase 4–6 的功能併進來。

| 步驟 | 內容 |
|---|---|
| 3.0 地基 | 引擎升版與 hub 橋接;通知與檢視的 Dart 型別、session、設定鏡像;五語字串匯入;色彩、密度、共用元件、三種版面、`WorkspaceController` |
| 3.1 波形窗 | 工具列、手勢、W / S / G / O 四種檢視、濾波、列標籤與通道狀態、挑選與理論到時、讀取進度、連續記錄圖 |
| 3.2 監看牆 | 測站樹與健康、地圖、事件欄(自動 / 目錄 / 已存)、摘要卡、警報橫幅、自動監測控制 |
| 3.3 審閱台 | 歷史查詢、檔案匯入、挑選編輯、自動挑選、定位、規模、機制解、儲存與匯出、從監看牆交接 |
| 3.4 設定與分析 | 設定各頁、資料來源、儀器響應、備份、進階地動與震度分析、分享圖、記錄 |

驗收:每個功能對照 `docs/DESIGN.md` 的對應段落;`tool/check.sh` 全綠;模擬器上用真實資料走過
監看 → 審閱 → 挑選 → 定位 → 儲存。

2026-12-26 在 iOS 模擬器上用真實資料走過一輪(USGS 目錄事件交接到審閱台 → 撈波形 → 自動挑選 → 定位 → 儲存 → 重開)。
還沒做、往後排:

- 實機:手勢手感、幀率、通知與音效、平板
- 日文、韓文與簡體字串沒有母語者看過

同一天補上的缺口:

| 項目 | 手機上的做法 |
|---|---|
| 多個審閱台 | 最多四個,一次顯示一個;從 `開啟審閱台` 的選單與左上角的名稱切換 |
| 點通知 | 在監看牆開啟那個事件,App 在前景、背景或沒開都一樣 |
| 3-D 走時表 | 設定裡的開關,預設關閉;桌面一律自動建立 |
| 背景監測 | Android 用前景服務,設定裡開啟;iOS 切到背景就停,設定頁會說明 |
| 快捷鍵、滑鼠、觸控板 | 實體鍵盤的快捷鍵可以改;波形、連續記錄圖與地圖都能用滑鼠與觸控板 |
| 檔案 | 從別的 App 拖進來(iPad、Android);整個資料夾匯入儀器響應 |
| 授權 | 關於頁列出 Rust crate 的授權 |

不移植:系統匣、自動更新、GPU 切換、多視窗位置記憶(手機沒有對應的東西)。

### Phase 4 — 背景與發布

- iOS 背景:系統不讓 App 一直連線,要警報就得由伺服器推播
- 體積:PhaseNet、3-D 速度表、GFS1 改為首次使用時下載
- `release.yml`:snapshot → Play internal track / TestFlight
- 第一次上架前:Rust 升到 1.101(Cargo `trim-paths` 在這版穩定),`rust/Cargo.toml` 加
  `[profile.release] trim-paths`,release 二進位裡才不會留下本機絕對路徑(1.100.1 的 panic 路徑含 `/Users/...`)

> 1.1b 實測(rev `7e9d882`,三個大檔仍嵌入):arm64 `libqnp_bridge.so` 34.5 MB、universal release APK 154.6 MB、
> iOS release `Runner.app` 71 MB。拿掉 `include_bytes!` 是體積的主要手段。

## 需要改 QuakeNeko(上游)的地方

- Cargo feature 讓 PhaseNet ONNX 與走時表不用 `include_bytes!` 嵌入(Phase 4)
- `qn-engine/src/assets.rs` 寫死的路徑(`CARGO_MANIFEST_DIR`、桌面字型、`temp_dir()`)在手機上要靠
  `EngineConfig.data_dir`;iOS 暫存目錄會被清掉
- `notice_json`、hub 與指令派送在 `apps/desktop/src-tauri`,Pocket 移植了一份;抽成共用 crate 就不必每次升版比對
