#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
PLUGIN_NAME="prd-initial"
PLUGIN_SRC="$REPO_ROOT/plugins/codex/plugins/$PLUGIN_NAME"
PLUGIN_DST="${PRD_INITIAL_PLUGIN_DIR:-$HOME/plugins/$PLUGIN_NAME}"
MARKETPLACE_PATH="${PRD_INITIAL_MARKETPLACE_PATH:-$HOME/.agents/plugins/marketplace.json}"
CODEX_SKILLS_DIR="${CODEX_SKILLS_DIR:-$HOME/.codex/skills}"
PM_SKILLS_CACHE="${PRD_INITIAL_PM_SKILLS_CACHE:-$HOME/.cache/skillopt/prd-initial/pm-skills}"

if [[ ! -d "$PLUGIN_SRC/.codex-plugin" ]]; then
  echo "[prd-workflow] missing plugin source: $PLUGIN_SRC" >&2
  exit 1
fi

install_dir() {
  local src="$1"
  local dst="$2"
  local tmp="${dst}.tmp.$$"
  rm -rf "$tmp"
  mkdir -p "$(dirname "$dst")"
  cp -R "$src" "$tmp"
  rm -rf "$dst"
  mv "$tmp" "$dst"
}

install_skill_file() {
  local name="$1"
  local src="$2"
  local dst="$CODEX_SKILLS_DIR/$name"
  mkdir -p "$dst"
  cp "$src" "$dst/SKILL.md"
  echo "[prd-workflow] skill $name -> $dst/SKILL.md"
}

register_marketplace_entry() {
  python3 - "$MARKETPLACE_PATH" "$PLUGIN_NAME" <<'PY'
import json
import sys
from pathlib import Path

marketplace_path = Path(sys.argv[1]).expanduser()
plugin_name = sys.argv[2]
entry = {
    "name": plugin_name,
    "source": {
        "source": "local",
        "path": f"./plugins/{plugin_name}",
    },
    "policy": {
        "installation": "AVAILABLE",
        "authentication": "ON_INSTALL",
    },
    "category": "Productivity",
}

if marketplace_path.exists():
    payload = json.loads(marketplace_path.read_text(encoding="utf-8"))
else:
    payload = {
        "name": "personal",
        "interface": {
            "displayName": "Personal",
        },
        "plugins": [],
    }

if not isinstance(payload, dict):
    raise SystemExit(f"{marketplace_path} must contain a JSON object")

payload.setdefault("name", "personal")
payload.setdefault("interface", {"displayName": "Personal"})
plugins = payload.setdefault("plugins", [])
if not isinstance(plugins, list):
    raise SystemExit(f"{marketplace_path} field 'plugins' must be an array")

plugins[:] = [item for item in plugins if not (isinstance(item, dict) and item.get("name") == plugin_name)]
plugins.append(entry)

marketplace_path.parent.mkdir(parents=True, exist_ok=True)
marketplace_path.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")
print(f"[prd-workflow] marketplace -> {marketplace_path}")
PY
}

print_codex_links() {
  python3 - "$MARKETPLACE_PATH" "$PLUGIN_NAME" <<'PY'
import sys
from pathlib import Path
from urllib.parse import quote

marketplace_path = str(Path(sys.argv[1]).expanduser())
plugin_name = sys.argv[2]
encoded = quote(marketplace_path, safe="")
print("[prd-workflow] Codex app links:")
print(f"  View  codex://plugins/{plugin_name}?marketplacePath={encoded}")
print(f"  Share codex://plugins/{plugin_name}?marketplacePath={encoded}&mode=share")
PY
}

install_pm_skill_from_cache() {
  local skill_name="$1"
  local src="$PM_SKILLS_CACHE/pm-execution/skills/$skill_name"
  local dst="$CODEX_SKILLS_DIR/$skill_name"

  if [[ ! -d "$src" ]]; then
    echo "[prd-workflow] pm-skills missing optional skill: $skill_name"
    return 0
  fi
  if [[ -e "$dst" ]]; then
    echo "[prd-workflow] existing skill $skill_name left unchanged: $dst"
    return 0
  fi

  cp -R "$src" "$dst"
  echo "[prd-workflow] pm-skills fallback skill $skill_name -> $dst"
}

install_pm_skills_dependency() {
  if [[ "${PRD_INITIAL_SKIP_PM_SKILLS:-0}" == "1" ]]; then
    echo "[prd-workflow] skipped phuryn/pm-skills because PRD_INITIAL_SKIP_PM_SKILLS=1"
    return 0
  fi

  echo "[prd-workflow] installing optional dependency: phuryn/pm-skills"

  if command -v codex >/dev/null 2>&1; then
    if codex plugin marketplace add phuryn/pm-skills >/dev/null 2>&1; then
      echo "[prd-workflow] registered pm-skills marketplace through codex"
    else
      echo "[prd-workflow] warning: could not register pm-skills marketplace through codex" >&2
    fi

    if codex plugin add --help >/dev/null 2>&1; then
      if codex plugin add pm-execution@pm-skills >/dev/null 2>&1; then
        echo "[prd-workflow] installed pm-execution@pm-skills through codex"
        return 0
      fi
      echo "[prd-workflow] warning: codex plugin add exists but pm-execution install failed; trying skill fallback" >&2
    else
      echo "[prd-workflow] codex plugin add is unavailable; using skill fallback"
    fi
  else
    echo "[prd-workflow] codex CLI unavailable; using skill fallback"
  fi

  if ! command -v git >/dev/null 2>&1; then
    echo "[prd-workflow] warning: git unavailable; cannot install pm-skills fallback" >&2
    return 0
  fi

  if [[ -d "$PM_SKILLS_CACHE/.git" ]]; then
    git -C "$PM_SKILLS_CACHE" pull --ff-only >/dev/null 2>&1 || {
      echo "[prd-workflow] warning: could not update pm-skills cache; using existing cache" >&2
    }
  else
    rm -rf "$PM_SKILLS_CACHE"
    mkdir -p "$(dirname "$PM_SKILLS_CACHE")"
    git clone --depth 1 https://github.com/phuryn/pm-skills.git "$PM_SKILLS_CACHE" >/dev/null 2>&1 || {
      echo "[prd-workflow] warning: could not clone phuryn/pm-skills fallback" >&2
      return 0
    }
  fi

  install_pm_skill_from_cache "create-prd"
  install_pm_skill_from_cache "user-stories"
  install_pm_skill_from_cache "test-scenarios"
}

echo "[prd-workflow] repo: $REPO_ROOT"
install_dir "$PLUGIN_SRC" "$PLUGIN_DST"
echo "[prd-workflow] plugin -> $PLUGIN_DST"

install_skill_file "prd-initial" "$PLUGIN_SRC/skills/prd-initial/SKILL.md"
install_skill_file "prd-normalize" "$PLUGIN_SRC/skills/prd-normalize/SKILL.md"
install_skill_file "prd-red-team" "$PLUGIN_SRC/skills/prd-red-team/SKILL.md"

register_marketplace_entry
install_pm_skills_dependency
print_codex_links

cat <<EOF
[prd-workflow] done.

Open a new Codex thread after installing so the refreshed skills are loaded.
If your Codex build exposes plugin installation through the app, open the View link above.
EOF
