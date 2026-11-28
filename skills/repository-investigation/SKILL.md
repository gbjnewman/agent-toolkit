---
name: repository-investigation
description: Investigate or audit an existing software repository before making changes. Use when asked to understand a codebase, assess its structure or risks, or establish the current state before implementation.
---

# Repository investigation

Perform a read-only investigation unless the user separately authorizes changes.

## 1. Establish the target

- Confirm the repository and branch.
- Inspect the working-tree state where available.
- Identify the requested scope and the question the investigation must answer.
- Do not import assumptions or decisions from another repository.

## 2. Read the repository's instructions

Inspect applicable AGENTS.md files and any tool-specific instruction files that are relevant. Read the README and project documentation that explain the system.

## 3. Inspect the implementation

Choose inspection steps based on the objective. Common areas include:

- Top-level directory structure.
- Entry points and execution flow.
- Important modules and their interfaces.
- Build scripts and configuration.
- Dependencies and version constraints.
- Tests and test coverage relevant to the objective.
- CI workflows and release/deployment mechanisms.
- Configuration, data formats, and external integrations.
- Recent commits when history may explain a decision or regression.

Do not inspect every file indiscriminately. Follow the relevant execution path and expand the investigation when evidence requires it.

## 4. Evaluate evidence

For each material finding:

- State what was observed.
- Identify the file and relevant line or symbol where possible.
- Explain why it matters.
- Distinguish a defect from a risk, limitation, or optional improvement.
- State confidence and missing evidence where relevant.

Do not report a feature as implemented merely because it appears in a plan or README. Verify it in code or runtime output.

## 5. Report

Organize the result by importance:

1. Correctness, security, data-loss, or reliability issues.
2. Build, test, compatibility, and release issues.
3. Maintainability concerns that have a concrete consequence.
4. Optional improvements.

Give a concise description of the repository's structure and execution flow when that helps answer the question.

## Boundaries

- Do not modify files during an investigation.
- Do not run destructive commands, deploy, publish, or contact external services unless authorized.
- Do not broaden a focused audit into a general redesign.
- If a conclusion depends on unavailable files, runtime behavior, or external systems, state the limitation.

## Trigger examples

Use this skill for requests such as:

- "Audit this repository."
- "Tell me how this program works."
- "Check the current implementation against the TODO list."
- "What are the risks in this codebase?"
- "Before changing this, establish what is already there."

Do not use it for a trivial edit to a file whose relevant context is already known.
