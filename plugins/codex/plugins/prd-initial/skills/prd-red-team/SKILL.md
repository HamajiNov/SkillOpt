---
name: prd-red-team
description: Use when reviewing, stress-testing, or validating PRD.md before product approval, Spec Initial handoff, implementation planning, or release scoping.
---

# PRD Red Team

This skill stress-tests `PRD.md` before it becomes the product source for engineering planning.

It is a product review gate, not an implementation review. It should improve the PRD by exposing weak assumptions, missing evidence, unclear scope, and risky acceptance gaps.

## Required Read Order

1. Read `PRD.md`.
2. Read source drafts such as `PRD-[product-name].md`.
3. Read linked research, design, analytics, meeting notes, issues, or roadmap docs when they are referenced by the PRD.
4. Read `AGENTS.md` only for workflow rules, not to infer product requirements.

## Review Focus

Evaluate:

- load-bearing assumptions that must be true for the product to work
- users, buyers, operators, and edge roles omitted from the PRD
- places where the PRD confuses product goals with implementation choices
- unclear in-scope and out-of-scope boundaries
- requirements without measurable acceptance criteria
- metrics without definitions, baselines, owners, or event sources
- flows that need permissions, compliance, billing, audit, abuse, or operational handling
- dependencies on design, APIs, data, models, vendors, app stores, infrastructure, or support teams
- rollout, rollback, migration, and support risks

## Output Shape

Use this structure:

```markdown
## PRD Red Team

### Strong Points
### Load-Bearing Assumptions
### Missing Evidence
### Scope and Requirement Risks
### Acceptance Gaps
### Dependency and Operational Risks
### Cheapest Validation
### Kill Criteria
### Recommended PRD Changes
### Open Product Decisions
```

## Rules

- Be specific and cite the PRD section or source that created each concern.
- Distinguish blocking issues from non-blocking improvements.
- Propose the cheapest validation that could reduce each major risk.
- Include kill criteria when a risk would make the product not worth building or not safe to launch.
- Do not silently rewrite product direction; recommend edits for the user to accept.
- Do not create SPEC.md or implementation plans.

## Completion Standard

Before claiming completion:

1. State whether the PRD is ready for `Spec Initial`.
2. List blocking product questions first.
3. List recommended PRD edits separately from engineering follow-ups.
