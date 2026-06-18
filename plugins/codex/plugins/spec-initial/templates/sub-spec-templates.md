# Sub SPEC Templates

Status: discussion draft.

These templates are used after the root `SPEC.md` confirms the engineering unit matrix. Do not create sub SPEC files directly from guessed ends, generic package names, or broad categories such as `packages/sdk`.

Supported sub SPEC types:

| Template | Applies to | Example paths |
|---|---|---|
| `SPEC-APP.md` | iOS, Android, Web, H5, merchant/admin apps, desktop apps, mini apps | `ios/SPEC-APP.md`, `android/SPEC-APP.md`, `merchant-admin/SPEC-APP.md` |
| `SPEC-SERVICE.md` | Backend services, API gateways, worker services, aggregation services | `backend/SPEC-SERVICE.md`, `services/order/SPEC-SERVICE.md` |
| `SPEC-LIB.md` | Explicitly owned SDKs, component libraries, base libraries, utility packages | `ios/LXPay/SPEC-LIB.md`, `android/pay-sdk/SPEC-LIB.md`, `backend/order-client/SPEC-LIB.md` |
| `SPEC-DESIGN.md` | Design systems, Figma libraries, design token systems, interaction specs | `design-system/SPEC-DESIGN.md` |
| `SPEC-OPS.md` | CI/CD, environments, deployment, rollback, monitoring, observability | `ops/SPEC-OPS.md` |

## Creation Rules

1. Create the root `SPEC.md` first.
2. Add an engineering unit matrix to the root `SPEC.md`.
3. Create a sub SPEC only when its engineering unit is marked confirmed.
4. Do not create a generic SDK or component path. SDKs and libraries must belong to a specific end, service, repository, or named package.
5. Do not create remote repositories silently. Put repository creation into the root `SPEC.md` as a plan and ask for confirmation before remote operations.
6. Every sub SPEC must include `Development Constraints` and `Version Records`.
7. Do not put concrete test cases or acceptance results in sub SPEC files. Put version-specific requirements, plans, implementation records, tests, UI acceptance cases, and pass/fail results in `docs/versions/<product-version>.md`.

## SPEC-APP.md

Applies to iOS, Android, Web, H5, merchant/admin apps, desktop apps, mini apps, and other user-facing or operator-facing applications.

```markdown
# <End Name> SPEC-APP

## 1. Basic Information

| Item | Value |
|---|---|
| End name |  |
| Product version |  |
| Repository / path |  |
| Parent SPEC |  |
| Current end version |  |
| Status | Planning / Developing / Integrating / Testing / Released / Rolled back |

## 2. Technology Stack

| Type | Choice | Version / constraint | Notes |
|---|---|---|---|
| Language |  |  |  |
| UI framework |  |  |  |
| State management |  |  |  |
| Networking |  |  |  |
| Routing / navigation |  |  |  |
| Build system |  |  |  |
| Package management |  |  |  |
| Testing framework |  |  |  |

## 3. Architecture Direction

### 3.1 Architecture Pattern

### 3.2 Layering Rules

| Layer | Responsibility | May depend on | Must not depend on |
|---|---|---|---|

### 3.3 Modularization / Componentization Rules

## 4. Code Organization

| Type | Path | Naming rule | Notes |
|---|---|---|---|

## 5. Pages and Entrances

| Page / entrance | Path | Feature | Route / deep link | Status |
|---|---|---|---|---|

## 6. Component Index

| Component | Path | Type | Reuse scope | Status |
|---|---|---|---|---|

## 7. API and Data Models

| Feature | API | Data model | Cache / persistence | Status |
|---|---|---|---|---|

## 8. Interaction and State

| Scenario | State / interaction rule | Error state | Empty state | Loading |
|---|---|---|---|---|

## 9. Development Constraints

Any change to this end's code, configuration, build, pages, components, routes, API usage, data models, or release behavior must read this section first and copy relevant constraints into the product version implementation plan.

### 9.1 Required Constraints

| Constraint | Explanation | Violation handling |
|---|---|---|

### 9.2 Conditional Constraints

| Scenario | Constraint | Notes |
|---|---|---|

### 9.3 Forbidden Actions

| Forbidden action | Reason |
|---|---|

### 9.4 Exceptions

| Exception scenario | Allowed when | Recording requirement |
|---|---|---|

## 10. Version Records

| Product version | End version | Requirement summary | Plan status | Implementation status | Acceptance status | Version document |
|---|---|---|---|---|---|---|

## 11. End Technical Decisions

| ID | Decision | Background | Impact | Date |
|---|---|---|---|---|

## 12. Open Questions
```

