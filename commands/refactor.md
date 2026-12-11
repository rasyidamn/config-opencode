---
description: Refactor code safely without changing behavior
---

Refactor the following target:

$ARGUMENTS

Workflow:

1. Ask Planner to identify the scope and the current behavior that must be preserved.
2. Ask Tester to make sure tests cover that behavior (add characterization tests if missing) and run them as a baseline.
3. Ask Architect to propose the target structure, only if the refactor
   introduces new modules or changes boundaries between them; otherwise
   skip it and say why.
4. Ask Coder to refactor in small steps.
5. Ask Tester to run the full relevant test suite and compare with the baseline.
6. Ask Reviewer to inspect the changes.

Rules:

- No behavior changes and no new features.
- Do not change public APIs unless explicitly requested.
- Do not make unrelated modifications.
- Report before/after test results.
