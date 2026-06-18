#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"

python3 - "$REPO_ROOT" <<'PY'
import json
import re
import sys
from pathlib import Path

root = Path(sys.argv[1])
plugin = root / "plugins/codex/plugins/prd-initial"
standalone = root / "plugins/codex/skills"

manifest_path = plugin / ".codex-plugin/plugin.json"
plugin_readme = plugin / "README.md"
plugin_skills = {
    "prd-initial": plugin / "skills/prd-initial/SKILL.md",
    "prd-normalize": plugin / "skills/prd-normalize/SKILL.md",
    "prd-red-team": plugin / "skills/prd-red-team/SKILL.md",
}
standalone_skills = {
    name: standalone / f"{name}/SKILL.md"
    for name in plugin_skills
}
templates = {
    "prd-template": plugin / "templates/prd-template.md",
    "prd-draft-template": plugin / "templates/prd-draft-template.md",
    "prd-normalization-map": plugin / "templates/prd-normalization-map.md",
    "prd-red-team-template": plugin / "templates/prd-red-team-template.md",
}

required = [
    manifest_path,
    plugin_readme,
    *plugin_skills.values(),
    *standalone_skills.values(),
    *templates.values(),
    root / "plugins/codex/scripts/install-prd-workflow.sh",
    root / ".github/workflows/prd-workflow.yml",
    root / "docs/superpowers/specs/2026-06-18-prd-initial-codex-plugin.md",
]

missing = [str(path.relative_to(root)) for path in required if not path.is_file()]
if missing:
    raise SystemExit("missing required files: " + ", ".join(missing))

manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
if manifest.get("name") != "prd-initial":
    raise SystemExit("plugin manifest name must be prd-initial")
if manifest.get("skills") != "./skills/":
    raise SystemExit("plugin manifest must expose ./skills/")
if not re.match(r"^\d+\.\d+\.\d+(?:[-+][0-9A-Za-z.-]+)?$", manifest.get("version", "")):
    raise SystemExit("plugin manifest version is not semver-like")

interface = manifest.get("interface", {})
if interface.get("displayName") != "PRD Initial":
    raise SystemExit("plugin displayName must be PRD Initial")
capabilities = " ".join(interface.get("capabilities", []))
if "Product requirements" not in capabilities:
    raise SystemExit("plugin capabilities must include Product requirements")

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

for name, path in plugin_skills.items():
    frontmatter = read_frontmatter(path)
    if frontmatter.get("name") != name:
        raise SystemExit(f"{path.relative_to(root)} name must be {name}")
    if not frontmatter.get("description", "").startswith("Use when"):
        raise SystemExit(f"{path.relative_to(root)} description must start with Use when")

for name, path in standalone_skills.items():
    frontmatter = read_frontmatter(path)
    if frontmatter.get("name") != name:
        raise SystemExit(f"{path.relative_to(root)} name must be {name}")
    if path.read_text(encoding="utf-8") != plugin_skills[name].read_text(encoding="utf-8"):
        raise SystemExit(f"plugin and standalone {name} skills differ")

prd_initial_text = plugin_skills["prd-initial"].read_text(encoding="utf-8")
for needle in [
    "PRD-[product-name].md",
    "PRD.md",
    "Spec Initial",
    "pm-skills",
    "Do not create SPEC.md",
    "No Fixed Questionnaire",
]:
    if needle not in prd_initial_text:
        raise SystemExit(f"prd-initial missing {needle}")

normalize_text = plugin_skills["prd-normalize"].read_text(encoding="utf-8")
for needle in [
    "canonical PRD.md",
    "preserve traceability",
    "Do not invent",
    "Source Documents",
]:
    if needle not in normalize_text:
        raise SystemExit(f"prd-normalize missing {needle}")

red_team_text = plugin_skills["prd-red-team"].read_text(encoding="utf-8")
for needle in [
    "load-bearing assumptions",
    "cheapest validation",
    "kill criteria",
    "PRD.md",
]:
    if needle not in red_team_text:
        raise SystemExit(f"prd-red-team missing {needle}")

template_text = "\n".join(path.read_text(encoding="utf-8") for path in templates.values())
for needle in [
    "Product Summary",
    "Goals and Success Metrics",
    "Functional Requirements",
    "Acceptance Criteria",
    "Open Questions",
    "PRD-[product-name].md",
]:
    if needle not in template_text:
        raise SystemExit(f"templates missing {needle}")

readme_text = (root / "plugins/codex/README.md").read_text(encoding="utf-8")
if "install-prd-workflow.sh" not in readme_text:
    raise SystemExit("plugins/codex/README.md must document PRD Initial installation")

print("prd workflow validation passed")
PY
