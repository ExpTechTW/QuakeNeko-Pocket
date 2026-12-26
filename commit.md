# Commit 格式

**commit 訊息就是更新日誌。** `tool/release/notes.sh` 直接讀這些訊息產生
release note，所以一則寫壞的 commit 會在使用者讀得到的地方留下一個洞——而
commit 訊息推出去之後**改不了**，唯一的修法是 rebase。

`tool/check/commits.sh` 是 CI gate，不合格直接失敗。目前沒有 workflow 會呼叫
`tool/release/notes.sh`；格式仍然照那支腳本會讀的形狀寫，因為 note 沒有第二個
來源。

---

## 提交前必須跑 `tool/commit.sh`

```sh
tool/commit.sh
```

**git hook 會自動跑，不用記得。** `tool/dev/setup.sh` 裝好 `.githooks` 之後
（`tool/run.sh` 第一次啟動時會自動裝），`pre-commit` 和 `pre-push` 各跑一次，
而且**真的會擋下來**：

| hook | 跑什麼 | 擋什麼 |
|---|---|---|
| `pre-commit` | `tool/commit.sh --no-check` | 提交時就該修的：在 `main` 或 `master` 上提交、有 merge commit、現有 commit 訊息不合格、stage 了建置產物或 `lib/core/build_info.g.dart`。rebase / merge / cherry-pick / revert 進行中直接放行 |
| `pre-push` | 先看實際要推的 ref，沒有差異就不跑，其餘執行 `tool/commit.sh --push` | 推到 `main` 或 `master`、有 merge commit、訊息不合格、**落後 base**，以及 CI 的每一道 gate。看的是推去哪裡，不是目前在哪個分支，所以在 `main` 上推 tag 不會被擋 |

**落後 base 在提交時只是警告、推送時才是 blocker。** 落後擋的是合併，不是提交。

真的要繞過時：`git commit --no-verify` / `git push --no-verify`。

它不會 commit、不會 stage、不會 fetch，只把「現在提交會出什麼事」一次講完：
分支與 HEAD、落後幾則、有沒有 merge commit、staged / unstaged / untracked、
這次碰到哪些 feature、是不是只碰單一平台、訊息格式、現有 commit 過不過 gate。

它預設也會跑 `tool/check.sh`，也就是 `.github/workflows/ci.yml` 的內容。這時
過期的產生檔（codegen、橋接綁定）會被重新產生，然後 gate 才失敗，記得一起提交。
比較久的步驟有快取：key 是那一步會讀到的檔案的**內容**雜湊，不是 mtime，而且
只記成功。

```sh
tool/commit.sh --message <草稿檔>   # 額外驗一份還沒提交的訊息
tool/commit.sh --no-check          # 只看簡報與 commit 訊息，不跑 CI 的 gate
QNP_NO_CACHE=1 tool/commit.sh      # 什麼都不信，全部重跑
```

提交完**再跑一次**——這時它檢查的是你剛寫的那一則。

它不會替你判斷「這是不是一件事」。它只會在改動跨了太多 feature、或文件和程式
混在一起的時候，提醒你停一下。

---

## 格式

```
<type>(<scope>): <英文摘要>

<Category>(<locale>): <更新日誌條目>
<Category>(<locale>): <更新日誌條目>
```

摘要行給 `git log` 讀，條目行給使用者讀。有更新日誌條目時，條目之前要有一行
`Platform:`（見「平台」）。

**沒有散文說明。** 為什麼這樣做、試過什麼、踩到什麼坑，全部寫在程式碼註解裡
——那是下一個改這段程式的人會看到的地方，而更新日誌的讀者一項都用不到。

---

## 摘要行

```
feat(wave): show the live trace from the selected channel
└┬─┘ └─┬┘  └──────────────────┬─────────────────────────┘
 type scope                  摘要
```

### type

