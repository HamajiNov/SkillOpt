---
name: spec-driven-dev
description: Use when starting or changing a feature, bugfix, refactor, product version, SPEC-managed implementation, API/model/page/component/interaction docs, acceptance criteria, or multi-end/multi-repository delivery plan.
license: MIT
---

# SPEC Driven Development

This skill is the execution layer for an already-initialized SPEC system. It does not bootstrap the system. Initialization belongs to `Spec Initial`.

Core contract:

```text
AGENTS.md
PRD.md
SPEC.md
docs/versions/<product-version>.md
<engineering-unit>/SPEC-APP.md
<engineering-unit>/SPEC-SERVICE.md
<engineering-unit>/SPEC-LIB.md
<engineering-unit>/SPEC-DESIGN.md
<engineering-unit>/SPEC-OPS.md
```

## Responsibility Boundary

Use this skill to drive each product version, feature, bugfix, refactor, API change, model change, page/component change, design change, release, rollback, or multi-end collaboration through the SPEC workflow.

Do not use this skill to invent the initial SPEC system. If `AGENTS.md`, root `SPEC.md`, the engineering unit matrix, or required sub SPEC files are missing, stop and ask to run `Spec Initial` or explicitly create the missing SPEC layer first.

This skill controls:

- which SPEC files must be read
- which engineering units are affected
- which development constraints apply
- how the product version document is updated
- when implementation may start
- how implementation, verification, acceptance, release, and rollback are recorded

Technical implementation must still follow the relevant technical skill, such as `ios-lx-dev`, `android-lx-dev`, web framework skills, Figma skills, backend project rules, or repository-specific `AGENTS.md` instructions.

## Trigger Rules

Use the SPEC workflow for:

- new product versions, features, requirements, or behavior changes
- bugfixes that affect behavior, API, data, UI, release, compatibility, or user-visible output
- refactors that affect architecture, modules, dependencies, public APIs, build, release, or ownership
- new or changed APIs, data models, pages, routes, components, interactions, permissions, error codes, jobs, messages, design tokens, CI/CD, monitoring, release, or rollback
- multi-end or multi-repository coordination

Do not enter full version workflow for:

- pure explanation, code reading, or review with no file changes
- typo-only documentation fixes
- formatting-only changes
- user explicitly asking for a small direct edit after SPEC has been read and the deviation is reported

Even in non-version cases, read applicable SPEC files when the answer depends on architecture, ownership, module boundaries, or development constraints.

## Required Read Order

Before modifying code or version documents:

1. Read `AGENTS.md`.
2. Read root `SPEC.md`.
3. Locate the root `SPEC.md` engineering unit matrix.
4. Identify affected engineering units.
5. Read every affected sub SPEC:
   - App -> `SPEC-APP.md`
   - Service -> `SPEC-SERVICE.md`
   - Lib / SDK / component / base package -> `SPEC-LIB.md`
   - Design -> `SPEC-DESIGN.md`
   - Ops / release / CI/CD / monitoring -> `SPEC-OPS.md`
6. Read each affected sub SPEC's `Development Constraints` section.
7. Read the current or target product version document under `docs/versions/`.
8. Only then prepare the implementation plan.

If a required sub SPEC exists but lacks `Development Constraints`, stop and add or request that section before implementation. If the sub SPEC lacks technology stack, code organization, module boundary, dependency direction, or version records needed for the change, fill the missing SPEC content first.

## Universal Constraints

These constraints apply to every engineering unit:

- Do not modify code before confirming affected engineering units.
- Do not guess engineering boundaries when the root SPEC matrix or sub SPEC is missing.
- Do not bypass sub SPEC `Development Constraints`.
- Do not put concrete test cases or acceptance pass/fail results in sub SPEC files.
- Put requirements, research, implementation plans, implementation records, tests, UI acceptance cases, verification results, release notes, and rollback notes in `docs/versions/<product-version>.md`.
- Sub SPEC files may update only long-term engineering rules and their `Version Records` table for the current product version.
- If a planned implementation conflicts with `AGENTS.md`, root `SPEC.md`, sub SPEC constraints, or a technical skill, stop and ask the user to resolve the conflict.

## Engineering Unit Modes

| Unit type | Required sub SPEC | This skill enforces | Implementation skill |
|---|---|---|---|
| App | `SPEC-APP.md` | Read app constraints, page/component/API mapping, app version records | Platform or frontend skill |
| Service | `SPEC-SERVICE.md` | Read API/data/permission/error/job constraints, service version records | Backend/project skill |
| Lib / SDK / component | `SPEC-LIB.md` | Read public API, compatibility, release tag, migration constraints | Platform/library skill |
| Design | `SPEC-DESIGN.md` | Read design token, component, interaction, UI acceptance constraints | Figma/design skill |
| Ops | `SPEC-OPS.md` | Read environment, CI/CD, release, rollback, monitoring constraints | Ops/project skill |

Do not encode platform-specific technical rules in this skill. Rules such as iOS layout policy, Android module policy, Web state-management policy, backend transaction policy, design-token policy, or release policy must live in the relevant sub SPEC `Development Constraints` section.

## Development Constraints Protocol

For each affected sub SPEC:

