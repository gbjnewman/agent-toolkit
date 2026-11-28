---
name: implementation-verification
description: Verify a code change by inspecting the final diff and running relevant project checks. Use after implementation or when the user asks whether a change works or is ready.
---

# Implementation verification

Establish what the change actually does and what has been verified. Do not report success based on intention or plausibility.

## 1. Inspect the final state

- Read the applicable project instructions.
- Inspect the complete diff, not only the last edited file.
- Check for unrelated changes, accidental generated files, missing files, and stale comments.
- Confirm that the implementation matches the requested behavior.

## 2. Identify relevant checks

Use the repository's documented build and test commands first.

Choose checks proportionate to the change:

- Unit tests for changed logic.
- Integration tests for changed boundaries.
- Formatting and static analysis where the project uses them.
- Build checks for affected targets.
- Runtime or UI checks when a test suite cannot establish the behavior.

Run focused checks before broader suites when that is efficient.

## 3. Control side effects

- Do not deploy, publish, release, migrate production data, or contact external systems as part of ordinary verification.
- Do not run destructive test or cleanup commands without understanding their effect.
- Do not access credentials or production systems unless explicitly authorized.
- If a check requires network access, paid services, or external state, identify that before proceeding.

## 4. Handle failures honestly

- Preserve and report the first meaningful failure.
- Diagnose failures relevant to the change.
- Distinguish a failure caused by the patch from an existing environment or repository problem.
- Do not suppress, skip, or rewrite a failing test merely to obtain a green result.
- Do not claim that a test ran if it was only inspected.

## 5. Report

Use clear status categories:

- **Passed:** the command ran and completed successfully.
- **Failed:** the command ran and reported a failure.
- **Blocked:** the check could not be run because of an identified blocker.
- **Not run:** the check was not attempted.

List the exact commands and summarize the results. State what remains unverified.

## Trigger examples

Use after an implementation, before a handoff, or when asked "does it work?", "test this", or "is this ready?".

Do not use this skill to perform a code review without running checks; use code-review for a read-only review.
