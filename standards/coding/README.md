# Coding standards

These standards describe preferences and conventions that can reasonably be reused across projects. They are not a substitute for the instructions or established style of the repository being changed.

## Evidence levels

- **Repeated preference:** supported by explicit instructions across multiple conversations or projects.
- **Observed convention:** visible in an inspected source file.
- **Limited sample:** observed in a small sample; do not generalize beyond what it demonstrates.
- **Not established:** there is not enough evidence to write a reliable language-specific rule.

## Profiles

| Profile | Evidence | What it covers |
|---|---|---|
| General | Repeated preference | Readability, simplicity, existing project conventions, scope control |
| Commenting | Observed in Vimscript, CMake, and Windows batch examples | Comment purpose, tone, grouping, and density |
| C++ | Limited sample in sdl3_app_base | Formatting observations only; no general architecture rule |
| Vimscript | Observed in dotfiles | Variable scope, continuation layout, and comment grouping |
| Go | No representative user-authored sample confirmed | Go tooling baseline only; no personal style rules asserted |

## Important boundary

A preference from one project is not automatically a global language rule. For example, a particular project's constraints on translation units, headers, object-oriented features, memory management, build scripts, or dependencies remain project-specific unless explicitly promoted to a general preference.

When working in an existing repository:

1. Read its AGENTS.md and relevant documentation.
2. Inspect nearby source files.
3. Preserve the local conventions if they are coherent.
4. Apply these general preferences only where they do not conflict with project requirements.
5. Ask when a material style or architecture decision cannot be inferred.
