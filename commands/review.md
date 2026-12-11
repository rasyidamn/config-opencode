---
description: Review current project changes
agent: reviewer
subtask: true
---

Inspect the current changes (`git status`, `git diff`, `git diff --staged`).
If this is not a git repository or there are no changes, review the files
or paths named below instead (or the whole project if none are named).

$ARGUMENTS

Check:

- Logical errors
- Security vulnerabilities
- Performance
- Maintainability
- Potential regressions
- Missing tests

Do not modify source code.

Report findings with severity and file references.
