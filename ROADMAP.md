# QuakeNeko Pocket 開發規劃

QuakeNeko 桌面版的手機版：Flutter，手機只橫向、平板以橫向設計，支援 iPhone、iPad 與 Android 手機、平板。

- **引擎**直接重用 [QuakeNeko](https://github.com/ExpTechTW/QuakeNeko) 的 Rust crate（`qn-engine`），用
  flutter_rust_bridge 橋接。Flutter 只負責顯示與互動，資料與訊號處理都在引擎，跟桌面版同一個原則。
- **操作邏輯**以桌面版 `docs/DESIGN.md` 與釘住版本的程式碼為準，逐條對應；只改輸入方式（觸控）與版面（小螢幕）。
- **規範**（mise 工具鏈、`tool/` 腳本、CI、commit 格式、版本編號）沿用 DPIP。

這份文件只寫決定、跟桌面版的差異與還沒做的。現在的程式怎麼運作見 [ARCHITECTURE.md](ARCHITECTURE.md)，
畫面見 [DESIGN.md](DESIGN.md)，工具與流程見 [AGENTS.md](AGENTS.md)。

## 進度

| 階段 | 內容 | 狀態 |
|---|---|---|
| 0 | 專案骨架、`tool/` 腳本、gate 與 CI、文件 | 完成 |
| 1 | Rust 橋接：指令、通知、`QNFR` 影格 | 完成 |
| 2 | 即時波形 | 完成 |
| 3 | 對齊桌面：監看牆、審閱台、波形窗、設定、分析 | 功能完成，實機還沒測 |
| 4 | 上架 | 還沒開始，見[還沒做的](#還沒做的) |

桌面版 63 個指令裡，手機移植了 39 個。其餘 24 個在手機上沒有對應的東西，每一個的理由寫在
[rust/src/commands/mod.rs](rust/src/commands/mod.rs) 的 `OMITTED`，有測試確認兩份清單加起來沒有漏掉任何指令。

## 預設決定

| 項目 | 決定 |
|---|---|
| bundle id / applicationId | `tw.exptech.quakeneko.pocket`（對齊桌面 `tw.exptech.quakeneko.desktop`） |
| 最低版本 | Android 8.0（minSdk 26）、iOS 15.0 |
| Flutter / Rust | 3.50.3（同 DPIP）/ 1.100.1（同 QuakeNeko），釘在 `mise.toml` |
| 方向 | 手機只橫向；平板以橫向設計，直放時改用上下排列的版面。Android 16 與 iPadOS 27 在大螢幕上不理會 App 的方向鎖定，所以直放不能壞 |
| 語系 | 桌面版的五語（zh_TW、zh_CN、en、ja、ko），字串由 `tool/gen/l10n_from_desktop.sh` 匯入 |
| 指令與通知 | 跟桌面版的 Tauri 指令同名、同參數，通知用同樣的 `type`，日後才抽得成共用 crate |
| 地圖 | 地圖套件直接讀 ExpTech 圖磚，不移植桌面版 `qn-map` 的 wgpu 繪圖 |
| 體積 | 模型、走時表與格林函數都嵌在 App 裡，離線就能用；下載大小約 76 MB（iOS）、78 MB（Android arm64） |
| 版本號 | DPIP 的制度，`SCHEME=1`（新 App，不可抄 DPIP 的 4），見 [AGENTS.md § Versions](AGENTS.md#versions) |
| 授權 | AGPL-3.0-only（連結 QuakeNeko 的 AGPL crate） |

## 跟桌面版不同的地方

| 項目 | 手機上的做法 |
|---|---|
| 審閱台 | 最多四個，一次顯示一個；從 `開啟審閱台` 的選單與左上角的名稱切換 |
| 設定、執行紀錄、連續記錄圖、分析 | 是頁面，不是另外的視窗 |
| 通知 | 點通知會在監看牆開啟那個事件，App 在前景、背景或沒開都一樣 |
| 背景監測 | Android 用前景服務，在設定裡開啟；iOS 切到背景就停，設定頁會說明 |
| 3-D 走時表 | 設定裡的開關，預設關閉；桌面版一律自動建立 |
| 快捷鍵、滑鼠、觸控板 | 接上實體鍵盤就能用，快捷鍵可以改；波形、連續記錄圖與地圖都支援滑鼠與觸控板 |
| 檔案 | 從系統的檔案選擇器或別的 App 拖進來（iPad、Android）；圖片與匯出檔用系統的分享 |

不移植：系統匣、自動更新、硬體加速切換、多視窗的位置記憶。

## 還沒做的

### 上架前

- **實機測試**：到目前為止只在模擬器上用真實資料走過。要看手勢手感、幀率、通知與音效、拖放、觸控板、
  平板，以及 Android 背景監測的耗電與各家廠商的省電限制。
- **字串**：日文、韓文與簡體中文沒有母語者看過。
- **App 圖示**：還是 Flutter 的預設圖示。
- **Play Console**：背景監測的前景服務是 `specialUse` 類型，上架時要填用途說明並經過審查。
- **本機路徑**：release 二進位檔裡留有編譯機器的絕對路徑（`/Users/...`）。Rust 1.101 起可以在
  `rust/Cargo.toml` 的 `[profile.release]` 設 `trim-paths`；`qn-engine` 裡寫死的路徑還要改上游。
- **`release.yml`**：建置、簽署並送到 Play 內部測試與 TestFlight。現在的 CI 只建置，不簽署也不上傳。

### 之後

- **iOS 背景警報**：系統不讓 App 在背景一直連線，要由伺服器推播。
- **跟上桌面版**：引擎釘在 `rust/Cargo.toml` 的 `rev`。升版前先跑 `tool/dev/upstream_drift.sh`，看移植過來的
  檔案在上游改了什麼。

## 需要改 QuakeNeko（上游）的地方

- `notice_json`、hub 與指令派送在 `apps/desktop/src-tauri`，Pocket 移植了一份。抽成共用 crate 就不必每次升版比對。
- `qn-engine/src/assets.rs` 用 `env!("CARGO_MANIFEST_DIR")` 當找不到檔案時的路徑，編譯後會留在二進位檔裡，
  `trim-paths` 改不到。
- 如果日後要縮小體積，需要 Cargo feature 讓 PhaseNet 與走時表不必用 `include_bytes!` 嵌入，改成首次使用時下載。