| type | 用在 | 進更新日誌？ |
|---|---|---|
| `feat` | 使用者拿到新東西 | 要有條目，分類自己宣告 |
| `fix` | 修正使用者遇得到的錯誤行為 | 要有條目，分類自己宣告 |
| `perf` | 一樣的行為，更少的資源 | 要有條目，分類自己宣告 |
| `refactor` | 一樣的行為，更好的結構 | 通常不寫 |
| `docs` | 只有文件 | ✗ |
| `test` | 只有測試 | ✗ |
| `build` | 建置、發布、相依套件 | ✗ |
| `ci` | workflow、gate | ✗ |
| `style` | 只有排版，沒有語意 | ✗ |
| `chore` | 其他雜務 | ✗ |
| `revert` | 回退某個 commit | ✗ |

gate 強制要有條目的是 `feat` / `fix` / `perf`。其餘 type 不強制。分類是條目
自己宣告的 `New` / `Optimization` / `Fix`，不是從 type 推的——所以一個
`chore:` 如果真的修好了使用者看得到的東西，寫一行 `Fix(...)` 它就會進 note。

**選 type 的判準是「使用者看不看得到」，不是「改了哪個資料夾」。**

### scope

選填，小寫，對應功能區：通常是 `lib/features/` 的資料夾名（`wave` `review`
`map` `settings`），或 `engine` `ui` `l10n` `ios` `android` 這類範圍。gate
**沒有白名單**，只接受 `[a-z0-9._-]+`。跨多個區的改動就**不要寫 scope**——硬填
一個會讓讀 `git log` 的人找錯地方。更新日誌不讀 scope。

### 摘要本身

- **英文，純 ASCII。** 中文在下面的條目，不在這裡
- **祈使句**：`add`、`fix`、`stop`、`show`。不是 `added`、`fixes`、`adding`
- **不是名詞片語**
- 最多 **72 字元**，結尾**不加句號**。GitHub 附在摘要後面的 ` (#123)` 不計入
- 說明**做了什麼給使用者**，不是碰了哪個檔案

祈使語氣是寫作規則。gate 查的是 type、scope 的字元、長度、結尾句號、以及是否純
ASCII。

---

## 更新日誌條目

說明區塊裡的每一行 `Category(locale): 文字` 都是更新日誌的一個條目，
`tool/release/notes.sh` 用一條正則表達式把它們抓出來。

```
feat(wave): draw the selected channel on the trace

Platform: all

New(zh-Hant): 波形區畫出目前選到的頻道
New(en-US): the trace draws the channel you selected
```

### 格式

```
New(zh-Hant): 波形區畫出目前選到的頻道
└┬┘ └──┬──┘  └──────────┬───────────┘
分類    語系              條目文字
```

| 分類 | 在 note 裡的標題 |
|---|---|
| `New` | 🌟 新功能 |
| `Optimization` | 🔌 最佳化 |
| `Fix` | 🐞 錯誤修正 |

### 語系

| | |
|---|---|
| **必填** | `zh-Hant`、`en-US` |
| 選填 | `zh-Hans`、`ja-JP` |

