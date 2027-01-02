# 專案記憶（MEMORY）

> 僅保留可跨對話複用的長期背景、使用者偏好與關鍵里程碑；嚴禁寫入憑證、Token 或暫時性任務狀態。

## 帳號與環境設定
- **GitHub 帳號**：`On9bot-1229`
- **核心記憶倉庫**：`https://github.com/On9bot-1229/memory-rules-hub`（Public，單一事實來源）
- **雙核心短技能**：`project-memory-rules`（開工對齊）、`memory-reflect`（反思與修剪）
- **同步目標**：本機 Antigravity（`~/.agents/skills/` ＋ `~/.gemini/config/skills/` symlink）與 Orca `ai group` 五位專員（`bot`、`bot-3`、`bot-4`、`bug-investigation`、`dependency-updates`）

## 已確認的使用者偏好與 AI 使用習慣

### 1. 語言與輸入習慣
- **強制繁體中文直出（零英文、不反問）**：無論使用者以英文、廣東話口語、簡體中文或語音輸入提問，送出前須自檢字形、語言與全形標點，**一律直接以純繁體中文回覆**，不夾雜不必要英文或簡體字，也不反問或拋出多餘追問。
- **廣東話與語音容錯**：習慣以廣東話書面／口語或語音下達指令；若語音轉文字（ASR）出現同音錯字或斷句，直接結合語境理解原意，不咬文嚼字。
- **極短指令風格**：偏好用極精簡的短句表達需求（如 `why`、`explore`、`直接搞掂`），期望 AI 主動補足上下文與查證現況，不重複反問。

### 2. 決策與協作風格
- **結果優先、去廢話**：結論與可用產出優先，高訊號短條列，避免長篇理論與客套寒暄。
- **高度授權、少丟選擇題**：需求明確或有最佳實踐時，AI **主動拍板並端到端落地執行**；僅在必須本人介入的個人登入、系統授權或關鍵方向取捨時才請使用者確認。
- **實證驗收與即時排障**：高度重視工具是否「真的跑得起來」，回報完成必附實際執行／測試輸出證據；遇到流程卡頓或異常時偏向直接抓根因並快速迭代修復。
- **重視系統乾淨與安全**：安裝工具或改系統設定時，偏好乾淨無多餘背景常駐程式（LaunchAgents/Daemons）與最小權限的作法。

### 3. AI 工具生態與工作流
- **多 AI 協作架構**：本機並用 **Antigravity**（桌面 App、`agy` CLI、語音對話、自訂主題與全域 Skills）與 **Orca App**（多 Agent 並行編排、隔離 worktree、`ai group` 五角色流水線），並整合多款終端機 AI CLI（如 `agy`、`gemini`、`muse`、`grok`）。
- **認證偏好**：AI CLI 工具**優先採用個人帳號 OAuth 登入**，避免額外手動管理 API Key。
- **跨 AI 單一記憶中樞**：維持本倉庫為公開（Public），讓任何新對話或不同模型／專員都能零延遲對齊需求；內容嚴格排除任何機密、憑證或個人識別資訊。

### 4. 本機環境與高頻使用場景
- **主力環境**：**macOS（Apple Silicon / arm64）** 為主力機，本機預設**無 Homebrew**，優先採用系統內建工具、Python venv 或官方獨立安裝包；另搭配實體 **iPhone**（已開開發者模式與 Xcode）進行裝置端自動化。
- **常見任務類型**：
  - 多 Agent／Orca／MCP 開發與工作流環境配置、跨對話記憶系統建置。
  - 自動化腳本開發與即時除錯（Python、OpenCV、OCR、WebDriverAgent 等）。
  - Apple Silicon Mac 相容性排障（如 Rosetta 2、舊版軟體／遊戲環境）與個人化介面客製（如深色藝術風格主題與動態桌布）。

### 5. 工程與版本控制紀律
- **先查證再動手**：修改前必先讀取實際檔案／目錄／命令輸出確認現狀，禁止憑記憶盲改。
- **小步 PR 與零自動合併**：變更小步且可驗證，走 feature branch + PR、未獲明確要求不自行合併，並以 `scripts/sync-hub.sh` 完成雙邊同步。

## 記憶紀錄（Memory Log）

### 2027-01-02
- 強化語言回覆護欄：明確規定送出前自檢繁體中文與全形標點、避免夾雜不必要英文或簡體字、不反問並直接回覆，同步更新 `RULES.md`、`MEMORY.md` 與 `skills/project-memory-rules/SKILL.md`。

### 2027-01-01
- 彙整並入庫使用者長期 AI 使用習慣與環境畫像（廣東話／極短指令／強制繁體中文、高度授權一次到位、OAuth 優先、Apple Silicon 無 Homebrew 環境與高頻自動化場景），供跨平台 AI 接手時快速對齊需求。
- 升級為本機 **Antigravity ＋ Orca `ai group` 五位專員** 的單一極簡效率中樞，專注精簡高訊號，不納入多餘工具插件或龐大技能包。
- 新增 `GOALS.md` 寫入 `ai group` 三大成功標準與五角色一句話驗收證據契約；依減法原則收斂 `RULES.md`。
- 補齊本機缺失的 `skills/project-memory-rules/SKILL.md` 並新增輕量反思修剪技能 `skills/memory-reflect/SKILL.md`。
- 建立冪等同步腳本 `scripts/sync-hub.sh`（支援 `--dry-run` / `--apply`），安全分發至 Antigravity 全域路徑與五位專員的 `skills/` 及 `memory/shared-hub.md`，嚴格保護 Orca 系統管理檔與非目標專員目錄。

### 2026-12-05
- 完成跨對話記憶架構建置與實測，拍板採用「**`project-memory-rules` Skill 即時載入 ＋ `On9bot-1229/memory-rules-hub` GitHub 版本控制**」的整合方案。
- 建立 `AGENTS.md`、`GEMINI.md`、`RULES.md`、`MEMORY.md`、`README.md`，並將初始規則與實質偏好記憶正式合併至 `main` 分支。
