---
name: code-review
description: Review code, diffs or pull requests for concrete defects, or evaluate and address existing review comments when requested.
---

# Code review

## Reviewing

Default to a read-only review. Inspect the requested scope, baseline, surrounding callers and relevant tests. Use a specification if available. A review needs no feature folder. Report in the conversation unless a saved review or external submission is requested or required by the project. Get permission before posting externally.

Prioritize correctness, data integrity, security, privacy, concurrency, resource lifetime, error recovery and compatibility. Flag performance, coverage and maintenance problems when they have concrete impact. Exclude speculative concerns, style preferences and unrelated pre-existing defects.

Lead with findings ordered by severity. For each, locate the relevant file and lines, identify the triggering condition, explain the observable impact and show how the change introduces or exposes it. Suggest a focused correction or regression check where useful.

- **Critical** — Data loss, severe exposure or catastrophic failure.
- **High** — Significant regression in a common flow.
- **Medium** — Reproducible defect under narrower conditions.
- **Low** — Minor actionable problem with demonstrable impact.

If no actionable issues are found, say so. Identify checks performed, material gaps and unresolved questions. Use the [review template](templates/review.md) for a requested report when the project has no preferred format.

## Addressing feedback

Check each claim independently against current code and requirements. When asked to repair findings, fix valid in-scope issues and verify them. Keep feedback traceable to its original comment. Explain incorrect, obsolete or duplicate findings. Identify deferred or blocked items and the decision or dependency needed.

For formal tracking, record each item as resolved, declined, deferred or blocked with evidence. Mark only verified repairs complete. Permission to edit code alone does not authorize posting replies or resolving remote threads.
