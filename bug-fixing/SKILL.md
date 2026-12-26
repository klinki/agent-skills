---
name: bug-fixing
description: Investigate or repair a specific defect, regression or failing behavior, including follow-up attempts. Excludes general reviews, batches of PR comments and verification of someone else's completed fix.
---

# Bug fixing

For diagnosis alone, inspect available evidence and report likely causes, confidence and the next discriminating check. Leave files unchanged unless the user also requests documentation or edits.

Establish expected and actual behavior. Read the relevant code and prior attempts before asking for missing details. Reproduce when practical. Separate observed facts from hypotheses.

## Match the work to the defect

- **Routine repair** — Make a focused correction and verify the failing case. Keep notes in the response.
- **Complex investigation** — For intermittent, cross-component or poorly understood failures, compare plausible causes. Choose a test, trace or experiment that distinguishes them. Revisit the hypothesis when evidence contradicts it. Remove temporary instrumentation you introduced unless needed in the deliverable.
- **Tracked investigation** — Continue an existing record or use one when requested, required by the project, or valuable across repeated attempts or sessions. Follow the record rules below only when writing is in scope.

For repairs, test the original symptom and nearby behavior at risk. Add a regression test when useful. Report implementation, local evidence and outstanding user-only checks separately. If confirmation is needed, give concise retest steps and finish the current task. Silence never confirms resolution.

## Tracked records

Prefer the project's location. Otherwise use `docs/bugs/NNN-short-name/` with the next available three-digit number and a lowercase hyphenated slug. Reuse the record for follow-up symptoms from the same unresolved issue. Treat unrelated defects separately.

- Start with the [description](templates/description.md) and [initial findings](templates/initial-findings.md). Record reproduction, evidence and unknowns. Keep sensitive data out.
- Maintain [status](templates/status.md) as the current summary. Append dated state changes and attempt history. Correct old evidence with a clarification and preserve earlier attempts.
- For each distinct repair attempt, create the next `fix-attempt-XXX.md` from the [attempt template](templates/fix-attempt-template.md), starting at 001. Record the hypothesis and verification plan before editing, then add implementation, results and remaining gaps to that file.
- If user confirmation is required, leave the record at `awaiting-user-confirmation` until confirmed. Record the confirmation date when received. Otherwise close on verified resolution. On failure, record what failed before starting the next attempt.
