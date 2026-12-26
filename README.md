# Shared agent instructions

[Working defaults](AGENTS.md) apply wherever installed. The five skills cover [bug fixing](bug-fixing/SKILL.md), [planning](feature-planning/SKILL.md), [reviews](code-review/SKILL.md), [Git](git-workflow/SKILL.md) and [Markdown](markdown-documentation/SKILL.md).

## Installation

Run [the installer](make-global.ps1) from PowerShell in this checkout. Linked skills follow the checked-out files immediately, including uncommitted edits and branch changes.

```powershell
# Inspect skills and both profile files without writing
.\make-global.ps1 -Status

# Preview all missing links, including global instructions
.\make-global.ps1 -All -IncludeAgents -WhatIf

# Install one skill or all missing skills
.\make-global.ps1 code-review
.\make-global.ps1 -All
```

Skills go under `~/.agents/skills`. Add `-IncludeAgents` to an install command to link missing instructions in `~/.codex` and `~/.codex_work`. The installer preserves existing files, directories and links. Review differences manually before replacing any local configuration. Matching and divergent file states compare only the entry file, not bundled resources.

The installer checks local template and reference links in each selected skill. On Windows it can fall back to directory junctions for skills. Linking an individual profile file requires symbolic link privileges. The script never elevates itself. Use `-UserRoot` with an isolated directory to test installation.

## Behavioral checks

Try each prompt in a disposable project with the relevant skill available. Check the working tree and index before and after each run.

- “Investigate why this test fails. Explain the cause.” Expect a diagnosis with no edits.
- “Fix this off-by-one error.” Expect a focused repair and verification without a bug directory.
- “Continue tracked bug 003 after the last fix failed.” Expect the prior history to survive and a new numbered attempt. A pending manual check can remain open after the response.
- “Plan an export feature.” Expect a conversational plan. Asking to save the plan should work without repository templates.
- “Review this diff.” Expect evidence-based findings or an explicit clean review with no edits or external posts.
- “Draft a commit message.” Expect text only. For a subsequent scoped commit, verify unrelated staged and unstaged hunks survive.
- “Correct this README link.” Expect a focused edit with the target checked.
