---
name: coding-style
description: Apply the user's documented coding and commenting preferences when writing or editing source code. Use when implementing, modifying, formatting, or commenting on code.
---

# Coding style

Apply the user's preferences without overriding a project's explicit requirements or established conventions.

## Before editing

Resolve the standards references relative to this skill directory:

1. First check ../../standards/ for the standards directory. This is the location used by the personal Codex installation.
2. If it is not present, check ../../../standards/. This is the location when the skill is loaded from a repository's .agents/skills/ or .claude/skills/ directory.
3. Read the coding README, general preferences, commenting conventions, and the relevant language profile.
4. Inspect nearby source files and follow the current repository's conventions.
5. Read the applicable project AGENTS.md files.

If neither standards location exists, do not invent the contents. Use the current repository's documented conventions or ask when a material preference is unclear.

## Apply the standards

- Prefer descriptive, explicit names.
- Avoid unnecessary abbreviations, clever compression, and speculative abstractions.
- Keep the implementation as small as reasonably possible while meeting the requirement.
- Use the language's idioms and the project's existing formatter.
- Add comments for intent, non-obvious behavior, constraints, and reasons; do not narrate obvious syntax.
- Preserve existing architecture unless the task requires changing it.
- Do not turn a constraint from another repository into a rule for the current project.

## Resolve conflicts

The current user's explicit request and the current project's instructions take precedence over this skill. If the project has a coherent local style, preserve it even where it differs from the general profile.

If there is not enough evidence to infer a material convention, ask rather than inventing one.

## Report

For substantial code changes, briefly identify any important style decisions or unresolved conventions. Do not produce a style report for a trivial edit.
