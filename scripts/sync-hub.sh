#!/usr/bin/env bash
set -euo pipefail

# 冪等同步腳本：將 On9bot-1229/memory-rules-hub 的雙核心技能與合成快照
# 同步至本機 Antigravity 全域技能目錄與 Orca ai group 五位專員。

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

HOME_DIR="${HOME_DIR:-$HOME}"
ORCA_BOTS_DIR="${ORCA_BOTS_DIR:-$HOME_DIR/.orca/bots}"

# 核心技能與 Orca ai group 五位專員白名單（嚴格限定，不可擴及 bot-2 / group-ai-group）
SKILLS=("project-memory-rules" "memory-reflect")
ORCA_ALLOWLIST=("bot" "bot-3" "bot-4" "bug-investigation" "dependency-updates")

MODE=""
EXPLICIT_MODE=0

usage() {
  cat <<'EOF'
用法：
  ./scripts/sync-hub.sh [--dry-run | --apply | --help]

說明：
  --dry-run   預覽所有預計變更，不寫入任何檔案（未指定參數時的預設模式）。
  --apply     執行實際同步（冪等；內容一致時回報 unchanged 不重複寫入）。
  --help, -h  顯示本說明。

可選環境變數：
  HOME_DIR       覆蓋本機家目錄（預設：$HOME）
  ORCA_BOTS_DIR  覆蓋 Orca bots 根目錄（預設：$HOME_DIR/.orca/bots）
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run)
      if [[ "$MODE" == "apply" ]]; then
        echo "ERROR: 不可同時指定 --dry-run 與 --apply" >&2
        exit 1
      fi
      MODE="dry-run"
      EXPLICIT_MODE=1
      shift
      ;;
    --apply)
      if [[ "$MODE" == "dry-run" ]]; then
        echo "ERROR: 不可同時指定 --dry-run 與 --apply" >&2
        exit 1
      fi
      MODE="apply"
      EXPLICIT_MODE=1
      shift
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      echo "ERROR: 不支援的參數：$1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ -z "$MODE" ]]; then
  MODE="dry-run"
fi

# 檢查倉庫內必備來源檔
REQUIRED_SOURCES=(
  "$REPO_ROOT/GOALS.md"
  "$REPO_ROOT/RULES.md"
  "$REPO_ROOT/MEMORY.md"
)
for skill in "${SKILLS[@]}"; do
  REQUIRED_SOURCES+=("$REPO_ROOT/skills/$skill/SKILL.md")
done

for src in "${REQUIRED_SOURCES[@]}"; do
  if [[ ! -f "$src" ]]; then
    echo "ERROR: 缺少來源檔案：$src" >&2
    exit 1
  fi
done

# 統計計數器
COUNT_CREATED=0
COUNT_UPDATED=0
COUNT_LINKED=0
COUNT_UNCHANGED=0
COUNT_SKIPPED=0

# 防禦性保護：確保永遠不會讀寫 Orca 受保護系統檔
assert_safe_target() {
  local dst="$1"
  local base
  base="$(basename "$dst")"
  case "$base" in
    AGENTS.md|CLAUDE.md|SOUL.md|bot.json|MEMORY.md)
      echo "ERROR: 偵測到受保護系統檔，已中止寫入：$dst" >&2
      exit 1
      ;;
  esac
}

assert_allowed_orca_target() {
  local bot="$1"
  local rel="$2"
  local allowed_bot=0
  local b
  for b in "${ORCA_ALLOWLIST[@]}"; do
    if [[ "$b" == "$bot" ]]; then
      allowed_bot=1
      break
    fi
  done
  if [[ "$allowed_bot" -ne 1 ]]; then
    echo "ERROR: 專員不在白名單內，已中止：$bot" >&2
    exit 1
  fi

  case "$rel" in
    skills/project-memory-rules/SKILL.md|skills/memory-reflect/SKILL.md|memory/shared-hub.md)
      ;;
    *)
      echo "ERROR: 路徑不在 Orca 允許寫入清單內，已中止：$bot/$rel" >&2
      exit 1
      ;;
  esac
}

sync_file() {
  local src="$1"
  local dst="$2"
  assert_safe_target "$dst"

  if [[ -f "$dst" ]] && cmp -s "$src" "$dst"; then
    echo "  [unchanged] $dst"
    COUNT_UNCHANGED=$((COUNT_UNCHANGED + 1))
    return 0
  fi

  if [[ -f "$dst" ]]; then
    if [[ "$MODE" == "dry-run" ]]; then
      echo "  [would update] $dst"
    else
      mkdir -p "$(dirname "$dst")"
      cp "$src" "$dst"
      echo "  [updated] $dst"
    fi
    COUNT_UPDATED=$((COUNT_UPDATED + 1))
  else
    if [[ "$MODE" == "dry-run" ]]; then
      echo "  [would create] $dst"
    else
      mkdir -p "$(dirname "$dst")"
      cp "$src" "$dst"
      echo "  [created] $dst"
    fi
    COUNT_CREATED=$((COUNT_CREATED + 1))
  fi
}

