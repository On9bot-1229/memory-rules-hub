# AGENTS.md

開始執行任務前，請先確認已載入 `project-memory-rules` Skill 並閱讀以下核心文件：

1. [`GOALS.md`](./GOALS.md) — `ai group` 三大成功標準、工具支援範圍與五角色驗收證據契約。
2. [`RULES.md`](./RULES.md) — 核心工作原則、小步 PR 規範、雙邊同步 SOP 與系統檔護欄。
3. [`MEMORY.md`](./MEMORY.md) — 長期環境背景、使用者偏好與關鍵記憶紀錄。
4. [`skills/`](./skills/) — 雙核心短技能（`project-memory-rules`、`memory-reflect`）。
5. [`scripts/sync-hub.sh`](./scripts/sync-hub.sh) — 本機 Antigravity 與 Orca `ai group` 五位專員冪等同步腳本。

## 核心要求
- **繁體中文精簡直球**；開放授權時主動拍板最佳方案並落地。
- **動手前先實證查核**，變更走小步 feature branch + PR（不自行合併），結案必附實際指令／測試輸出證據。
- 有新長期偏好或可複用教訓時，更新 `MEMORY.md`（走 PR）並執行 `./scripts/sync-hub.sh --apply` 同步本機。

## 跨專案快速讀取（未掛載本 Repo 的新對話）
```bash
gh api repos/On9bot-1229/memory-rules-hub/contents/GOALS.md --jq .content | base64 -d
gh api repos/On9bot-1229/memory-rules-hub/contents/RULES.md --jq .content | base64 -d
gh api repos/On9bot-1229/memory-rules-hub/contents/MEMORY.md --jq .content | base64 -d
```
