# QuakeNeko Pocket 開發規劃

QuakeNeko 桌面版的手機版:Flutter、**只支援橫向**、iPhone / iPad / Android 手機與平板。

- **引擎**:直接重用 [QuakeNeko](https://github.com/ExpTechTW/QuakeNeko) 的 Rust crates(`qn-engine`),
  用 flutter_rust_bridge v2 橋接。Flutter 只負責顯示與互動,跟桌面版「前端只顯示,資料與訊號處理在
  `qn-engine`」是同一個原則。
- **規範**:工具鏈(mise)、`tool/` 腳本、CI gate、commit 格式、版本編號全部沿用 DPIP。

## 架構

```text
Flutter (lib/)
  app/ core/ shared/ features/<name>/{data,domain,presentation}   ← DPIP 分層,layering.sh 強制
  core/engine/  EngineBridge、QNFR 影格解碼、指令與通知型別
        ↕ flutter_rust_bridge (FFI)
rust/  (crate qnp_bridge)
  依賴 qn-engine(cargo git 依賴,鎖定 rev)
  EngineHandle 長住;send 在背景執行緒;events / frames 轉成 Dart Stream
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
| 方向 | 只橫向:iOS `UIRequiresFullScreen`、Android `sensorLandscape`、Dart `setPreferredOrientations` |
| 語系 | UI 先做 `en` + `zh_TW`;commit 必填 `zh-Hant` / `en-US`,另允許 `zh-Hans` / `ja-JP`(對齊桌面四語) |
| 版本號 | DPIP 制度(`label` 26.1 / 26w50a、`train`、`code`),`SCHEME=1`(新 app 從未上架,不可抄 DPIP 的 4) |
| 狀態 / 路由 / model | provider + ChangeNotifier、go_router、freezed(同 DPIP) |
| 授權 | AGPL-3.0-only(連結 QuakeNeko 的 AGPL crates) |

> Android 16(targetSdk 36)起,大螢幕(最小寬度 ≥ 600dp)會忽略 App 的方向鎖定。平板被轉成直向時 UI 不能壞,
> 至少要能正常顯示。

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

### Phase 3 — 視圖

- Helicorder、頻譜圖(7 種配色、dB 範圍)、頻譜、質點軌跡
- 橫向雙欄版面(左:頻道 / 地圖,右:波形)

### Phase 4 — 事件與地圖

- 地圖、目錄地震、載入事件
- 手動挑 P / S、定位(1-D)、規模、存檔 / 匯出、分享圖

### Phase 5 — 歷史與檔案模式

- FDSN 歷史撈取、miniSEED 匯入(檔案選擇器、從其他 App 分享進來)

### Phase 6 — 自動監測與發布

- STA/LTA 自動挑波;PhaseNet、3-D 速度表、GFS1 改為首次使用時下載
- 背景策略:Android 前景服務、iOS 背景限制
- `release.yml`:snapshot → Play internal track / TestFlight
- 第一次上架前:Rust 升到 1.101(2026-12-24,Cargo `trim-paths` 在這版穩定),`rust/Cargo.toml` 加
  `[profile.release] trim-paths`,release 二進位裡才不會留下本機絕對路徑(1.100.1 的 panic 路徑含 `/Users/...`)

> 1.1b 實測(rev `7e9d882`,三個大檔仍嵌入):arm64 `libqnp_bridge.so` 34.5 MB、universal release APK 154.6 MB、
> iOS release `Runner.app` 71 MB。拿掉 `include_bytes!` 是體積的主要手段。

## 需要改 QuakeNeko(上游)的地方

- Cargo feature 讓 PhaseNet ONNX、`tw_ps_h14.bin`、`basemap.bin` 不用 `include_bytes!` 嵌入(Phase 6;若 Phase 1
  發現 App 體積或編譯時間無法接受就提前)
- `qn-engine/src/assets.rs` 寫死的路徑(`CARGO_MANIFEST_DIR`、桌面字型、`temp_dir()`)在手機上要靠
  `EngineConfig.data_dir`;iOS 暫存目錄會被清掉
- `notice_json` 與指令派送目前在 `apps/desktop/src-tauri`;兩邊重複太多時抽成共用 crate
