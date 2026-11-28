# AGENTS.md

## Purpose

This repository contains personal instructions, coding preferences, and reusable skills for AI coding agents. Treat its files as the current configuration.

## Structure

- **global/AGENTS.md** contains personal working instructions for use across projects.
- **standards/** contains supporting instructions and reference material.
- **skills/** contains reusable, distributable Agent Skills.
- **templates/AGENTS.md** is a starting point for project-specific instructions.
- **install/** contains the Codex global-instructions installer.
- This root **AGENTS.md** applies only when working in this repository.

## Rules

- Keep the toolkit self-contained. Do not link to or depend on files in other repositories.
- Keep current preferences and instructions in their relevant files. Do not add provenance records, research logs, or change histories.
- Keep global preferences separate from project-specific requirements.
- Keep always-loaded instructions concise. Put task-specific procedures in skills.
- Keep each skill self-contained. Supporting files must live inside that skill's directory and be referenced relative to its SKILL.md.
- Follow the existing arrangement unless there is a concrete reason to change it.
- Do not add hooks, MCP servers, plugins, custom subagents, or orchestration without a concrete use case and explicit approval.
- Never add credentials, tokens, passwords, private data, or machine-specific paths.

## Validation

- For skill changes, check the Agent Skills frontmatter and supporting-file paths.
- Validate the collection with `gh skill publish --dry-run` using GitHub CLI 2.106.0 or later. This validates without publishing.
- For changes to the Codex installer, inspect the PowerShell script and preview it with `-WhatIf` on Windows before using it to change the user's home directory.
- Do not claim a check passed unless it was actually run. Report checks that were not run.
