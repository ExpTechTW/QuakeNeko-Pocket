<div align="center">

# QuakeNeko Pocket

**QuakeNeko 的橫向手機版：在 iPhone、iPad 與 Android 上檢視地震波形。**

[![CI](https://img.shields.io/github/actions/workflow/status/ExpTechTW/QuakeNeko-Pocket/ci.yml?branch=main&label=CI)](https://github.com/ExpTechTW/QuakeNeko-Pocket/actions/workflows/ci.yml)
[![License](https://img.shields.io/badge/License-AGPL--3.0--only-blue.svg)](LICENSE)

</div>

---

## 狀態

開發中，**Phase 0（骨架）**。目前有橫向首頁、設定（語言與主題）、以及檢查用的
工具鏈。即時波形、Rust 引擎、地圖都還沒接上。順序與預設決定見
[ROADMAP.md](ROADMAP.md)。

桌面版是 [QuakeNeko](https://github.com/ExpTechTW/QuakeNeko)。

## 開發環境

- [mise](https://mise.jdx.dev)。Flutter **3.50.3** 釘在 `mise.toml`，不要改用別的 SDK。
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
| [ROADMAP.md](ROADMAP.md) | 階段、預設決定、預計的 Rust 橋接 |
| [AGENTS.md](AGENTS.md) | 工具鏈、怎麼跑、提交前要過什麼、版本號 |
| [ARCHITECTURE.md](ARCHITECTURE.md) | 分層與目前已有的契約 |
| [DESIGN.md](DESIGN.md) | 橫向版面、主題、圖示、語系 |
| [commit.md](commit.md) | Commit 格式 |
| [pr.md](pr.md) | Pull request 格式 |

## 授權

[AGPL-3.0-only](LICENSE)。與 QuakeNeko 相同；之後接上的引擎 crate 也是這份授權。
