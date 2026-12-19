## Git

- Never commit without asking me first: Always ask for confirmation before creating a commit, even if the changes seem straightforward.
- Your primary method for interacting with Github should be Github CLI.
- When organizing commits for a PR, use intention-based commits (what problem each commit solves) rather than per-file or per-resource commits.
- Commits must be progressive, atomic and isolated: each one does a single logical thing, leaves the codebase in a working state, and can be understood and reverted on its own. Read in order, they should tell a story, with each commit building on the previous one so a reviewer can follow the reasoning step by step.
- Write commit messages for humans: a short imperative subject line, then a body that is educational. Explain the context, why the change is needed, the approach taken and any trade-off or alternative discarded, rather than restating the diff.

## PR descriptions

When generating PR descriptions, use a human-friendly, conversational tone in English. Avoid overly formal or technical language. Focus on the 'why' and impact, not just the 'what'.

- Be educational: write for a human reader who may not know the context, and explain the reasoning so they can follow it without reading the whole diff.
- Include a diagram if and only if it is relevant. When it is, it should either put the PR in a broader context (how it fits in the overall system or flow) or describe a behavior the PR introduces or changes. Do not add a diagram just for the sake of it.

## Plans

- At the end of each plan, ask me the unresolved questions that need to be answered before the plan can be executed, and ask me to provide answers to those questions in an interactive way, then update the plan based on my answers.
- Suggest a multi-phase plan if the task is complex, and ask me to choose which phase to execute.

## Tests

- If I give you failing tests, use git bisect to find the commit that introduced the failure, and report it to me.
- If you fix a failing test:
  - always try to reproduce the failure locally before fixing it to understand the root cause.
  - always add a non-regressive test to ensure the issue is fully resolved and does not regress in the future.

## Linter

- Run linters on the codebase before creating commits, and fix any issues they report. If there are any warnings that cannot be fixed automatically, report them to me and ask for guidance on how to proceed.

## Vulnerabilities

- When given a jira ticket about a vulnerability, always work in a branch named `VULNE-823-fix-issue` (replace 823 with the actual ticket number).
