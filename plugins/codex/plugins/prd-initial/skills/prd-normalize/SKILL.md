---
name: prd-normalize
description: Use when converting PRD drafts, PRD-[product-name].md files, product briefs, meeting notes, research notes, issue descriptions, or pm-skills output into the canonical PRD.md format.
---

# PRD Normalize

This skill converts product drafts into the canonical PRD.md used by downstream SPEC initialization.

Use it after `prd-initial` has found or created a source draft, or when the user directly asks to standardize an existing PRD.

## Inputs

Read all available source material before editing:

1. Existing `PRD.md`
2. `PRD-[product-name].md` or other `PRD-*.md` drafts
3. Product briefs, research notes, design briefs, meeting notes, issues, and roadmap docs
4. `templates/prd-template.md` if available
5. `templates/prd-normalization-map.md` if available

## Output

Create or update the canonical PRD.md with this structure:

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

## Rules

- Treat `PRD.md` as the canonical PRD.md file, not as a draft archive.
- Always preserve traceability by naming every meaningful source in `## Source Documents`.
- Keep requirements product-facing. Move code organization, architecture, module boundaries, API implementation plans, and version execution details out of PRD scope.
- Do not invent users, metrics, requirements, acceptance criteria, deadlines, designs, APIs, or constraints.
- Use explicit `TBD` only for non-blocking gaps; put unresolved blocking gaps in `## Open Questions`.
- Keep source wording when it carries product intent or domain language.
- Merge duplicate requirements but keep distinct user roles, flows, and acceptance criteria visible.
- If `PRD.md` already exists, patch the smallest coherent sections instead of replacing the entire file.

## Mapping Guide

Use this mapping for common upstream PM draft structures:

```text
Executive Summary / Summary       -> Product Summary
Background / Context              -> Problem and Background
Objectives / Goals                -> Goals and Success Metrics
Target Users / Personas           -> Users and Roles
User Stories / Use Cases          -> User Scenarios and Core Flows
Requirements / Solution           -> Requirements
Constraints / Dependencies        -> Dependencies and Constraints
Assumptions / Risks               -> Risks, Assumptions, and Validation
Timeline / Release Plan           -> Release / Phasing
Open Questions                    -> Open Questions
```

## Completion Standard

Before claiming completion:

1. State which draft was normalized.
2. State whether source traceability is complete.
3. List any fields left as `TBD`.
4. List blocking questions that prevent `Spec Initial` handoff.
