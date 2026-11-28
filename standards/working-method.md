# Working method

This document describes the preferred method for engineering work. It is a default process, not a requirement to turn every small change into a formal project.

## 1. Establish the objective

Identify:

- The result the user wants.
- The scope of the current repository or workstream.
- What must remain unchanged.
- Any constraints, acceptance criteria, or external dependencies.

Do not assume that the latest sentence replaces all earlier requirements. Reconcile the current request with the relevant project context.

## 2. Audit before acting

For an existing repository, inspect the relevant state before proposing a solution:

- Current branch and working-tree changes.
- Applicable AGENTS.md and other project instructions.
- README and relevant design or decision documents.
- Directory structure and the files involved.
- Build configuration, dependencies, tests, and CI where relevant.
- Recent changes when history could explain the current state.

Do not treat a plan or README as proof that the implementation matches it. Check the code and actual behavior.

## 3. Establish evidence and uncertainty

Classify important statements as:

- **Verified:** directly supported by code, output, documentation, or a reliable source.
- **Inferred:** the best explanation of available evidence, but not directly established.
- **Assumed:** temporarily accepted because evidence is missing.
- **Recommended:** a judgement about what should be done.

Record material gaps. Ask the user only when a missing fact cannot reasonably be established and would change the decision.

## 4. Choose the smallest adequate approach

- Prefer the smallest working change that meets the requirement.
- Avoid designing for hypothetical future scale before there is evidence it is needed.
- Reuse the project's existing structure and dependencies where reasonable.
- Add an abstraction when it removes real duplication, clarifies a stable boundary, or solves a demonstrated problem.
- Keep optional improvements separate from required work.
- Do not quietly broaden the task.

For larger work, state the proposed stages and stop at the agreed boundary.

## 5. Implement in bounded steps

- Make related changes together.
- Keep changes reviewable.
- Preserve unrelated user modifications.
- Avoid destructive commands and external side effects without authorization.
- If implementation reveals a material assumption was wrong, stop and explain the issue rather than silently changing the objective.

## 6. Verify behavior

Verification should be proportional to risk and scope:

1. Inspect the final diff.
2. Run the narrowest relevant test or check.
3. Run broader project checks when useful and feasible.
4. Exercise the actual program or interface when tests alone cannot establish the requested behavior.
5. Inspect generated files and outputs when relevant.

Do not invent test results. If a check cannot be run, say why and identify what remains unverified.

## 7. Report the result

A useful handoff states:

- What changed.
- Why the change was made.
- Which files were affected.
- Which commands and tests were run, with their results.
- What was not verified.
- Any remaining decision or action required from the user.

## Research work

For technical or factual research:

- Prefer primary documentation, specifications, source code, and original research.
- Use secondary commentary to add context, not to replace primary evidence.
- Check publication dates and whether a source describes current behavior.
- Distinguish a documented feature from an observed convention or an author's opinion.
- Cite material claims and state important limitations.
