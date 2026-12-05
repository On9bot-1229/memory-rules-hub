# memory-rules-hub

用於測試與保存 **跨對話專案記憶（Memory）** 與 **Agent 工作規則（Rules）** 的公開專案範本。

## 結構說明

- [`AGENTS.md`](./AGENTS.md)：通用 AI Agent 入口規範。
- [`GEMINI.md`](./GEMINI.md)：Gemini / Antigravity 專案規則入口。
- [`RULES.md`](./RULES.md)：專案運作規則與溝通偏好。
- [`MEMORY.md`](./MEMORY.md)：跨對話持久化的專案記憶紀錄。

## 雙軌持久化測試

本專案同時搭配 Antigravity 自訂 Skill **`project-memory-rules`** 進行雙邊測試：

1. **GitHub Repo（本專案）**：已掛載至目前 Antigravity Project，未來在此 Project 開啟的新對話會自動 clone 本 repo 並讀取規則與記憶檔。
2. **自訂 Skill（`project-memory-rules`）**：直接透過系統儲存的跨對話規則，不限單一 Project 皆可調用與更新。
