# Spec Initial Codex Plugin Delivery Record

Date: 2026-06-18

## Goal

Package the SPEC workflow as a Codex-distributable plugin, include the `spec-driven-dev` execution skill in the repository, provide automated installation for other machines, and complete local acceptance checks.

## Delivered Artifacts

| Artifact | Path | Purpose |
|---|---|---|
| Spec Initial plugin package | `plugins/codex/plugins/spec-initial/` | Bundles `spec-initial`, `spec-driven-dev`, and sub SPEC templates |
| Spec Initial skill | `plugins/codex/plugins/spec-initial/skills/spec-initial/SKILL.md` | Initializes `AGENTS.md`, root `SPEC.md`, sub SPECs, and product version docs |
| SPEC execution skill | `plugins/codex/plugins/spec-initial/skills/spec-driven-dev/SKILL.md` | Executes feature/version/refactor work against existing SPECs |
| Standalone SPEC execution skill | `plugins/codex/skills/spec-driven-dev/SKILL.md` | Direct Codex skill fallback for clients without plugin activation |
| Installer | `plugins/codex/scripts/install-spec-workflow.sh` | Installs plugin, marketplace entry, and fallback skills |
| Validator | `plugins/codex/scripts/validate-spec-workflow.sh` | Validates package shape, skill frontmatter, template rules, and skill sync |
| CI gate | `.github/workflows/spec-workflow.yml` | Runs validation on plugin and skill changes |

## Acceptance Criteria

| Case | Expected result | Evidence |
|---|---|---|
| Plugin package is valid | Official plugin validator accepts the package | `validate_plugin.py plugins/codex/plugins/spec-initial` passed |
| Skills are valid | Skill validator accepts `spec-initial` and `spec-driven-dev` | `quick_validate.py` passed for plugin and standalone skills |
| Sub SPEC templates match agreed rules | Templates contain `Development Constraints` and `Version Records`, and do not contain concrete test case sections | `validate-spec-workflow.sh` passed |
| `spec-driven-dev` is included in the repository | Plugin copy and standalone fallback copy are present and identical | `validate-spec-workflow.sh` passed |
| Automated install works locally | Installer copies plugin, updates marketplace, and installs fallback skills | `install-spec-workflow.sh` completed successfully |
| Installed artifacts match repository | Installed fallback skills match repository files | `cmp` checks passed |
| GitHub CI can verify future changes | Workflow exists for plugin-related paths | `.github/workflows/spec-workflow.yml` added |

## Local Verification Commands

```bash
bash plugins/codex/scripts/validate-spec-workflow.sh
bash -n plugins/codex/scripts/install-spec-workflow.sh
bash -n plugins/codex/scripts/validate-spec-workflow.sh
bash plugins/codex/scripts/install-spec-workflow.sh
```

Additional local validation used the Codex plugin and skill validators available on this machine:

```bash
validate_plugin.py plugins/codex/plugins/spec-initial
quick_validate.py plugins/codex/plugins/spec-initial/skills/spec-initial
quick_validate.py plugins/codex/plugins/spec-initial/skills/spec-driven-dev
quick_validate.py plugins/codex/skills/spec-driven-dev
```

## Deployment Notes

On another machine:

```bash
git clone https://github.com/HamajiNov/SkillOpt.git
cd SkillOpt
bash plugins/codex/scripts/install-spec-workflow.sh
```

After installation, open a new Codex thread so the refreshed skills are loaded.