ensure_symlink() {
  local link_path="$1"
  local expected_target="$2"

  if [[ -L "$link_path" ]]; then
    local current_target
    current_target="$(readlink "$link_path")"
    if [[ "$current_target" == "$expected_target" ]]; then
      echo "  [unchanged] $link_path -> $expected_target"
      COUNT_UNCHANGED=$((COUNT_UNCHANGED + 1))
      return 0
    fi
    if [[ "$MODE" == "dry-run" ]]; then
      echo "  [would relink] ${link_path} -> ${expected_target} (目前：${current_target})"
    else
      ln -sfn "$expected_target" "$link_path"
      echo "  [relinked] $link_path -> $expected_target"
    fi
    COUNT_LINKED=$((COUNT_LINKED + 1))
    return 0
  fi

  if [[ -e "$link_path" ]]; then
    echo "ERROR: $link_path 已存在且為非 symlink 實體路徑，為避免誤刪已中止；請手動檢查後再執行。" >&2
    exit 1
  fi

  if [[ "$MODE" == "dry-run" ]]; then
    echo "  [would link] $link_path -> $expected_target"
  else
    mkdir -p "$(dirname "$link_path")"
    ln -s "$expected_target" "$link_path"
    echo "  [linked] $link_path -> $expected_target"
  fi
  COUNT_LINKED=$((COUNT_LINKED + 1))
}

# 自動合成 shared-hub.md（確定性輸出，不含浮動時間戳以確保冪等）
TMP_SHARED_HUB="$(mktemp "${TMPDIR:-/tmp}/shared-hub.XXXXXX")"
trap 'rm -f "$TMP_SHARED_HUB"' EXIT

{
  cat <<'EOF'
# 共享效率中樞快照（shared-hub）

> 本檔案由 `scripts/sync-hub.sh` 自動從 `On9bot-1229/memory-rules-hub`（`GOALS.md`、`RULES.md`、`MEMORY.md`）合成同步。
> 請勿直接編輯本檔；如需調整請回 `On9bot-1229/memory-rules-hub` 提交 PR 後執行 `./scripts/sync-hub.sh --apply`。

---

EOF
  cat "$REPO_ROOT/GOALS.md"
  printf '\n---\n\n'
  cat "$REPO_ROOT/RULES.md"
  printf '\n---\n\n'
  cat "$REPO_ROOT/MEMORY.md"
} > "$TMP_SHARED_HUB"

echo "=== memory-rules-hub 同步工具（模式：${MODE}） ==="
echo "來源倉庫：${REPO_ROOT}"
echo "Antigravity 目錄：${HOME_DIR}/.agents/skills（symlink：${HOME_DIR}/.gemini/config/skills）"
echo "Orca bots 目錄：${ORCA_BOTS_DIR}"
if [[ "$EXPLICIT_MODE" -eq 0 ]]; then
  echo "提示：未指定模式參數，預設以 --dry-run 預覽；如需實際寫入請加上 --apply。"
fi
echo ""

echo "[1/2] 同步至本機 Antigravity 全域技能目錄"
for skill in "${SKILLS[@]}"; do
  sync_file \
    "$REPO_ROOT/skills/$skill/SKILL.md" \
    "$HOME_DIR/.agents/skills/$skill/SKILL.md"
  ensure_symlink \
    "$HOME_DIR/.gemini/config/skills/$skill" \
    "../../../.agents/skills/$skill"
done
echo ""

echo "[2/2] 同步至 Orca ai group 五位專員（嚴格白名單與系統檔保護）"
for bot in "${ORCA_ALLOWLIST[@]}"; do
  bot_dir="$ORCA_BOTS_DIR/$bot"
  if [[ ! -d "$bot_dir" ]]; then
    echo "  [skip] $bot_dir 不存在，安全跳過"
    COUNT_SKIPPED=$((COUNT_SKIPPED + 1))
    continue
  fi

  echo "  -> 專員：$bot"
  for skill in "${SKILLS[@]}"; do
    rel="skills/$skill/SKILL.md"
    assert_allowed_orca_target "$bot" "$rel"
    sync_file "$REPO_ROOT/$rel" "$bot_dir/$rel"
  done

  rel="memory/shared-hub.md"
  assert_allowed_orca_target "$bot" "$rel"
  sync_file "$TMP_SHARED_HUB" "$bot_dir/$rel"
done
echo ""

echo "=== 同步摘要（模式：${MODE}） ==="
echo "created=$COUNT_CREATED updated=$COUNT_UPDATED linked=$COUNT_LINKED unchanged=$COUNT_UNCHANGED skipped=$COUNT_SKIPPED"
if [[ "$MODE" == "dry-run" ]]; then
  echo "Dry-run 完成，未寫入任何檔案；請加上 --apply 執行實際同步。"
fi
