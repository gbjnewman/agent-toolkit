# C and C++ observations

Evidence: limited. The inspected sample is sdl3_app_base/code/main.cpp, a small SDL window program. These observations are not enough to define a complete C++ architecture or design philosophy.

## Formatting observed

- Four-space indentation.
- Allman-style braces, with the opening brace on a new line.
- Pointer declarations use the form Type *name.
- Longer function calls place arguments on separate lines.
- Names are generally descriptive; standard short names such as argc, argv, and event are used where conventional.

The inspected CMake file also uses uppercase section comments to separate major configuration areas.

## What is not established

This sample does not establish a universal preference for:

- Object-oriented or procedural design.
- RAII or manual resource management.
- Header-only or single-translation-unit organisation.
- A particular build system.
- A particular memory-management strategy.
- A particular module or dependency architecture.

Keep such requirements in the relevant project's AGENTS.md. Do not transfer constraints from one C/C++ project to another without explicit instruction.
