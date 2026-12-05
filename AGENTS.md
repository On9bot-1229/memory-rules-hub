# AGENTS.md

開始執行任務前，請先閱讀以下兩份文件（並確認已載入全域 Skill `project-memory-rules`）以取得最新上下文與規則：

1. [`RULES.md`](./RULES.md) — 溝通語言、主動決策原則、開發流程與自動同步 SOP。
2. [`MEMORY.md`](./MEMORY.md) — 專案背景、已確認的使用者偏好與最新記憶紀錄。

## 核心要求
- 預設使用**繁體中文**回覆與撰寫文件。
- 使用者給出開放式授權時，主動拍板最佳方案並直接執行，避免反覆拋出選擇題。
- 完成重要決策或偏好更新後，務必同步更新 `MEMORY.md`（推至 `main`）與自訂 Skill `project-memory-rules`。

## 跨專案快速讀取（未掛載本 Repo 的新對話）
若新對話未自動 clone 本倉庫，可直接執行以下指令從 `main` 分支讀取最新記憶與規則：
```bash
gh api repos/On9bot-1229/memory-rules-hub/contents/MEMORY.md --jq .content | base64 -d
gh api repos/On9bot-1229/memory-rules-hub/contents/RULES.md --jq .content | base64 -d
```