1. Find `## Development Constraints` or `## 开发约束`.
2. Extract constraints relevant to the current change.
3. Copy them into the product version document under `Constraint Adaptation`.
4. Explain how the implementation plan satisfies each constraint.
5. If a constraint cannot be satisfied, stop and ask for a decision.

Required product version section:

```markdown
## Constraint Adaptation

| Engineering unit | Constraint | Adaptation plan | Status |
|---|---|---|---|
```

## Product Version Document

The product version document is the execution record for a product-level change. It maps one product version to all affected engineering units and their independent versions.

Use root `SPEC.md` naming rules. If no naming rule exists, propose a product version id and ask the user to confirm before creating the file.

Path:

```text
docs/versions/<product-version>.md
```

Recommended structure:

```markdown
# <Product Version>

## Status

| Field | Value |
|---|---|
| Status | Planning / Developing / Integrating / Testing / Released / Rolled back |
| PRD / requirement source |  |
| Owner |  |
| Updated at |  |

## Product Scope

## Engineering Unit Mapping

| Engineering unit | Type | Repository / path | Unit version | Sub SPEC | In scope | Notes |
|---|---|---|---|---|---|---|

## Requirements

| Requirement | Background | Scope | Out of scope | Related units |
|---|---|---|---|---|

## Research and Implementation Plan

| Unit | Research notes | Implementation plan | Risks | Decision |
|---|---|---|---|---|

## Constraint Adaptation

| Engineering unit | Constraint | Adaptation plan | Status |
|---|---|---|---|

## Implementation Records

| Unit | Task | Files / modules | Status | Notes |
|---|---|---|---|---|

## API / Data / Page / Component / Interaction Changes

| Type | Unit | Item | Change | Status |
|---|---|---|---|---|

## Test Cases

| Case | Type | Unit | Preconditions | Steps / input | Expected result | Status |
|---|---|---|---|---|---|---|

## UI Acceptance Cases

| Case | Design source | Unit | Device / viewport | Expected result | Evidence | Status |
|---|---|---|---|---|---|---|

## Verification Results

| Check | Command / method | Result | Notes |
|---|---|---|---|

## Release and Rollback

| Unit | Release step | Rollback condition | Rollback method | Status |
|---|---|---|---|---|

## Open Questions
```

Concrete tests, UI acceptance cases, pass/fail results, screenshots, build outputs, release notes, and rollback outcomes belong here, not in sub SPEC files.

## Sub SPEC Updates

When a product version affects an engineering unit, update that unit's `Version Records` table.

Recommended columns:

| Sub SPEC type | Version Records columns |
|---|---|
| `SPEC-APP.md` | Product version, end version, requirement summary, plan status, implementation status, acceptance status, version document |
| `SPEC-SERVICE.md` | Product version, service version, requirement summary, plan status, implementation status, acceptance status, version document |
| `SPEC-LIB.md` | Product version, library version / tag, requirement summary, plan status, implementation status, acceptance status, version document |
| `SPEC-DESIGN.md` | Product version, design version / file version, requirement summary, plan status, implementation status, acceptance status, version document |
| `SPEC-OPS.md` | Product version, ops/release version, requirement summary, plan status, implementation status, acceptance status, version document |

Do not add concrete test cases to sub SPEC files. Long-term quality gates may live in sub SPEC, but execution evidence lives in the product version document.

## Work Sequence

For each feature, fix, refactor, or version:

1. Classify the request.
2. Read required SPEC files in order.
3. Identify affected engineering units.
4. Extract `Development Constraints`.
5. Ensure the product version document exists.
6. Record requirements, research, implementation plan, constraint adaptation, test cases, UI acceptance cases, and release/rollback plan.
7. Present the plan and ask for confirmation before code changes unless the user has already approved execution.
8. Invoke the relevant technical skill and implement.
9. Record implementation details and verification results in the product version document.
10. Update each affected sub SPEC `Version Records`.
11. Update root `SPEC.md` version overview when product status changes.

## Status Flow

Use these statuses unless root `SPEC.md` defines a stricter set:

```text
Planning -> Developing -> Integrating -> Testing -> Released
                         -> Rolled back
```

Do not mark a unit or product version as `Testing` or `Released` until the product version document contains verification results and acceptance status.

## Multi-End / Multi-Repository Rules

For multi-end or multi-repository work:

- Root `SPEC.md` owns the engineering unit matrix and product version overview.
- Each sub SPEC owns only its unit's long-term engineering rules and version records.
- The product version document owns cross-end requirements, plans, tests, acceptance, release, and rollback.
- Unit versions do not need to match the product version.
- Branch names may share the product version or feature slug, but repository version numbers remain independent.

## Completion Checklist

Before claiming completion:

- `AGENTS.md`, root `SPEC.md`, affected sub SPEC files, and product version document were read.
- Affected engineering units were listed.
- Relevant `Development Constraints` were applied or conflicts were reported.
- Product version document was updated with plan, implementation records, tests, acceptance, and verification results as applicable.
- Affected sub SPEC `Version Records` were updated.
- Root `SPEC.md` product version overview was updated when status changed.
- Technical skill checks, builds, tests, screenshots, or manual verification were run or explicitly reported as not run.
