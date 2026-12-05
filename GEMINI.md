# GEMINI.md

本檔案為專案層級的 Gemini / Antigravity 規則入口，與全域自訂 Skill `project-memory-rules` 雙軌同步。

- 詳細工作規則與同步 SOP 見 [`RULES.md`](./RULES.md)。
- 專案記憶與使用者偏好見 [`MEMORY.md`](./MEMORY.md)。

## 快速規則摘要
1. 預設以**繁體中文**溝通，回覆精簡直接。
2. 遇到開放式授權時，**主動選擇最佳實踐並執行**，不反覆丟選擇題。
3. 重要決策或記憶更新須同步寫回 `On9bot-1229/memory-rules-hub` 的 `main` 分支與 `project-memory-rules` Skill。

## 未掛載環境快速讀取
在新對話未 clone 本倉庫時，可使用以下指令即時載入 `main` 分支記憶：
```bash
gh api repos/On9bot-1229/memory-rules-hub/contents/MEMORY.md --jq .content | base64 -d
```