## SPEC-SERVICE.md

Applies to backend services, API gateways, worker services, aggregation services, scheduled tasks, and other server-side engineering units.

```markdown
# <Service Name> SPEC-SERVICE

## 1. Basic Information

| Item | Value |
|---|---|
| Service name |  |
| Product version |  |
| Repository / path |  |
| Parent SPEC |  |
| Current service version |  |
| Status | Planning / Developing / Integrating / Testing / Released / Rolled back |

## 2. Technology Stack

| Type | Choice | Version / constraint | Notes |
|---|---|---|---|
| Language |  |  |  |
| Framework |  |  |  |
| Database |  |  |  |
| Cache |  |  |  |
| Message queue |  |  |  |
| RPC / API |  |  |  |
| ORM |  |  |  |
| Testing framework |  |  |  |

## 3. Service Responsibility

### 3.1 Business Boundary

### 3.2 Out of Scope

## 4. Architecture Direction

| Layer | Responsibility | May depend on | Must not depend on |
|---|---|---|---|

## 5. API Contracts

| API | Method | Request | Response | Error codes | Permission | Status |
|---|---|---|---|---|---|---|

## 6. Data Models

| Model / table | Fields | Relationships | Indexes | Migration strategy | Status |
|---|---|---|---|---|---|

## 7. Business Flows

| Flow | Trigger | Key steps | Failure handling | Idempotency |
|---|---|---|---|---|

## 8. Jobs and Messages

| Job / topic | Producer | Consumer | Retry strategy | Status |
|---|---|---|---|---|

## 9. Security and Permissions

| Scenario | Authentication | Authorization rule | Risk |
|---|---|---|---|

## 10. Development Constraints

Any change to this service's code, configuration, API, data model, migration, permission, error code, task, message, cache, transaction, idempotency, or release behavior must read this section first and copy relevant constraints into the product version implementation plan.

### 10.1 Required Constraints

| Constraint | Explanation | Violation handling |
|---|---|---|

### 10.2 Conditional Constraints

| Scenario | Constraint | Notes |
|---|---|---|

### 10.3 Forbidden Actions

| Forbidden action | Reason |
|---|---|

### 10.4 Exceptions

| Exception scenario | Allowed when | Recording requirement |
|---|---|---|

## 11. Version Records

| Product version | Service version | Requirement summary | Plan status | Implementation status | Acceptance status | Version document |
|---|---|---|---|---|---|---|

## 12. Service Technical Decisions

| ID | Decision | Background | Impact | Date |
|---|---|---|---|---|

## 13. Open Questions
```

## SPEC-LIB.md

Applies only to a clearly named and owned SDK, component library, base library, utility package, or client package. Do not create one for a vague global SDK bucket.

```markdown
# <Library / SDK / Component Name> SPEC-LIB

## 1. Basic Information

| Item | Value |
|---|---|
| Name |  |
| Type | SDK / component library / base library / utility library |
| Owning end / service |  |
| Repository / path |  |
| Parent SPEC |  |
| Current version |  |
| Release method |  |

## 2. Usage Scenarios

| Scenario | Caller | Capability | In current product version |
|---|---|---|---|

## 3. Public API

| API / component | Input | Output / event | Compatibility | Status |
|---|---|---|---|---|

## 4. Internal Structure

| Module | Responsibility | May depend on | Must not depend on |
|---|---|---|---|

## 5. Versioning and Compatibility

| Version | Change | Compatibility impact | Migration |
|---|---|---|---|

## 6. Integration

| Platform / caller | Integration method | Configuration | Notes |
|---|---|---|---|

## 7. Development Constraints

Any change to this library's source, public API, component contract, integration method, release tag, compatibility behavior, or caller migration path must read this section first and copy relevant constraints into the product version implementation plan.

### 7.1 Required Constraints

| Constraint | Explanation | Violation handling |
|---|---|---|

### 7.2 Conditional Constraints

| Scenario | Constraint | Notes |
|---|---|---|

### 7.3 Forbidden Actions

| Forbidden action | Reason |
|---|---|

### 7.4 Exceptions

| Exception scenario | Allowed when | Recording requirement |
|---|---|---|

## 8. Version Records

| Product version | Library version / tag | Requirement summary | Plan status | Implementation status | Acceptance status | Version document |
|---|---|---|---|---|---|---|

## 9. Technical Decisions

| ID | Decision | Background | Impact | Date |
|---|---|---|---|---|

## 10. Open Questions
```

