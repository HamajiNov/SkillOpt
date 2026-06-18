# PRD Initial Codex Plugin

This package contains the PRD workflow for Codex:

- `prd-initial`: creates or refreshes a canonical root `PRD.md` from product context, PM drafts, and optional `phuryn/pm-skills` output.
- `prd-normalize`: converts `PRD-[product-name].md`, briefs, meeting notes, or other product drafts into the canonical `PRD.md` structure.
- `prd-red-team`: stress-tests `PRD.md` before `Spec Initial` turns it into engineering control docs.

The plugin owns the product requirements layer. It does not create `SPEC.md`; that handoff belongs to `Spec Initial` after the canonical PRD exists.

## Install from a Clone

From the repository root:

```bash
bash plugins/codex/scripts/install-prd-workflow.sh
```

The installer:

1. Copies the plugin package to `~/plugins/prd-initial`.
2. Registers it in `~/.agents/plugins/marketplace.json`.
3. Installs `prd-initial`, `prd-normalize`, and `prd-red-team` as direct Codex skills in `~/.codex/skills` for clients that do not expose plugin activation through the CLI.

Open a new Codex thread after installation so the refreshed skills are loaded.

## pm-skills Dependency

`prd-initial` can use `phuryn/pm-skills` when it is installed in the current Codex environment, but it does not depend on slash commands.

The installer attempts to set up the dependency:

1. Register `phuryn/pm-skills` with `codex plugin marketplace add`.
2. Install `pm-execution@pm-skills` if the local Codex CLI supports `codex plugin add`.
3. Otherwise clone `phuryn/pm-skills` and copy PRD-relevant `pm-execution` skills into `~/.codex/skills`.

Set `PRD_INITIAL_SKIP_PM_SKILLS=1` to skip this upstream dependency step.

## Validate

```bash
bash plugins/codex/scripts/validate-prd-workflow.sh
```
