# PRD Normalization Map

Use this map when converting PM drafts, `PRD-[product-name].md`, or `phuryn/pm-skills` style output into canonical `PRD.md`.

| Source Section | Canonical PRD.md Section | Notes |
| --- | --- | --- |
| Executive Summary / Summary | Product Summary | Keep the product promise short and product-facing. |
| Background / Context | Problem and Background | Preserve why this matters now. |
| Objective / Objectives / Goals | Goals and Success Metrics | Split goals from measurable metrics when possible. |
| Target Users / Personas / Market Segment | Users and Roles | Keep roles distinct from implementation permissions. |
| User Stories / Use Cases | User Scenarios and Core Flows | Convert stories into flows when sequence matters. |
| Requirements / Solution | Requirements | Separate functional and nonfunctional requirements. |
| Value Proposition | Product Summary / Problem and Background | Avoid duplicating marketing language. |
| Constraints / Dependencies | Dependencies and Constraints | Include owners and launch impact when known. |
| Assumptions / Risks | Risks, Assumptions, and Validation | Add validation method if available. |
| Timeline / Release Plan | Release / Phasing | Keep this product-level, not engineering version-level. |
| Open Questions | Open Questions | Mark blocking questions explicitly. |

Do not move engineering architecture, module boundaries, API design, data model implementation, code organization, or version execution into PRD.md. Those belong to `Spec Initial` and later SPEC documents.
