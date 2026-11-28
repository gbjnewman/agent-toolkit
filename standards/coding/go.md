# Go conventions

Evidence: the inspected media-acquisition source, its tests, and its README. This is an initial profile, not a claim that every Go project should use the same design.

## Formatting

- Run gofmt on changed Go files.
- Use Go's normal tab-based formatting.
- Preserve the repository's existing file and package organisation.

## Naming and declarations

- Use descriptive lower-camel-case names for unexported identifiers.
- Use Go's conventional initialism casing, such as ID and URL.
- Use structs with explicit fields and JSON tags when mapping external data.
- Prefer clear, concrete types over unnecessary generic wrappers.

## Errors and boundaries

- Return errors from reusable helpers when the caller can reasonably handle them.
- Handle fatal errors at the program boundary.
- Do not infer that panic is the preferred general error-handling style merely because the inspected small command-line example uses it in main.
- Set appropriate timeouts for network clients and handle non-success HTTP responses.

## Tests

The inspected tests use the standard testing package and temporary directories. Prefer tests that are deterministic and do not require Steam or another external service when the behavior can be tested locally.

Run the repository's documented test command. For Go packages, go test ./... is a useful broad check when it matches the repository's layout and dependencies.

## Comments

The inspected source uses section banners for major groups and short comments before logical blocks. See commenting.md for the broader commenting preferences.
