# memory-rules-hub

用於保存與同步 **跨對話專案記憶（Memory）** 與 **Agent 工作規則（Rules）** 的公開整合中心。

## 整合架構：Skill 主入口 ＋ GitHub 永久版本庫

本專案採用「即時入口 ＋ 永久版本庫」的單一整合閉環：

1. **即時入口（Primary Entry）**：Antigravity 自訂 Skill **`project-memory-rules`**
   - 不限 Project，在任何新對話中都能透過 `lookup_skill` 零延遲載入核心規則與最新記憶快照。
2. **永久版本庫（Versioned Backup）**：本倉庫（`On9bot-1229/memory-rules-hub`）的 **`main` 分支**
   - 已掛載至 Antigravity Project，完整保存規則檔與歷史記憶變更紀錄，也可在未掛載的新對話中透過 `gh api` 直接讀取。

## 檔案結構

- [`AGENTS.md`](./AGENTS.md)：通用 AI Agent 入口規範。
- [`GEMINI.md`](./GEMINI.md)：Gemini / Antigravity 專案規則入口。
- [`RULES.md`](./RULES.md)：溝通原則、主動決策規則與雙邊自動同步 SOP。
- [`MEMORY.md`](./MEMORY.md)：跨對話持久化的專案背景與使用者偏好記憶。

## 在新對話中快速讀取（未掛載本 Repo 時）

```bash
gh api repos/On9bot-1229/memory-rules-hub/contents/MEMORY.md --jq .content | base64 -d
```
