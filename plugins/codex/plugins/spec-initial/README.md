# Spec Initial Codex Plugin

This package contains the SPEC workflow for Codex:

- `spec-initial`: initializes SPEC-managed projects from `AGENTS.md`, `PRD.md`, existing docs, and repository structure.
- `spec-driven-dev`: executes feature, version, refactor, acceptance, release, and rollback work after the SPEC system exists.

The plugin owns the workflow. Technical implementation still belongs to the relevant platform skill, such as `ios-lx-dev`, `android-lx-dev`, web framework skills, backend project rules, Figma skills, or repository `AGENTS.md` instructions.

## Install from a Clone

From the repository root:

```bash
bash plugins/codex/scripts/install-spec-workflow.sh
```

The installer:

1. Copies the plugin package to `~/plugins/spec-initial`.
2. Registers it in `~/.agents/plugins/marketplace.json`.
3. Installs `spec-initial` and `spec-driven-dev` as direct Codex skills in `~/.codex/skills` for clients that do not expose plugin activation through the CLI.

Open a new Codex thread after installation so the refreshed skills are loaded.

## Validate

```bash
bash plugins/codex/scripts/validate-spec-workflow.sh
```
