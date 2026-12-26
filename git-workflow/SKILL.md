---
name: git-workflow
description: Prepare commit messages, isolate changes for a commit, or handle requested Git commits, pushes and pull request branches.
---

# Git workflow

## Authority

- A message draft is text only. A commit request authorizes staging its changes and committing locally.
- Push only with permission. A request to open a pull request authorizes pushing its branch. Respect branch protections.
- Obtain separate authorization to merge, deploy, rewrite published history or discard work. Never bypass a failed hook silently.

## Isolate the intended change

- Inspect the branch, working tree, staged diff and unstaged diff. Check relevant untracked files too.
- Identify the intended changes by task, including any user edits explicitly in scope. Keep independent changes separate.
- Stage explicit paths or selected hunks. Avoid blanket staging. Preserve unrelated edits even within the same file.
- A plain commit includes the entire index. If unrelated work is staged, isolate the intended snapshot with a temporary index or another verified method that preserves staged and unstaged user work. If separation is ambiguous, ask before changing the index.
- Review the exact diff to be committed, including deletions, generated files and possible secrets. Run proportionate checks.
- Verify the resulting commit and remaining staged and unstaged changes. Report the short hash and subject.

## Message style

Follow local conventions first. Default to `type(scope): Imperative description` with an uppercase initial after the colon, no final period and a subject under 72 characters. Omit the scope when no single area fits.

Use feat, fix, docs, style, refactor, perf, test, build, ci, chore or revert. Explain motivation and compatibility implications in the body when useful. Follow project attribution rules and never invent identities or issue references.
