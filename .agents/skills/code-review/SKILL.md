---
name: code-review
description: Review a proposed code change or pull request for defects, regressions, security problems, and missing verification. Use when the user asks for a code review or assessment of a diff.
---

# Code review

Review the change as a reviewer. Do not modify files while performing the review.

## Establish the review scope

- Identify the base and proposed revisions, pull request, or uncommitted diff.
- Read the applicable project instructions.
- Inspect enough surrounding code to understand the changed behavior.
- Confirm whether the review is limited to a particular area or concern.

Do not review the entire repository when the user asked for a focused diff review.

## Review priorities

Check for:

1. Incorrect behavior and broken requirements.
2. Regressions in existing behavior.
3. Security, privacy, or authorization failures.
4. Data corruption, data loss, and unsafe state changes.
5. Error handling and failure paths.
6. Boundary conditions and compatibility.
7. Missing or ineffective tests.
8. Maintainability problems that are likely to cause a concrete defect.

Check whether the implementation matches the stated objective, not just whether it compiles.

## Findings

- Lead with findings, ordered by severity.
- Give the exact file and line range where possible.
- Explain the failure scenario and its consequence.
- Include a concrete correction or mitigation when useful.
- Distinguish confirmed defects from questions that require more evidence.
- Do not invent line numbers or claim a runtime failure that was not reproduced.

If no actionable findings are identified, say so and state the scope and checks performed.

## Review boundaries

- Do not fix findings unless the user asks.
- Avoid style-only comments unless style was part of the requested review or creates a real maintenance problem.
- Do not treat a passing test suite as proof that a change is correct.
- Do not treat a lack of tests as proof that the implementation is broken.
- Do not broaden the review into unrelated refactoring.

## Trigger examples

Use for "review this diff", "review the PR", "look for bugs in these changes", or "assess this patch".

Do not use this skill merely because the user asks you to implement a feature.
