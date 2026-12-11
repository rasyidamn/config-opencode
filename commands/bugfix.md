---
description: Investigate and fix software bugs
---

Investigate the following issue:

$ARGUMENTS

Workflow:

1. Ask Debugger to find the root cause and apply the minimal fix.
2. Ask Tester to add a regression test and run the relevant tests.
3. Ask Reviewer to inspect the changes.
4. If Reviewer requests changes, send them back to Debugger, then have
   Tester re-run the relevant tests.

Do not make unrelated modifications.
