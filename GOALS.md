# 專案目標與驗收契約（GOALS）

> 本文件定義 `On9bot-1229/memory-rules-hub` 服務的核心目標、工具支援邊界與 `ai group` 五角色驗收證據契約。

## `ai group` 三大成功標準
1. **一次到位少來回**：開放需求直接給出最佳方案與驗證證據，減少來回追問。
2. **跨對話與跨專員零失憶**：Orca 五位專員與本機 Antigravity 新對話自動對齊偏好與踩坑教訓。
3. **變更小步且零盲改**：動手前必先實證查核現況或重現問題，結案必附實際執行輸出證據。

## 工具支援範圍（極簡專注）
- **支援對象**：
  - 本機 **Antigravity**（`~/.agents/skills/` 實體檔 ＋ `~/.gemini/config/skills/` 相對 symlink）。
  - 本機 **Orca `ai group` 五位專員**：`bot`（計劃起草專員）、`bot-3`（任務執行專員）、`bot-4`（資料收集專員）、`bug-investigation`（錯誤調查）、`dependency-updates`（相依套件更新）。
- **明確不做**：不新增 Cursor / Claude Code 專屬插件目錄、不安裝 `poteto/noodle`、不引入龐大通用技能包或長篇原則全文。
- **系統檔邊界**：僅同步各專員的 `skills/project-memory-rules/SKILL.md`、`skills/memory-reflect/SKILL.md` 與 `memory/shared-hub.md`；絕不修改 Orca 系統管理檔（`AGENTS.md`、`CLAUDE.md`、`SOUL.md`、`bot.json`、`MEMORY.md`）與非白名單專員目錄。

## `ai group` 五位專員一句話驗收證據契約
1. **資料收集專員（`bot-4`）**：明確區分一手已驗證事實（附原始出處）與二手轉述／待查缺口。
2. **計劃起草專員（`bot`）**：拆解為可獨立驗證的短步驟並標明每步預期產出與關鍵缺口。
3. **任務執行專員（`bot-3`）**：走小步 feature branch + PR，附上實際指令／測試輸出證據與記憶雙邊同步紀錄。
4. **錯誤調查（`bug-investigation`）**：下根因結論前必先提供重現步驟與實際重現輸出，禁止以防呆掩蓋症狀。
5. **相依套件更新（`dependency-updates`）**：每組升級必附影響面分析與專案最小驗證指令的實跑綠燈輸出。