這四個是 `tool/check/commits.sh` 的 `KNOWN_LOCALES`。寫成 `en_US`、`zh-TW`、
或任何不在清單裡的標籤，gate 會擋。UI 的五個語言（`AppLanguage`）是另一份
清單，見 [DESIGN.md](DESIGN.md#localization)。

**各語言的條目數量要對得起來。** 同一個分類裡，`zh-Hant` 寫了兩則、`en-US` 只寫
一則，gate 會擋。某個選填語系一行都沒寫，就當成沒有那個語言，不要求對齊。

下面兩種 gate **不會擋**，要自己看：

- `feat` / `fix` / `perf` 以外的 type 寫了條目，卻少了一個必填語系
- 一則 commit 有兩個分類，其中一個分類完全沒有 `en-US`

### 寫什麼

**一行講完一件使用者感覺得到的事。**

```
✗ New(zh-Hant): 重構 waveform repository 並把 QNFR 解碼移到 domain
✓ New(zh-Hant): 波形改成選到頻道就畫出來，不用先開設定
```

- 寫**結果**，不是實作。crate 名、`domain` 契約、分層 gate 都是 diff 的事
- 不用寫「為什麼」——那是給審查者的，寫在程式碼註解裡
- 一則 commit 可以有多個條目，也可以跨分類；但**超過三個就回去看**
  [一個 commit 一件事](#一個-commit-一件事)
- 一個條目寫在一行裡。真的要折行，續行開頭**一定要縮排**：沒縮排的續行 gate 不會
  擋，note 裡卻只剩第一行

### 沒有條目的 commit

`docs` `test` `build` `ci` `style` `chore` `refactor` 通常不寫任何一行，就不會
出現在更新日誌裡。`feat` / `fix` / `perf` **至少要有一行**，gate 會擋。

整行的 `=== 中文 ===` 會被擋：語言是由條目的語系分的，不用分隔線。

---

## 平台

**有更新日誌條目的 commit 一定要寫 `Platform:`**，放在條目**之前**：

```
fix(wave): stop the trace jumping when a tablet is turned

Platform: android

Fix(zh-Hant): 修正平板轉成直向時波形會跳一下
Fix(en-US): fix the trace jumping when a tablet is turned upright
```

- 只接受 `all`、`android`、`ios`：兩個平台都影響寫 `all`，只影響一個就寫那一個
- **沒寫或寫錯都會被擋下**
- 沒有條目的 commit 不需要寫；寫了也會檢查值
- `tool/release/notes.sh` 會在該項前面放文字：`all` 是 `Android · iOS`，
  單平台就是 `Android` 或 `iOS`

---

## 一個 commit 一件事

**這條 gate 驗不了**——沒有辦法判斷兩個改動算不算「同一件事」。它靠 review。

### 為什麼

- 更新日誌一則 commit 可以有多個條目，但塞兩件不相干的事，revert 與
  `git bisect` 都會連帶扯到另一件
- 讀者會看到一個講兩件事的項目

### 徵兆

| 徵兆 | 例子 |
|---|---|
| 摘要裡有 **and** | `draw the trace and add the station map` |
| 摘要在**列舉** | `add helicorder, spectrogram, and particle motion` |
| 說明分成**互不相關的兩段** | 第一段講濾波器、第二段講地圖圖磚 |
| 一個檔案是**文件**、另一個是**程式** | `AGENTS.md` + `tool/check/commits.sh` |
| 需要**兩個 type** 才講得清楚 | 一半是 `fix` 一半是 `feat` |

這五個都不是硬性錯誤——`fix: stop the trace and the helicorder from stalling`
可以是同一個停更。但它們值得停一下。

### 怎麼拆

```sh
git reset --mixed HEAD~1     # 保留變更，取消 commit
git add <第一組檔案>
git commit
git add <第二組檔案>
git commit
```

同一個檔案裡有兩件事的話，先寫出中間狀態、commit、再寫回最終狀態、再 commit。

---

## 禁止（gate 會擋）

- **有條目卻沒寫 `Platform:`**，或寫了 `all`、`android`、`ios` 以外的值
- **工具署名**：`Generated with`、🤖、`claude.com`、`openai.com`
- **`Co-authored-by:` / `Signed-off-by:` 裡出現工具**：`claude`、`copilot`、
  `cursor`、`gpt`、`codex`、`gemini`、`[bot]`、`noreply@anthropic`、`openai`。
  Dependabot 那一行 `Signed-off-by` 會先被拿掉再判斷，旁邊若還有工具署名仍然算

commit 的作者是人。工具把自己寫進紀錄，等於讓歷史對「誰為這個改動負責」說謊。

**`Co-Authored-By:` 任何形式都不要加**，包括人的。gate 只認得出工具名稱，所以人的
那一行不會讓 gate 失敗——規則比 gate 嚴，這一條靠你和 review。

---

## 範例

只影響一個平台的，見[平台](#平台)。

### 一則 commit，兩個條目

```
perf(helicorder): draw one row as it arrives

Platform: all

Optimization(zh-Hant): 連續記錄圖改成有新的一列就畫，不用等整段到齊
Optimization(en-US): the helicorder draws each new row as it arrives
Fix(zh-Hant): 修正某一列畫失敗會把已經畫好的清掉
Fix(en-US): a row that fails to draw no longer clears the rows already on screen
```

### 多一個語言

有人寫了就有，沒寫就退回英文。

```
fix(settings): keep the chosen language after a restart

Platform: all

Fix(zh-Hant): 重開之後會留在上次選的語言
Fix(en-US): the language you picked is still selected after a restart
Fix(ja-JP): 再起動しても前回選んだ言語のままになります
```

### 不進更新日誌的

```
chore: refresh the pubspec lockfile
ci: cache the toolchain on main only
```

### 錯的長什麼樣

```
✗ New(zh-Hant): 重構 frame decoder，改走 EngineHub，並把降採樣留在
    qn-engine（分層 gate 說 presentation 不能伸進 data）
```

實作細節、檔名、分層規則——**全部在 diff 裡**，而更新日誌的讀者一項都用不到。

---

## 更新日誌怎麼組成

`tool/release/notes.sh <label> <code>` 印出 snapshot 的 note，加 `--release`
印出正式版的 note。`--any` 不印 note，只用退出碼回答範圍裡有沒有條目。

note 依條目的分類分成三個區塊，不看 commit 的 `<type>`。

**繁體中文（`zh-Hant`）直接展開；其他每個語言各自摺在 `<details>` 裡**，並用
`<!-- qnp-lang:xx -->` 包起來，外層再有一組 `<!-- qnp-en -->`。序號寫在文末的
`<!-- qnp-build: <code> -->`。

每一項前面是平台文字（`Android · iOS`、`Android` 或 `iOS`），後面是作者與
該則 commit 的連結。正式版（`--release`）的範圍是上一個 `v*` tag 到現在，
並且在條目第一次出現的 snapshot tag 後面補一個標記。snapshot 的範圍是上一個
tag 到現在，條目不另標 snapshot 名。

---

## 合併前必須 rebase

CI 在 pull request 上會擋兩件事（`ci.yml` 的「Branch is rebased on the base」）。
`tool/check.sh` 不跑這一步；`tool/commit.sh --push` 會。

| 擋什麼 | 為什麼 |
|---|---|
| 分支裡有 **merge commit** | `tool/check/commits.sh` 用 `--no-merges` 走訪——merge 訊息是產生的不是寫的——所以**任何從 merge 進來的東西都不會被檢查** |
| 分支**落後** base | 它是對著一個已經不存在的 main 測過的 |

```sh
git fetch origin
git rebase origin/main
git push --force-with-lease
```

**PR 裡任何一則不合格，整個 CI 就失敗。** gate 走的是分支自己的頂端
（`github.event.pull_request.head.sha`），不是 checkout 出來的合併節點。

直推 `main` 會被 `pre-push` 擋下。開分支，再 rebase。

### gate 只看 commit，不看 PR 標題與描述

**PR 的標題和描述完全不在檢查範圍內。** 被判的是分支上每一則 commit。標題和
描述的格式在 [pr.md](pr.md)，沒有 gate。

這在「進 main 的是 commit 本身」的前提下才安全。squash 會把沒被檢查過的標題
和描述送進 main，所以這個 repo 的合併方式是 rebase。

---

## 不合格怎麼辦

CI 會印出哪一則、哪裡不對。因為訊息無法事後修改：

```sh
git rebase -i <base>        # 把有問題的標成 reword
git push --force-with-lease
```

用 `--force-with-lease` 而不是 `--force`：期間有人推過東西它會拒絕。

推之前先在本機驗：

```sh
tool/check/commits.sh origin/main..HEAD
```
