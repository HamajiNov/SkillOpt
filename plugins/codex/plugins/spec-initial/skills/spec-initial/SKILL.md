---
name: spec-initial
description: Use when the user asks for Spec Initial, Spec Initiall, initializing SPEC.md, creating an initial engineering spec from AGENTS.md and PRD.md, bootstrapping SPEC-driven development, or preparing PRD-to-implementation architecture/version/test documentation.
---

# Spec Initial

This skill initializes or refreshes the engineering specification layer for a project. It turns the product source of truth and agent rules into an implementation-control document, without treating PRD content as a SPEC substitute.

Calling this skill means the project is entering SPEC management. If `AGENTS.md` does not already declare SPEC management, update or create `AGENTS.md` and inject the SPEC workflow rules before creating implementation specs.

Canonical project contract:

```text
AGENTS.md
PRD.md
SPEC.md
docs/versions/
```

## Responsibilities

Use this skill to create or normalize `SPEC.md` and the initial `docs/versions/` record. The SPEC owns engineering control:

- code organization architecture
- module boundaries and dependency direction
- architecture direction per client/server end
- PRD or requirement to code implementation plan
- API, data model, page, component, interaction, state, permission, error-code, and design-document indexes
- product version records and cross-end version mapping
- version-level test cases, UI acceptance cases, and acceptance standards
- multi-end and multi-repository collaboration
- important technical decisions

Do not use this skill to implement business code. After the initial SPEC is in place, use the repository's normal development skills and update SPEC/version docs as part of that work.

Use `templates/sub-spec-templates.md` for sub SPEC template drafts after the root `SPEC.md` confirms engineering units.

## Required Read Order

Before asking questions or creating files:

1. Read the applicable `AGENTS.md` first because Codex runtime conventions start there.
2. Read root-level `PRD.md`, or the PRD path explicitly declared by `AGENTS.md`.
3. Read existing `SPEC.md`, `docs/versions/`, `README`, package/project manifests, and visible architecture docs if present.
4. Inspect the repository structure and major modules when code already exists.
5. Extract facts into a gap matrix before asking the user anything.

If `AGENTS.md` is missing, create it with the SPEC workflow rules before creating `SPEC.md`. If `PRD.md` is missing, stop and ask for the PRD or offer to help create `PRD.md` first; do not create SPEC content from guesses.

## No Fixed Questionnaire

Never ask a fixed list of initialization questions. First infer what is already answered by `AGENTS.md`, `PRD.md`, existing SPEC/version docs, and code.

Build a gap matrix with these columns:

```text
Area | Known facts | Inferred direction | Missing information | Blocking?
```

Ask only for missing information marked blocking. Keep the first question batch small and decision-oriented. Do not ask the user to repeat facts already present in the files.

## Gap Matrix Areas

Evaluate at least these areas:

- Source documents: canonical paths, source of truth, SPEC requirement, naming rules.
- Project type and stage: new project, existing project, single feature, refactor, multi-end system, multi-repo system.
- Product scope: target users, core workflows, non-goals, rollout scope.
- Involved ends: iOS, Android, Web, H5, merchant/admin backend, public backend, services, SDKs, component libraries, design system.
- Architecture direction: current stack, target architecture, mainstream options per involved end, migration constraints.
- Code organization: business-domain, feature, layer, module/package, component, plugin, or hybrid organization.
- Module boundaries: allowed dependencies, forbidden dependencies, interface/protocol boundaries, shared foundations.
- PRD-to-code plan: pages, routes, APIs, data models, services, components, jobs, migrations, tasks.
- Data and API contracts: request/response models, persistence, cache, sync, permissions, error codes, state machines.
- UI and interaction contracts: page index, component index, Figma/design sources, design tokens, UI acceptance rules.
- Nonfunctional requirements: performance, offline behavior, compatibility, accessibility, localization, analytics, observability, security, compliance.
- Version management: version doc naming, status values, release train, rollback/gray-release rules.
- Test and acceptance: unit, integration, E2E, API, UI screenshot, design 1:1, manual QA, compatibility, smoke/regression.
- Collaboration: multi-end dependencies, multi-repo release order, ownership, cross-repo API/design handoff.
- Technical decisions: ADR records, accepted tradeoffs, rejected alternatives, pending decisions.

## Sub SPEC Rule

The root `SPEC.md` must be created first. It owns the engineering unit matrix.

Only create folders, local repositories, or sub SPEC files after their engineering units are confirmed in the root `SPEC.md`. Use the sub SPEC template names by engineering type:

```text
SPEC-APP.md
SPEC-SERVICE.md
SPEC-LIB.md
SPEC-DESIGN.md
SPEC-OPS.md
```

Do not create a generic SDK or component directory such as `packages/sdk` unless the root SPEC identifies it as a concrete engineering unit. SDKs, libraries, and components must belong to a named end, service, repository, or package.

Every sub SPEC must include:

- `Development Constraints`: long-term rules that `spec-driven-dev` must read before implementation.
- `Version Records`: a table mapping product versions to this unit's own version, plan status, implementation status, acceptance status, and version document.

Do not put concrete test cases, UI acceptance cases, or pass/fail results in sub SPEC files. Those belong in `docs/versions/<product-version>.md`.

## Architecture Recommendation Rule

Do not ask the user to choose an architecture blindly.

First identify the involved ends from `PRD.md` and code. For each end, inspect the existing technology stack and then recommend mainstream architecture options that fit the PRD and constraints. Ask the user only about unresolved tradeoffs, such as migration cost, ownership, release independence, performance constraints, or platform policy.

When the recommendation depends on current ecosystem facts, verify with current official documentation or reliable primary sources and cite them in the response.

## SPEC.md Shape

Create or normalize `SPEC.md` with this structure unless `AGENTS.md` defines a stricter template:

```markdown
# <Project Name> SPEC

## Source Documents
## PRD Understanding
## Project Stage and Scope
## Involved Ends
## Engineering Unit Matrix
## Sub SPEC Index
## Architecture Direction
## Code Organization
## Module Boundaries and Dependency Direction
## PRD-to-Implementation Plan
## API / Data Model / Page / Component / Interaction Index
## Product Version Records
## Use Cases, Tests, and Acceptance Standards
## Multi-End / Multi-Repo Collaboration
## Technical Decisions
## Open Questions
```

Keep `PRD.md` as the product source of truth. `SPEC.md` should summarize its engineering understanding, planning, and control decisions; it must not copy the whole PRD into SPEC.

## Version Docs

Create `docs/versions/` when missing. Version documents are product-version documents, not per-end release numbers. They map one product version to each affected end, service, library, design system, or ops unit and that unit's independent version.

Create the first product version document only after deriving or confirming the naming rule from `AGENTS.md`, existing release conventions, or root `SPEC.md`.

If no convention exists, propose a readable product version id and ask the user to confirm before creating the file. Do not silently default to an end version such as `v0.1.0`.

```text
docs/versions/<product-version>.md
```

A version document should include:

- status and owner if known
- PRD/requirement link
- implementation scope
- affected engineering units and each unit's independent version
- affected modules, APIs, data models, pages, components, design sources, release/ops items
- research and implementation plan
- constraint adaptation from each affected sub SPEC
- test cases and UI acceptance cases
- verification results
- release, rollback, and follow-up notes

## Completion Standard

Before claiming completion:

1. Report which source files were read.
2. Report what was created or changed.
3. List assumptions explicitly.
4. List any unresolved blocking questions.
5. If blocking questions remain, say the SPEC initialization is incomplete.

If files were changed, keep edits scoped to `SPEC.md`, `docs/versions/`, and documentation files explicitly required by `AGENTS.md`.
