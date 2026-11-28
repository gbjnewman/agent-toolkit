# AGENTS.md

## Purpose

This repository contains personal instructions, coding standards, and reusable skills for AI coding agents. It is configuration and documentation, not an application.

## Keep the layers separate

- **global/AGENTS.md** contains personal working agreements intended to apply across projects.
- **standards/** contains the longer reference material behind those agreements.
- **.agents/skills/** contains focused workflows using the Agent Skills format.
- **templates/AGENTS.md** is a starting point for project-specific instruction files.
- This root **AGENTS.md** governs work on this repository only.

Do not move project-specific requirements into the global instructions. Do not copy decisions from one of the user's other repositories into this repository unless they are genuinely general preferences.

## Editing rules

- Inspect the existing file and its references before changing it.
- Distinguish observed conventions from inferred preferences and unconfirmed assumptions.
- Keep the always-loaded instructions concise. Put detailed procedures in skills or reference documents.
- Keep skills focused. Each skill must have valid YAML frontmatter with a name matching its directory and a useful description.
- Use relative references that work both in this repository and after the documented Codex installation.
- Verify links, file paths, and installation destinations after changing them.
- Do not add hooks, MCP servers, plugins, custom subagents, or orchestration without a concrete use case and explicit approval.
- Never add credentials, tokens, passwords, private data, or machine-specific paths.

## Validation

For changes to skills, check the Agent Skills frontmatter requirements and test both a request that should activate the skill and one that should not.

For changes to the installer, inspect the PowerShell script and preview it with -WhatIf on Windows PowerShell before using it to change the user's home directory.

Do not claim a check passed unless it was actually run. Report checks that were not run.
