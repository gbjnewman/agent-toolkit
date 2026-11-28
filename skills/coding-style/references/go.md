# Go

## Formatting

- Run gofmt on changed Go files.
- Use Go's standard formatting rather than manually imposing another indentation or alignment style.
- Preserve the repository's existing file and package organisation.

## Code conventions

- Use standard Go naming and package conventions.
- Prefer descriptive names while following normal Go conventions for receivers and short-lived local variables.
- Return errors to the appropriate caller and handle them at the right boundary.
- Do not use panic for ordinary, expected failure paths.
- Prefer standard-library functionality when it is sufficient.
- Follow the project's established package, error-handling, and testing conventions.

## Verification

Use the build and test commands documented by the project. For ordinary Go module repositories, go test ./... is a useful broad test command when it matches the repository's layout and dependencies.
