---
name: feature-planning
description: Plan a feature, define product scope or acceptance criteria, or prepare and save a technical implementation plan. Use for explicit planning and scaffolding requests.
---

# Feature planning

Inspect the existing product, relevant code and prior decisions first. Resolve routine questions from context. Clarify only choices that materially affect the outcome.

## Choose a deliverable

- For a lightweight plan, answer in the conversation with the proposed approach, important tradeoffs and verification.
- For product decisions, use a [feature specification](templates/feature-spec.md). Define user outcomes, scope and observable acceptance criteria.
- For engineering execution, use an [implementation plan](templates/implementation-plan.md). Identify existing components, integration points, risks and checks.
- When both are needed, settle the product definition before depending on it in the technical plan.

Prefer a user-supplied template, then an applicable project template, then the bundled examples linked above. Adapt sections to the work. Label unresolved decisions and assumptions.

## Save and execute

Planning alone creates no files. In read-only or plan mode, return the requested artifact in the required response format and indicate any requested save destination. Defer writes until permitted.

When asked to save or scaffold, or when project conventions require it, use the requested or existing project location. Otherwise use `docs/features/<slug>/feature-spec.md` or `docs/features/<slug>/implementation-plan.md`. Reuse the feature directory. Update a status index only if the project uses one for this workflow.

Preserve approved scope, requirements and decisions. Save the original wording when requested verbatim. If evidence invalidates an assumption, explain the impact and resolve material changes before proceeding. When implementation is authorized, proceed without an extra approval step.
