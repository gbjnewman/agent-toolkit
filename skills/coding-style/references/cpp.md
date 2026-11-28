# C and C++

## Formatting

- Use Allman-style braces: place the opening brace on a new line.
- Prefer tabs for indentation unless the project already uses another consistent convention.
- Use descriptive names. Follow the project's naming and capitalization conventions rather than imposing one universal case style.
- Break long function declarations, calls, and argument lists across lines when it improves readability.
- Use section comments to separate major areas in longer files, not as decoration.

## Design

- Keep implementations direct and understandable.
- Prefer straightforward control flow over clever compression.
- Do not introduce classes, inheritance, templates, or additional abstraction layers without a concrete reason.
- Do not assume a universal preference for procedural or object-oriented design.
- Memory management, RAII, ownership conventions, header organisation, translation-unit structure, and build systems are project decisions. Follow the current project's explicit requirements.
