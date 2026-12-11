---
description: Develop a new feature using the multi-agent team
---

Develop the following feature:

$ARGUMENTS

Follow this workflow:

1. Planner analyzes requirements and lists the affected files.
2. Architect creates a technical design. Skip this step if the change fits
   the existing structure and needs no schema/migration or API contract
   change; say that it was skipped and why.
3. Coder implements the feature.
4. Tester writes and runs the relevant tests.
5. Reviewer reviews the implementation.
6. If Tester or Reviewer found confirmed issues: Debugger fixes them, then
   Tester re-runs the relevant tests. Otherwise, skip this step.

Pass each step the relevant output of the earlier steps (plan, affected
files, design) so agents do not re-explore the codebase.

Requirements:

- Inspect the existing codebase.
- Follow project-specific AGENTS.md.
- Respect existing architecture.
- Do not overwrite unrelated changes.
- Report all implementation and testing results.

Do not skip review or testing.
