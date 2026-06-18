#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
PLUGIN_NAME="spec-initial"
PLUGIN_SRC="$REPO_ROOT/plugins/codex/plugins/$PLUGIN_NAME"
PLUGIN_DST="${SPEC_INITIAL_PLUGIN_DIR:-$HOME/plugins/$PLUGIN_NAME}"
MARKETPLACE_PATH="${SPEC_INITIAL_MARKETPLACE_PATH:-$HOME/.agents/plugins/marketplace.json}"
CODEX_SKILLS_DIR="${CODEX_SKILLS_DIR:-$HOME/.codex/skills}"

if [[ ! -d "$PLUGIN_SRC/.codex-plugin" ]]; then
  echo "[spec-workflow] missing plugin source: $PLUGIN_SRC" >&2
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

install_skill() {
  local name="$1"
  local src="$2"
  local dst="$CODEX_SKILLS_DIR/$name"
  mkdir -p "$dst"
  cp "$src" "$dst/SKILL.md"
  echo "[spec-workflow] skill $name -> $dst/SKILL.md"
}

echo "[spec-workflow] repo: $REPO_ROOT"
install_dir "$PLUGIN_SRC" "$PLUGIN_DST"
echo "[spec-workflow] plugin -> $PLUGIN_DST"

install_skill "spec-initial" "$PLUGIN_SRC/skills/spec-initial/SKILL.md"
install_skill "spec-driven-dev" "$PLUGIN_SRC/skills/spec-driven-dev/SKILL.md"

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
print(f"[spec-workflow] marketplace -> {marketplace_path}")
PY

python3 - "$MARKETPLACE_PATH" "$PLUGIN_NAME" <<'PY'
import sys
from pathlib import Path
from urllib.parse import quote

marketplace_path = str(Path(sys.argv[1]).expanduser())
plugin_name = sys.argv[2]
encoded = quote(marketplace_path, safe="")
print("[spec-workflow] Codex app links:")
print(f"  View  codex://plugins/{plugin_name}?marketplacePath={encoded}")
print(f"  Share codex://plugins/{plugin_name}?marketplacePath={encoded}&mode=share")
PY

cat <<EOF
[spec-workflow] done.

Open a new Codex thread after installing so the refreshed skills are loaded.
If your Codex build exposes plugin installation through the app, open the View link above.
EOF
