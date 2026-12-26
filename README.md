<div align="center">

# QuakeNeko Pocket

**QuakeNeko 的橫向手機版：在 iPhone、iPad 與 Android 上檢視地震波形。**

[![CI](https://img.shields.io/github/actions/workflow/status/ExpTechTW/QuakeNeko-Pocket/ci.yml?branch=main&label=CI)](https://github.com/ExpTechTW/QuakeNeko-Pocket/actions/workflows/ci.yml)
[![License](https://img.shields.io/badge/License-AGPL--3.0--only-blue.svg)](LICENSE)

</div>

---

## 狀態

開發中，還沒上架。操作邏輯跟[桌面版](https://github.com/ExpTechTW/QuakeNeko)一樣，分成兩個畫面：

- **監看牆**：即時波形、測站、地圖與震度圖、自動與目錄事件、警報
- **審閱台**：撈歷史波形或匯入檔案、挑選、自動挑選、定位、規模、機制解、儲存與匯出，最多同時開四個

另有連續記錄圖、地動與震度分析、分享圖、設定與執行紀錄。介面有繁體中文、簡體中文、英文、日文與韓文。
Android 可以在背景繼續監測。

訊號處理全在桌面版共用的 Rust 引擎 `qn-engine`。跟桌面版的差異與還沒做的見 [ROADMAP.md](ROADMAP.md)。

## 開發環境

- [mise](https://mise.jdx.dev)。Flutter **3.50.3** 與 Rust **1.100.1** 釘在 `mise.toml`，不要改用別的 SDK。
- 在 repo 根目錄執行一次 `mise install`。
- 啟動、測試、分析都走 `tool/` 腳本。不要自己打 toolchain。

## 常用指令

```sh
mise install
tool/run.sh -d "iPhone 17 Pro"   # 啟動。Windows 用 tool\run.ps1
tool/dev/test.sh                  # 測試
tool/dev/analyze.sh               # 格式 + 分析
tool/check.sh                     # CI 在本機會跑的全部
```

其餘腳本見 [AGENTS.md](AGENTS.md#toolchain)。

## 文件

| 檔案 | 內容 |
|---|---|
| [ROADMAP.md](ROADMAP.md) | 進度、預設決定、跟桌面版的差異、還沒做的 |
| [AGENTS.md](AGENTS.md) | 工具鏈、怎麼跑、提交前要過什麼、版本號 |
| [ARCHITECTURE.md](ARCHITECTURE.md) | 資料夾、分層、引擎橋接與各部分的契約 |
| [DESIGN.md](DESIGN.md) | 橫向版面、色彩與密度、手勢、元件、圖示、語系 |
| [commit.md](commit.md) | Commit 格式 |
| [pr.md](pr.md) | Pull request 格式 |

## 授權

[AGPL-3.0-only](LICENSE)。與 QuakeNeko 相同，引擎 crate 也是這份授權。
