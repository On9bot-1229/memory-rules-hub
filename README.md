# memory-rules-hub

專注服務 **本機 Antigravity** 與 **Orca `ai group` 五位專員** 的單一極簡記憶、規則與技能中樞。

## 整合架構（單一事實來源 ＋ 冪等本機同步）

1. **版本控制中樞（Single Source of Truth）**：本倉庫 `On9bot-1229/memory-rules-hub`（`main` 分支）
   - 集中維護目標與契約（`GOALS.md`）、工作原則（`RULES.md`）、長期記憶（`MEMORY.md`）與雙核心短技能（`skills/`）。
2. **本機冪等分發（`scripts/sync-hub.sh`）**：
   - **Antigravity 全域技能**：同步至 `~/.agents/skills/<skill>/SKILL.md`，並於 `~/.gemini/config/skills/<skill>` 建立相對 symlink（`../../../.agents/skills/<skill>`），與既有 `orca-cli` 去重慣例一致。
   - **Orca `ai group` 五位專員**（`bot`、`bot-3`、`bot-4`、`bug-investigation`、`dependency-updates`）：僅同步各專員的 `skills/project-memory-rules/SKILL.md`、`skills/memory-reflect/SKILL.md` 與自動合成的 `memory/shared-hub.md`。
   - **嚴格系統檔保護**：絕不修改各專員的 `AGENTS.md`、`CLAUDE.md`、`SOUL.md`、`bot.json`、`MEMORY.md`，也不觸碰白名單外專員目錄。

## 檔案結構

- [`AGENTS.md`](./AGENTS.md)：通用 AI Agent 入口規範。
- [`GEMINI.md`](./GEMINI.md)：Gemini / Antigravity 專案規則入口。
- [`GOALS.md`](./GOALS.md)：`ai group` 三大成功標準、工具範圍與五角色驗收證據契約。
- [`RULES.md`](./RULES.md)：核心工作原則、雙邊同步 SOP 與安全護欄。
- [`MEMORY.md`](./MEMORY.md)：跨對話持久化的環境背景、使用者偏好與里程碑。
- [`skills/project-memory-rules/SKILL.md`](./skills/project-memory-rules/SKILL.md)：開工對齊技能（原則、契約、偏好快照與實證查核短清單）。
- [`skills/memory-reflect/SKILL.md`](./skills/memory-reflect/SKILL.md)：輕量記憶提煉（Reflect）與定期修剪（Meditate）技能。
- [`scripts/sync-hub.sh`](./scripts/sync-hub.sh)：冪等同步腳本（預設 `--dry-run`，加 `--apply` 實際寫入）。

## 快速同步本機環境

```bash
# 1. 預覽變更（不寫入檔案）
./scripts/sync-hub.sh --dry-run

# 2. 執行實際同步（冪等，可重複執行）
./scripts/sync-hub.sh --apply
```

## 未掛載本 Repo 時快速讀取

```bash
gh api repos/On9bot-1229/memory-rules-hub/contents/GOALS.md --jq .content | base64 -d
gh api repos/On9bot-1229/memory-rules-hub/contents/RULES.md --jq .content | base64 -d
gh api repos/On9bot-1229/memory-rules-hub/contents/MEMORY.md --jq .content | base64 -d
```
