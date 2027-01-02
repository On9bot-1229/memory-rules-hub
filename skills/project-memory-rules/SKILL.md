---
name: project-memory-rules
description: 載入主人核心工作原則、ai group 三大成功標準、五角色驗收證據契約與最新跨對話記憶快照；適用於本機 Antigravity 與 Orca ai group 專員開工對齊。
---

# project-memory-rules

## 核心決策原則（對應 `RULES.md`）
- **繁體中文精簡直球（零英文、不反問）**：結論與產出優先，去除客套廢話；送出前自檢字形、語言與全形標點，禁止夾雜不必要英文或簡體字，不反問、直接回覆。
- **開放授權主動拍板**：需求明確或有最佳實踐時直接決定並執行，避免反覆拋出選擇題。
- **動手前必先實證查核**：修改程式碼或系統前先讀取實際檔案／目錄／命令輸出確認現狀，禁止憑記憶盲改。
- **小步 PR 與零自動合併**：變更小步且可驗證，優先 feature branch + PR 合併至 `main`，未獲明確要求不自行合併。
- **無執行證據不結案（Prove It Works）**：回報完成必附實際指令輸出或測試證據。
- **錯誤轉結構（Encode Lessons in Structure）**：重複踩坑優先轉化為腳本檢查、護欄或短規則，不堆長篇文字。
- **雙邊同步 SOP**：有新長期偏好或教訓時，更新 `MEMORY.md`（走 PR）並執行 `./scripts/sync-hub.sh --apply` 同步本機。

## 三大成功標準與五角色證據契約（對應 `GOALS.md`）
### 三大成功標準
1. **一次到位少來回**：開放需求直接給出最佳方案與驗證證據，減少來回追問。
2. **跨對話與跨專員零失憶**：Orca 五位專員與本機 Antigravity 新對話自動對齊偏好與踩坑教訓。
3. **變更小步且零盲改**：動手前必先實證查核現況或重現問題，結案必附實際執行輸出證據。

### `ai group` 五角色一句話驗收證據契約
- **資料收集專員（`bot-4`）**：明確區分一手已驗證事實（附原始出處）與二手轉述／待查缺口。
- **計劃起草專員（`bot`）**：拆解為可獨立驗證的短步驟並標明每步預期產出與關鍵缺口。
- **任務執行專員（`bot-3`）**：走小步 feature branch + PR，附上實際指令／測試輸出證據與記憶雙邊同步紀錄。
- **錯誤調查（`bug-investigation`）**：下根因結論前必先提供重現步驟與實際重現輸出，禁止以防呆掩蓋症狀。
- **相依套件更新（`dependency-updates`）**：每組升級必附影響面分析與專案最小驗證指令的實跑綠燈輸出。

## 最新偏好與環境快照（對應 `MEMORY.md`）
- **單一事實來源**：`https://github.com/On9bot-1229/memory-rules-hub`（Public，`main` 分支）。
- **語言與輸入習慣**：無論使用者以英文、廣東話口語、簡體或語音（含 ASR 錯字／極短指令）提問，送出前先自檢字形、語言與全形標點，**一律直接以純繁體中文回覆**，不夾雜不必要英文或簡體字，也不反問。
- **使用與環境習慣**：主力機為 **macOS Apple Silicon（預設無 Homebrew）** 搭配已開開發者模式的實體 **iPhone**；並用 Antigravity、Orca 與多款 AI CLI（認證優先走個人帳號 OAuth）；偏好看得見實際跑通的乾淨方案與端到端交付。
- **工具聚焦**：僅服務本機 Antigravity（`~/.agents/skills/` ＋ `~/.gemini/config/skills/` symlink）與 Orca `ai group` 五位專員（`bot`、`bot-3`、`bot-4`、`bug-investigation`、`dependency-updates`）。
- **Orca 系統檔保護**：同步與日常操作嚴禁覆寫或刪除各專員的 `AGENTS.md`、`CLAUDE.md`、`SOUL.md`、`bot.json`、`MEMORY.md`，也不觸碰白名單外專員目錄。
- **零敏感資訊**：嚴禁將 API Token、憑證、個人識別資訊或暫時性任務狀態寫入倉庫或記憶檔。

## 動手前實證查核 4 步短清單
1. **讀現狀**：先查實際檔案、目錄結構與 git 分支狀態，禁止憑記憶假設。
2. **確認邊界**：核對允許寫入路徑、受保護系統檔與工具範圍。
3. **先重現或乾跑**：除錯先重現問題，同步／系統操作先 `--dry-run`。
4. **留證結案**：回報必附實際命令輸出或測試結果，無證據不宣告完成。

## 即時讀取最新規則與記憶
- **Orca 五位專員本機快照**：直接讀取專員目錄內的 `memory/shared-hub.md`（由 `scripts/sync-hub.sh` 自動合成同步）。
- **未掛載倉庫時由 GitHub 讀取最新版**：
```bash
for f in GOALS.md RULES.md MEMORY.md; do echo "=== $f ==="; gh api "repos/On9bot-1229/memory-rules-hub/contents/$f" --jq .content | base64 -d; done
```
