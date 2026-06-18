---
name: prd-initial
description: Use when the user asks for PRD Initial, initializing PRD.md, creating a product requirements document from product ideas, briefs, research, or pm-skills output, preparing requirements before Spec Initial, or converting PRD-[product-name].md into the canonical PRD.md.
---

# PRD Initial

This skill initializes or refreshes the product requirements layer for a project. It creates a product-facing source of truth first, then hands engineering control to `Spec Initial`.

Canonical project sequence:

```text
PRD.md
AGENTS.md
SPEC.md
docs/versions/
```

Canonical PRD artifacts:

```text
PRD-[product-name].md  # source draft or upstream PM artifact
PRD.md                 # canonical product requirements source for Spec Initial
```

## Responsibilities

Use this skill to create or normalize `PRD.md`.

The PRD owns product intent:

- product background and problem statement
- target users and roles
- goals, success metrics, and measurable outcomes
- core user scenarios and business flows
- in-scope and out-of-scope boundaries
- functional and nonfunctional requirements
- business rules, permissions, compliance, and data assumptions
- UX, research, analytics, and design references
- dependencies, risks, release phasing, and open questions
- acceptance criteria at the product level

Do not create SPEC.md with this skill. Do not create engineering unit matrices, sub SPEC files, module boundaries, code architecture rules, or version implementation records here. After `PRD.md` exists, use `Spec Initial` to create `AGENTS.md`, `SPEC.md`, and `docs/versions/` when the project requires SPEC management.

## Required Read Order

Before asking questions or creating files:

1. Read existing `PRD.md` if present.
2. Read `PRD-*.md`, product briefs, research notes, design briefs, meeting notes, roadmap docs, issue descriptions, and user-provided product context.
3. Read `AGENTS.md` if present, only to learn repository workflow rules and whether later `Spec Initial` handoff is required.
4. Read README, visible planning docs, and project metadata only when they provide product context.
5. Build a product gap matrix before asking the user anything.

For old products, read enough existing docs and repository naming to infer product name and domain language. Do not perform broad code architecture analysis unless the user explicitly asks; engineering structure belongs to `Spec Initial`.

## No Fixed Questionnaire

Never ask a fixed list of initialization questions.

First infer what is already answered by existing PRD drafts, user notes, research, tickets, design docs, AGENTS rules, and repository naming. Then build a gap matrix:

```text
Area | Known facts | Inferred direction | Missing information | Blocking?
```

Ask only for missing information marked blocking. Keep the first question batch small and product-decision oriented.

Typical blocking gaps:

- product name cannot be inferred
- target user or buyer is unknown
- product problem or desired outcome is unknown
- scope is too ambiguous to separate in-scope from out-of-scope
- acceptance criteria cannot be derived from any source
- regulatory, data, payment, security, or marketplace constraints may materially change the product

## pm-skills Integration

This workflow can cooperate with `phuryn/pm-skills`, but it must not depend on Codex slash commands.

When a PRD draft does not already exist:

1. Check whether a PM skill such as `pm-execution:create-prd`, `create-prd`, or another installed `pm-skills` PRD skill is available in the current session.
2. If available, read that skill's `SKILL.md` and use it to shape a source draft named `PRD-[product-name].md`.
3. If unavailable, use `templates/prd-draft-template.md` as the fallback source draft structure and note that upstream `pm-skills` was not used.
4. Never call `/write-prd` as a Codex slash command. Codex may install command files from upstream PM plugins, but those commands are not a reliable execution surface.

After the draft exists, always normalize it into canonical `PRD.md` with the `prd-normalize` rules.

## Canonical PRD.md Shape

Create or normalize `PRD.md` with this structure unless the repository already defines a stricter PRD contract:

```markdown
# <Product Name> PRD

## Source Documents
## Product Summary
## Problem and Background
## Goals and Success Metrics
## Users and Roles
## User Scenarios and Core Flows
## Scope
### In Scope
### Out of Scope
## Requirements
### Functional Requirements
### Nonfunctional Requirements
## Business Rules
## Data and Metrics Definitions
## Permissions and Compliance
## UX / Design References
## Dependencies and Constraints
## Acceptance Criteria
## Risks, Assumptions, and Validation
## Release / Phasing
## Open Questions
```

Keep `PRD-[product-name].md` as a source draft or archived PM artifact. Keep `PRD.md` as the canonical root product document that downstream `Spec Initial` reads.

## Normalization Rules

When an existing draft is present:

- preserve traceability to source documents in `## Source Documents`
- keep product language, user language, and explicit scope decisions intact
- convert scattered requirements into the canonical PRD structure
- move implementation architecture, module boundaries, and code plans out of PRD scope and mark them for `Spec Initial`
- do not invent metrics, compliance requirements, APIs, screens, or implementation details
- place unresolved product questions in `## Open Questions`
- mark blocking unknowns clearly before claiming the PRD is ready

If an existing `PRD.md` already contains user-authored content, patch it conservatively. Do not overwrite it with a template.

## Red Team Gate

Use `prd-red-team` before handoff when:

- the PRD will drive a large project, multi-end system, paid product, regulated workflow, or public launch
- the product depends on unvalidated user behavior, marketplace policy, payment flow, data access, model quality, or operational reliability
- the user explicitly asks whether the PRD is solid enough for `Spec Initial`

The red-team output can be appended to `PRD.md` only when the user asks for it or when the PRD template includes a validation section.

## Handoff to Spec Initial

After `PRD.md` exists:

1. If `AGENTS.md` already requires SPEC management, run `Spec Initial`.
2. If the user explicitly asks for SPEC, run `Spec Initial`.
3. If no SPEC requirement exists, stop at PRD completion and report that SPEC is optional.

`Spec Initial` owns `AGENTS.md`, `SPEC.md`, sub SPEC files, `docs/versions/`, architecture direction, module boundaries, implementation plans, and test/acceptance records.

## Completion Standard

Before claiming completion:

1. Report which source documents were read.
2. Report whether `PRD-[product-name].md` was created or reused.
3. Report what changed in `PRD.md`.
4. List assumptions and unresolved blocking questions.
5. Say whether the PRD is ready for `Spec Initial`.
