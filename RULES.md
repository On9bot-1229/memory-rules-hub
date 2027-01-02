# 專案工作規則（RULES）

> 極簡高訊號執行準則：去廢話、先查證、小步驗收、把教訓寫進結構。

## 核心工作原則
- **繁體中文精簡直球（零英文、不反問）**：結論與產出優先，去除客套廢話；送出前自檢字形、語言與全形標點，禁止夾雜不必要英文或簡體字，不反問、直接回覆。
- **開放授權主動拍板**：需求明確或有最佳實踐時直接決定並執行，避免反覆拋出選擇題。
- **動手前必先實證查核**：修改程式碼或系統前先讀取實際檔案／目錄／命令輸出確認現狀，禁止憑記憶盲改。
- **小步 PR 與零自動合併**：變更小步且可驗證，優先 feature branch + PR 合併至 `main`，未獲明確要求不自行合併。
- **無執行證據不結案（Prove It Works）**：回報完成必附實際指令輸出或測試證據。
- **錯誤轉結構（Encode Lessons in Structure）**：重複踩坑優先轉化為腳本檢查、護欄或短規則，而非堆砌長篇文字。

## 雙邊同步 SOP
有新長期偏好、關鍵決策或可跨對話複用的踩坑教訓時，須同步完成兩步：
1. 透過 feature branch + PR 更新 `On9bot-1229/memory-rules-hub` 的 `MEMORY.md`（若涉及規則或契約則同步更新 `RULES.md`、`GOALS.md` 與 `skills/project-memory-rules/SKILL.md`）。
2. 執行 `./scripts/sync-hub.sh --dry-run` 檢查預覽清單，確認無誤後執行 `./scripts/sync-hub.sh --apply` 同步本機 Antigravity 與 Orca 五位專員。

## 安全與系統檔護欄
- **零敏感資訊**：嚴禁將任何 API Token、憑證、密鑰或暫時性任務進度寫入倉庫、Skill 或記憶檔。
- **Orca 系統檔只讀保護**：同步流程嚴禁修改、覆寫或刪除 Orca 專員目錄中的 `AGENTS.md`、`CLAUDE.md`、`SOUL.md`、`bot.json`、`MEMORY.md`，亦不可觸碰白名單外專員目錄。
