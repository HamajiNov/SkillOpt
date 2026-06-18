# SkillOpt Codex integrations

This directory contains Codex integrations shipped with SkillOpt:

- `SkillOpt-Sleep`: a nightly skill improvement loop.
- `PRD Initial`: a PRD initialization plugin that creates canonical `PRD.md`
  before SPEC management.
- `Spec Initial`: a SPEC workflow plugin with `spec-initial` and `spec-driven-dev`.

## SkillOpt-Sleep

Give your **Codex** agent a nightly **sleep cycle**: it reviews past sessions
offline, replays your recurring tasks on your own Codex budget, and consolidates
what it learns into validated memory + skills behind a held-out gate. Same engine
as the Claude Code plugin (`skillopt_sleep`), wrapped for Codex.

> **Verified on Codex:** on the public
> [gbrain-evals](https://github.com/garrytan/gbrain-evals) `skillopt-v1`
> benchmark, a deliberately deficient skill goes **0.00 → 1.00** on a held-out
> set with the Codex backend (incl. the tool-use seed via a real tool loop).
> See [the SkillOpt-Sleep guide section](https://microsoft.github.io/SkillOpt/docs/guideline.html#sleep).

## What Codex supports (and what we use)

Codex (`@openai/codex`) extends via **`AGENTS.md`** instructions, **skills** at
`~/.agents/skills/<name>/SKILL.md`, user-level Codex skills, and plugins that
can distribute skills through a local marketplace.
Custom prompts are deprecated in Codex, so this integration is skill-first: the
installed `skillopt-sleep` skill contains the launch commands and operating
rules. The shared runner remains a plain shell entrypoint that the skill calls.
The SPEC workflow also ships a plugin package plus direct fallback skills for
Codex builds that expose marketplace management but not plugin activation.

## Install

```bash
git clone <repo-url> SkillOpt-Sleep
cd SkillOpt-Sleep
bash plugins/codex/install.sh          # installs the skill
export SKILLOPT_SLEEP_REPO="$(pwd)"    # so the runner is found from anywhere
```

If a previous install created `~/.codex/prompts/sleep.md`, the installer moves
that deprecated prompt aside with a `.skillopt-legacy*.bak` suffix.

Requires Python ≥ 3.10 and the `codex` CLI on PATH.

## Use

Mention `$skillopt-sleep` where Codex supports explicit skill mentions, or ask
Codex in natural language:

```text
Use the skillopt-sleep skill to run status for this project.
Use the skillopt-sleep skill to run a dry-run for this project.
Use the skillopt-sleep skill to run the full cycle for this project with the Codex backend.
Use the skillopt-sleep skill to adopt the latest staged proposal.
```

Or call the engine directly:

```bash
python -m skillopt_sleep dry-run --project "$(pwd)" --source codex --backend mock
python -m skillopt_sleep run --project "$(pwd)" --source codex --backend codex
```

`--source codex` reads Codex Desktop archived sessions from
`~/.codex/archived_sessions`. Use `--codex-home /path/to/.codex` to point at a
different Codex home, or `--source auto` to try Codex archives first and fall
back to Claude Code transcripts. Default backend is `mock` (no API spend).
`--backend codex` uses your Codex budget for real improvement. All the
controllable knobs (`--gate on|off`, `--rollouts-k`, `--budget-tokens`,
`--preferences`, optimizer/target split) work identically — see
[the SkillOpt-Sleep guide section](https://microsoft.github.io/SkillOpt/docs/guideline.html#sleep).

## Spec Initial

`Spec Initial` is a Codex plugin for SPEC-managed software development. It
bundles two skills:

- `spec-initial`: initializes the SPEC system from `AGENTS.md`, `PRD.md`,
  existing docs, and repository structure.
- `spec-driven-dev`: executes feature, bugfix, refactor, product-version,
  acceptance, release, and rollback work after the SPEC system exists.

Install from a clone:

```bash
git clone https://github.com/HamajiNov/SkillOpt.git SkillOpt
cd SkillOpt
bash plugins/codex/scripts/install-spec-workflow.sh
```

The installer:

1. Copies the plugin package to `~/plugins/spec-initial`.
2. Registers it in `~/.agents/plugins/marketplace.json`.
3. Installs direct fallback skills to `~/.codex/skills/spec-initial` and
   `~/.codex/skills/spec-driven-dev`, so the workflow is usable even when the
   local `codex` CLI exposes marketplace management but not plugin activation.

Open a new Codex thread after installation so the refreshed skills are loaded.

Validate the package:

```bash
bash plugins/codex/scripts/validate-spec-workflow.sh
```

Primary files:

- [`plugins/spec-initial`](./plugins/spec-initial/)
- [`skills/spec-driven-dev/SKILL.md`](./skills/spec-driven-dev/SKILL.md)
- [`scripts/install-spec-workflow.sh`](./scripts/install-spec-workflow.sh)
- [`scripts/validate-spec-workflow.sh`](./scripts/validate-spec-workflow.sh)

## PRD Initial

`PRD Initial` is a Codex plugin for product requirements before SPEC-managed
engineering work. It bundles three skills:

- `prd-initial`: creates or refreshes canonical root `PRD.md`.
- `prd-normalize`: converts `PRD-[product-name].md`, briefs, meeting notes, or
  PM drafts into canonical `PRD.md`.
- `prd-red-team`: stress-tests `PRD.md` before `Spec Initial` handoff.

Install from a clone:

```bash
git clone https://github.com/HamajiNov/SkillOpt.git SkillOpt
cd SkillOpt
bash plugins/codex/scripts/install-prd-workflow.sh
```

The installer:

1. Copies the plugin package to `~/plugins/prd-initial`.
2. Registers it in `~/.agents/plugins/marketplace.json`.
3. Installs direct fallback skills to `~/.codex/skills/prd-initial`,
   `~/.codex/skills/prd-normalize`, and `~/.codex/skills/prd-red-team`.
4. Attempts to install the upstream `phuryn/pm-skills` dependency:
   - first by registering the Codex marketplace;
   - then by installing `pm-execution@pm-skills` if the local Codex CLI supports
     `codex plugin add`;
   - otherwise by cloning `phuryn/pm-skills` and copying PRD-relevant
     `pm-execution` skills into `~/.codex/skills`.

Set `PRD_INITIAL_SKIP_PM_SKILLS=1` to skip the upstream dependency attempt.

Validate the package:

```bash
bash plugins/codex/scripts/validate-prd-workflow.sh
```

Primary files:

- [`plugins/prd-initial`](./plugins/prd-initial/)
- [`skills/prd-initial/SKILL.md`](./skills/prd-initial/SKILL.md)
- [`skills/prd-normalize/SKILL.md`](./skills/prd-normalize/SKILL.md)
- [`skills/prd-red-team/SKILL.md`](./skills/prd-red-team/SKILL.md)
- [`scripts/install-prd-workflow.sh`](./scripts/install-prd-workflow.sh)
- [`scripts/validate-prd-workflow.sh`](./scripts/validate-prd-workflow.sh)

## Notes / status

- Codex's `exec` runs shell, so the real-tool-loop replay (e.g. the
  `tool_called: search` benchmark seed) works natively.
- This integration no longer installs a `.codex/prompts` slash command. Skills
  are the reusable Codex workflow surface; mention `skillopt-sleep` explicitly
  or ask for a sleep/dream/offline self-improvement run and Codex can load the
  skill.
- The current `codex` CLI can manage plugin marketplaces on this machine, but it
  does not expose `codex plugin add`. The SPEC installer therefore registers the
  personal marketplace and also installs direct fallback skills. The PRD
  installer additionally clones `phuryn/pm-skills` and copies PRD-relevant
  fallback skills when native plugin installation is unavailable.
