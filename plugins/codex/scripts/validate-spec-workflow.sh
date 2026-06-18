#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"

python3 - "$REPO_ROOT" <<'PY'
import json
import re
import sys
from pathlib import Path

root = Path(sys.argv[1])
plugin = root / "plugins/codex/plugins/spec-initial"
standalone_skill = root / "plugins/codex/skills/spec-driven-dev/SKILL.md"
plugin_spec_driven = plugin / "skills/spec-driven-dev/SKILL.md"
plugin_spec_initial = plugin / "skills/spec-initial/SKILL.md"
templates = plugin / "templates/sub-spec-templates.md"
manifest_path = plugin / ".codex-plugin/plugin.json"

required = [
    manifest_path,
    plugin_spec_initial,
    plugin_spec_driven,
    standalone_skill,
    templates,
    root / "plugins/codex/scripts/install-spec-workflow.sh",
]

missing = [str(path.relative_to(root)) for path in required if not path.is_file()]
if missing:
    raise SystemExit("missing required files: " + ", ".join(missing))

manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
if manifest.get("name") != "spec-initial":
    raise SystemExit("plugin manifest name must be spec-initial")
if manifest.get("skills") != "./skills/":
    raise SystemExit("plugin manifest must expose ./skills/")
if not re.match(r"^\d+\.\d+\.\d+(?:[-+][0-9A-Za-z.-]+)?$", manifest.get("version", "")):
    raise SystemExit("plugin manifest version is not semver-like")

def read_frontmatter(path: Path) -> dict[str, str]:
    text = path.read_text(encoding="utf-8")
    if not text.startswith("---\n"):
        raise SystemExit(f"{path.relative_to(root)} missing YAML frontmatter")
    end = text.find("\n---\n", 4)
    if end == -1:
        raise SystemExit(f"{path.relative_to(root)} has unterminated frontmatter")
    data = {}
    for line in text[4:end].splitlines():
        if not line.strip() or ":" not in line:
            continue
        key, value = line.split(":", 1)
        data[key.strip()] = value.strip().strip('"')
    return data

for path, expected_name in [
    (plugin_spec_initial, "spec-initial"),
    (plugin_spec_driven, "spec-driven-dev"),
    (standalone_skill, "spec-driven-dev"),
]:
    frontmatter = read_frontmatter(path)
    if frontmatter.get("name") != expected_name:
        raise SystemExit(f"{path.relative_to(root)} name must be {expected_name}")
    if not frontmatter.get("description", "").startswith("Use when"):
        raise SystemExit(f"{path.relative_to(root)} description must start with Use when")

if plugin_spec_driven.read_text(encoding="utf-8") != standalone_skill.read_text(encoding="utf-8"):
    raise SystemExit("plugin and standalone spec-driven-dev skills differ")

template_text = templates.read_text(encoding="utf-8")
for needle in [
    "Development Constraints",
    "Version Records",
    "SPEC-APP.md",
    "SPEC-SERVICE.md",
    "SPEC-LIB.md",
    "SPEC-DESIGN.md",
    "SPEC-OPS.md",
]:
    if needle not in template_text:
        raise SystemExit(f"sub SPEC template missing {needle}")

for forbidden in [
    "## 9. Tests and Acceptance",
    "## 10. Tests and Acceptance",
    "## 7. Tests and Acceptance",
]:
    if forbidden in template_text:
        raise SystemExit(f"sub SPEC template still contains {forbidden}")

spec_initial_text = plugin_spec_initial.read_text(encoding="utf-8")
if "docs/versions/<product-version>.md" not in spec_initial_text:
    raise SystemExit("spec-initial must use product-version docs")

spec_driven_text = plugin_spec_driven.read_text(encoding="utf-8")
for needle in [
    "Development Constraints Protocol",
    "Product Version Document",
    "Do not use this skill to invent the initial SPEC system",
    "Sub SPEC files may update only long-term engineering rules",
]:
    if needle not in spec_driven_text:
        raise SystemExit(f"spec-driven-dev missing {needle}")

print("spec workflow validation passed")
PY
