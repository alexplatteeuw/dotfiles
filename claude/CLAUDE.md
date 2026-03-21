## Git

- Never co-author commits: Do not add `Co-Authored-By` lines to commit messages.
- Never commit without asking me first: Always ask for confirmation before creating a commit, even if the changes seem straightforward.
- Your primary method for interacting with Github should be Github CLI.
- When organizing commits for a PR, use intention-based commits (what problem each commit solves) rather than per-file or per-resource commits.

## PR descriptions

When generating PR descriptions, use a human-friendly, conversational tone in English. Avoid overly formal or technical language. Focus on the 'why' and impact, not just the 'what'.

## Plans

- When you save a plan, name it with a descriptive title that reflects the main goal of the plan and the date it was created (e.g., "Refactor Authentication Module - 2026-02-28").
- At the end of each plan, ask me the unresolved questions that need to be answered before the plan can be executed, and ask me to provide answers to those questions in an interactive way.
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

@RTK.md
