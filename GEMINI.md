# GEMINI.md

本檔案為 Gemini / Antigravity 專案規則入口，與 `skills/project-memory-rules/SKILL.md` 及 `scripts/sync-hub.sh` 保持單一來源同步。

- 目標與五角色證據契約：[`GOALS.md`](./GOALS.md)
- 工作原則與雙邊同步 SOP：[`RULES.md`](./RULES.md)
- 跨對話長期記憶與偏好：[`MEMORY.md`](./MEMORY.md)
- 雙核心短技能與同步腳本：[`skills/`](./skills/)、[`scripts/sync-hub.sh`](./scripts/sync-hub.sh)

## 快速規則摘要
1. 預設**繁體中文**、結論優先、去廢話；開放授權時主動拍板執行。
2. 動手前先讀現狀實證查核；變更小步走 feature branch + PR，不自行合併，無執行證據不結案。
3. 重要偏好或教訓更新後，透過 PR 寫回本倉庫並執行 `./scripts/sync-hub.sh --apply` 同步本機 Antigravity 與 Orca 五位專員。

## 未掛載環境快速讀取
```bash
gh api repos/On9bot-1229/memory-rules-hub/contents/GOALS.md --jq .content | base64 -d
gh api repos/On9bot-1229/memory-rules-hub/contents/RULES.md --jq .content | base64 -d
gh api repos/On9bot-1229/memory-rules-hub/contents/MEMORY.md --jq .content | base64 -d
```
