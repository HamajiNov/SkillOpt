# PRD Initial Codex Plugin

## Goal

Add a Codex plugin that prepares product requirements before SPEC management.

The workflow must:

- create or reuse `PRD-[product-name].md` as a source PM draft
- normalize product requirements into canonical root `PRD.md`
- optionally use `phuryn/pm-skills` for upstream PRD drafting
- fall back to local templates when upstream PM skills are unavailable
- avoid creating `SPEC.md`, because engineering control belongs to `Spec Initial`

## Package

```text
plugins/codex/plugins/prd-initial/
plugins/codex/skills/prd-initial/
plugins/codex/skills/prd-normalize/
plugins/codex/skills/prd-red-team/
plugins/codex/scripts/install-prd-workflow.sh
plugins/codex/scripts/validate-prd-workflow.sh
```

## pm-skills Dependency Strategy

`phuryn/pm-skills` is treated as an optional-but-installed dependency.

The installer attempts, in order:

1. `codex plugin marketplace add phuryn/pm-skills`
2. `codex plugin add pm-execution@pm-skills` when the local Codex CLI supports it
3. fallback clone of `https://github.com/phuryn/pm-skills.git`
4. fallback copy of PRD-relevant `pm-execution` skills into `~/.codex/skills`

The dependency does not block `prd-initial` installation because `prd-initial` includes canonical fallback templates.

## Handoff

`PRD.md` is the handoff artifact for `Spec Initial`.

`Spec Initial` later owns:

- `AGENTS.md`
- `SPEC.md`
- sub SPEC files
- `docs/versions/`
- engineering architecture
- implementation planning
- version-level tests and acceptance records
