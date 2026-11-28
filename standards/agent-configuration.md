# Agent configuration

This document lists the instruction and skill locations used by the main coding-agent tools.

## Instruction files

AGENTS.md is a plain-Markdown convention for coding-agent instructions. Use it for concise project context, constraints, local conventions, and build or test commands.

Keep personal defaults separate from project instructions:

- Personal instructions contain preferences that should follow the user between projects.
- Project instructions contain facts, constraints, commands, and decisions that belong to one repository.
- Tool-specific instruction files are only needed when a tool requires a different filename or format.

| Tool | Personal instructions | Project instructions |
|---|---|---|
| Codex | ~/.codex/AGENTS.md or CODEX_HOME/AGENTS.md | AGENTS.md, including nested files |
| Claude Code | ~/.claude/CLAUDE.md | CLAUDE.md; AGENTS.md support depends on version, settings, and instruction-file precedence |
| Cursor | User Rules in Cursor settings | AGENTS.md or .cursor/rules/*.mdc |
| Gemini CLI | ~/.gemini/GEMINI.md | GEMINI.md by default; the context filename is configurable |
| GitHub Copilot CLI | ~/.copilot/copilot-instructions.md | AGENTS.md and .github/copilot-instructions.md |

Support differs between product surfaces. Do not assume that an IDE, CLI, cloud agent, and website load identical instruction files.

## Agent Skills

A skill is a directory containing a required SKILL.md file and optional supporting files such as references, scripts, and assets.

The YAML frontmatter in SKILL.md must include:

- **name:** 1–64 characters; lowercase letters, numbers, and hyphens only. It must match the parent directory name.
- **description:** non-empty and no more than 1024 characters. It should explain what the skill does and when the agent should use it.

Keep the skill focused. Put the activation description in the frontmatter and the procedure in the body. Keep supporting files inside the skill directory and reference them relative to SKILL.md.

## Skill locations

| Tool | Personal skills | Project skills |
|---|---|---|
| Codex | ~/.agents/skills/ | .agents/skills/ |
| Claude Code | ~/.claude/skills/ | .claude/skills/ |
| Cursor | ~/.agents/skills/ or ~/.cursor/skills/ | .agents/skills/ or .cursor/skills/ |
| Gemini CLI | ~/.gemini/skills/ or ~/.agents/skills/ | .gemini/skills/ or .agents/skills/ |
| GitHub Copilot | ~/.copilot/skills/ or ~/.agents/skills/ | .github/skills/ or .agents/skills/ |

Use the tool's documented installation command when it manages skill installation itself.

## GitHub CLI

GitHub CLI provides the gh skill commands for previewing, installing, listing, updating, validating, and publishing skills. Use GitHub CLI 2.106.0 or later.

~~~powershell
gh skill preview gbjnewman/agent-toolkit coding-style
gh skill install gbjnewman/agent-toolkit --all --agent codex --scope user
gh skill list
gh skill update --dry-run
gh skill publish --dry-run
~~~

The gh skill commands are in public preview and may change. Publishing without --dry-run creates a public GitHub release. Do not publish until a version and release are intended.

## This toolkit

- Keep personal working instructions in global/AGENTS.md.
- Keep project-specific facts and constraints in each project's AGENTS.md.
- Keep reusable workflows in top-level skills/, with all supporting files inside the relevant skill directory.
- Use the Codex installer for the personal global AGENTS.md file.
- Use GitHub CLI to install and update the distributable skills.