## SPEC-DESIGN.md

Applies to design systems, Figma libraries, design token systems, component design rules, and interaction specifications.

```markdown
# <Design System Name> SPEC-DESIGN

## 1. Basic Information

| Item | Value |
|---|---|
| Design system name |  |
| Design source | Figma / Sketch / other |
| File link |  |
| Parent SPEC |  |
| Status | Planning / Active / Needs update |

## 2. Design Principles

## 3. Design Tokens

| Token type | Name | Value | Scope | Status |
|---|---|---|---|---|
| Color |  |  |  |  |
| Typography |  |  |  |  |
| Spacing |  |  |  |  |
| Radius |  |  |  |  |
| Shadow |  |  |  |  |

## 4. Component Specifications

| Component | Design link | Status | End implementation | Acceptance standard |
|---|---|---|---|---|

## 5. Page / Template Specifications

| Page / template | Design link | Applicable end | Status |
|---|---|---|---|

## 6. Interaction Specifications

| Scenario | Interaction rule | Motion | Error state |
|---|---|---|---|

## 7. Multi-End Adaptation Rules

| End | Adaptation rule | Notes |
|---|---|---|

## 8. UI Acceptance Standards

These are long-term UI quality gates. Concrete UI acceptance cases and pass/fail results belong in `docs/versions/<product-version>.md`.

| Acceptance item | Standard | Required |
|---|---|---|

## 9. Development Constraints

Any change to design sources, tokens, component variants, interaction rules, adaptation rules, or UI acceptance standards must read this section first and copy relevant constraints into the product version implementation plan.

### 9.1 Required Constraints

| Constraint | Explanation | Violation handling |
|---|---|---|

### 9.2 Conditional Constraints

| Scenario | Constraint | Notes |
|---|---|---|

### 9.3 Forbidden Actions

| Forbidden action | Reason |
|---|---|

### 9.4 Exceptions

| Exception scenario | Allowed when | Recording requirement |
|---|---|---|

## 10. Version Records

| Product version | Design version / file version | Requirement summary | Plan status | Implementation status | Acceptance status | Version document |
|---|---|---|---|---|---|---|

## 11. Design Decisions

| ID | Decision | Background | Impact | Date |
|---|---|---|---|---|

## 12. Open Questions
```

## SPEC-OPS.md

Applies to CI/CD, environments, deployment, rollback, monitoring, logging, tracing, observability, configuration, and release operations.

```markdown
# <Ops / Release System> SPEC-OPS

## 1. Basic Information

| Item | Value |
|---|---|
| Scope | CI/CD / environments / release / monitoring / rollback |
| Project |  |
| Parent SPEC |  |
| Status | Planning / Active / Needs update |

## 2. Environments

| Environment | Purpose | Address / identifier | Data policy | Permission |
|---|---|---|---|---|

## 3. CI/CD Flow

| Stage | Trigger | Action | Failure handling |
|---|---|---|---|

## 4. Release Strategy

| Type | Scenario | Release steps | Rollback |
|---|---|---|---|

## 5. Configuration and Secrets

| Config item | Environment | Source | Management | Sensitive |
|---|---|---|---|---|

## 6. Monitoring and Alerts

| Metric | Threshold | Alert channel | Owner |
|---|---|---|---|

## 7. Logging and Tracing

| Scenario | Logging requirement | Trace / span | Retention |
|---|---|---|---|

## 8. Gray Release and Rollback

| Scenario | Gray rule | Rollback condition | Operator |
|---|---|---|---|

## 9. Development Constraints

Any change to environments, CI/CD, release strategy, rollback, configuration, secrets, monitoring, alerts, logging, tracing, observability, or operations policy must read this section first and copy relevant constraints into the product version implementation plan.

### 9.1 Required Constraints

| Constraint | Explanation | Violation handling |
|---|---|---|

### 9.2 Conditional Constraints

| Scenario | Constraint | Notes |
|---|---|---|

### 9.3 Forbidden Actions

| Forbidden action | Reason |
|---|---|

### 9.4 Exceptions

| Exception scenario | Allowed when | Recording requirement |
|---|---|---|

## 10. Version Records

| Product version | Ops/release version | Requirement summary | Plan status | Implementation status | Acceptance status | Version document |
|---|---|---|---|---|---|---|

## 11. Ops Technical Decisions

| ID | Decision | Background | Impact | Date |
|---|---|---|---|---|

## 12. Open Questions
```
