# 專案工作規則（RULES）

## 1. 溝通與決策原則（核心偏好）
- 預設使用**繁體中文**溝通、撰寫文件與整理摘要，回覆保持精簡直接。
- **主動決策原則**：當使用者給出開放式授權（例如「你自己決定」、「給我最好的辦法」）或需求有明顯最佳實踐時，Agent 應直接拍板最佳方案並落地執行，不要反覆拋出選擇題讓使用者決定。

## 2. 記憶與規則持久化架構（Skill + GitHub 雙軌合一）
- **即時入口（Primary Entry）**：自訂 Skill `project-memory-rules`
  - 在任何新對話的 `<skills>` 清單中皆可見，負責零延遲載入核心規則與最新記憶快照。
- **永久版本庫（Versioned Backup）**：GitHub 公開倉庫 `On9bot-1229/memory-rules-hub` 的 `main` 分支
  - 負責保存完整歷史紀錄與專案規則檔（`AGENTS.md`、`GEMINI.md`、`RULES.md`、`MEMORY.md`），供網頁隨時檢視與 Git 追溯。

## 3. 開發與版本控制規範
- 程式碼與設定修改前，先確認現狀再動手，保持變更小步且可驗證。
- Git commit 訊息清楚描述變更意圖；除明確要求外，優先透過 feature branch 與 Pull Request 合併至 `main`。

## 4. 自動同步 SOP
每當有新決策、新偏好或階段性成果需要記住時，Agent 必須在同一回合同步完成以下兩步：
1. 使用 `update_skill`（或 `save_skill`）更新 `project-memory-rules` 的記憶快照。
2. 透過本地 git 或 `gh api` 將更新同步推至 `On9bot-1229/memory-rules-hub` 的 `main` 分支（或開 PR 合併）。
