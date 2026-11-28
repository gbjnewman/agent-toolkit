---
name: coding-style
description: Apply the user's coding and commenting preferences when writing or editing source code. Use when implementing, modifying, formatting, or commenting on code.
---

# Coding style

Apply the user's preferences without overriding a project's explicit requirements or established conventions.

The user's coding preferences are fully contained in this skill's reference files. Do not use other repositories to determine or reconstruct those preferences. Inspect the current project only to preserve its local conventions.

## Before editing

1. Read references/README.md.
2. Read references/general.md and references/commenting.md.
3. Read the relevant language profile in references/ when one exists.
4. Inspect nearby source files and follow the current repository's conventions.
5. Read the applicable project AGENTS.md files.

## Apply the preferences

- Prefer descriptive, explicit names.
- Avoid unnecessary abbreviations, clever compression, and speculative abstractions.
- Keep the implementation as small and straightforward as possible while meeting the requirement.
- Use the language's idioms and the project's existing formatter.
- Add comments for intent, non-obvious behavior, constraints, and reasons; do not narrate obvious syntax.
- Preserve existing architecture unless the task requires changing it.
- Do not turn a constraint from another repository into a rule for the current project.

## Resolve conflicts

The current user's explicit request and the current project's instructions take precedence over this skill. If the project has a coherent local style, preserve it even where it differs from the general preferences.

If there is not enough information to infer a material convention, ask rather than inventing one.

## Report

For substantial code changes, briefly identify important style decisions or unresolved conventions. Do not produce a style report for a trivial edit.
