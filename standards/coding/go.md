# Go baseline

This is a language baseline, not a personal Go style profile. There is not yet a representative user-authored Go code sample from which to infer personal conventions.

## Formatting

- Run gofmt on changed Go files.
- Use Go's standard formatting rather than manually imposing another indentation or alignment style.
- Preserve the repository's existing file and package organisation.

## Project conventions

- Read the project's AGENTS.md and inspect nearby Go files before editing.
- Follow the project's established package, naming, error-handling, and testing conventions.
- Use standard Go idioms and the standard library where they are sufficient.
- Do not infer a personal preference for panic, interfaces, generics, package layout, or test structure without better evidence.

## Verification

Use the test and build commands documented by the project. For ordinary Go module repositories, go test ./... is a useful broad test command when it matches the repository's layout and dependencies.
