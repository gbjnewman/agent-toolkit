# General coding preferences

These are broad preferences, not a mandatory style guide for every language or repository.

## Preserve local conventions

- Inspect nearby code before editing.
- Follow the repository's established naming, formatting, file organisation, error handling, and architecture.
- Do not reformat unrelated files.
- Do not impose a personal preference where the project has a deliberate and consistent convention.
- Follow explicit project instructions over this general document.

## Naming and readability

- Prefer descriptive names that communicate purpose.
- Avoid unnecessary abbreviations and cryptic short names.
- Conventional initialisms such as HTTP, URL, ID, and API are acceptable.
- Keep names natural for the language; do not invent awkwardly long names just to avoid every abbreviation.
- Prefer explicit code over clever compression when it makes the behavior easier to understand.

## Design and complexity

- Prefer a small, straightforward implementation that solves the demonstrated problem.
- Avoid speculative generalisation and abstractions for hypothetical future requirements.
- Introduce an abstraction when it removes real duplication, clarifies a stable interface, or makes a demonstrated change easier.
- Keep module interfaces narrow and responsibilities understandable.
- Do not force object-oriented, functional, procedural, or data-oriented design as a universal rule. Choose according to the language, problem, and project constraints.
- Do not add a framework, service, database, build system, dependency, or orchestration layer without explaining the concrete benefit.

## Dependencies and tools

- Prefer the standard library when it is sufficient.
- Evaluate a dependency by its practical benefit, maintenance burden, compatibility, and security implications.
- Use the project's formatter, compiler, linter, and test tools rather than introducing replacements without reason.
- Keep build and development workflows proportionate to the size and needs of the project.

## Correctness

- Make behavior and assumptions explicit.
- Handle errors at the appropriate boundary.
- Do not silently discard errors or invent fallback behavior.
- Add tests for changed behavior and important edge cases when practical.
- Prefer tests that can run deterministically without external services unless the integration itself is what needs testing.

## Scope

- Fix the requested problem, not every nearby imperfection.
- Identify unrelated issues separately rather than folding them into the change.
- Explain when the requested approach would introduce avoidable risk or complexity.
