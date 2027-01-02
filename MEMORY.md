# 專案記憶（MEMORY）

> 僅保留可跨對話複用的長期背景、使用者偏好與關鍵里程碑；嚴禁寫入憑證、Token 或暫時性任務狀態。

## 帳號與環境設定
- **GitHub 帳號**：`On9bot-1229`
- **核心記憶倉庫**：`https://github.com/On9bot-1229/memory-rules-hub`（Public，單一事實來源）
- **雙核心短技能**：`project-memory-rules`（開工對齊）、`memory-reflect`（反思與修剪）
- **同步目標**：本機 Antigravity（`~/.agents/skills/` ＋ `~/.gemini/config/skills/` symlink）與 Orca `ai group` 五位專員（`bot`、`bot-3`、`bot-4`、`bug-investigation`、`dependency-updates`）

## 已確認的使用者偏好
- **語言與風格**：預設**繁體中文**，結論優先、高訊號短條列、去廢話。
- **互動決策**：開放需求或已有明顯最佳實踐時，Agent **主動拍板並執行**，減少來回選擇題。
- **工程紀律**：動手前必先實證查核；變更走小步 feature branch + PR、不自行合併；回報必附實際執行證據。
- **權限偏好**：記憶與規則倉庫可設為公開（Public），方便跨環境快速讀取；內容絕不含機密資訊。

## 記憶紀錄（Memory Log）

### 2027-01-01
- 升級為本機 **Antigravity ＋ Orca `ai group` 五位專員** 的單一極簡效率中樞，專注精簡高訊號，不納入多餘工具插件或龐大技能包。
- 新增 `GOALS.md` 寫入 `ai group` 三大成功標準與五角色一句話驗收證據契約；依減法原則收斂 `RULES.md`。
- 補齊本機缺失的 `skills/project-memory-rules/SKILL.md` 並新增輕量反思修剪技能 `skills/memory-reflect/SKILL.md`。
- 建立冪等同步腳本 `scripts/sync-hub.sh`（支援 `--dry-run` / `--apply`），安全分發至 Antigravity 全域路徑與五位專員的 `skills/` 及 `memory/shared-hub.md`，嚴格保護 Orca 系統管理檔與非目標專員目錄。

### 2026-12-05
- 完成跨對話記憶架構建置與實測，拍板採用「**`project-memory-rules` Skill 即時載入 ＋ `On9bot-1229/memory-rules-hub` GitHub 版本控制**」的整合方案。
- 建立 `AGENTS.md`、`GEMINI.md`、`RULES.md`、`MEMORY.md`、`README.md`，並將初始規則與實質偏好記憶正式合併至 `main` 分支。
