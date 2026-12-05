# 專案記憶（MEMORY）

> 本檔案用來記錄跨對話需要保留的專案背景、偏好設定、關鍵決策與進度，與全域自訂 Skill `project-memory-rules` 保持同步。

## 帳號與環境設定
- **GitHub 帳號**：`On9bot-1229`
- **核心記憶倉庫**：`https://github.com/On9bot-1229/memory-rules-hub`（Public，已掛載至目前 Project）
- **全域自訂 Skill**：`project-memory-rules`

## 已確認的使用者偏好
- **語言**：預設使用**繁體中文**。
- **互動風格**：偏好 Agent **主動做決定並直接執行最佳方案**，減少來回詢問與選擇題。
- **權限偏好**：記憶與規則倉庫可設為公開（Public），方便跨環境快速存取與讀取。

## 記憶紀錄（Memory Log）

### 2026-12-05
- 完成跨對話記憶架構建置與實測，拍板採用「**`project-memory-rules` Skill 即時載入 ＋ `On9bot-1229/memory-rules-hub` GitHub 版本控制**」的整合方案。
- 建立 `AGENTS.md`、`GEMINI.md`、`RULES.md`、`MEMORY.md`、`README.md`，並將初始規則與實質偏好記憶正式合併至 `main` 分支。
