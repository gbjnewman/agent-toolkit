# Agent configuration and conventions

Last checked: 2026-11-28.

This document records the main configuration mechanisms and their current locations. Product support changes; verify vendor documentation before relying on a path or feature.

## The different mechanisms

| Mechanism | What it is for | When to use it |
|---|---|---|
| Personal instructions | Defaults that apply across the user's projects | Stable working preferences and general engineering agreements |
| Project instructions | Context and constraints for one repository or directory | Project purpose, build/test commands, architecture, local conventions, boundaries |
| Skills | Reusable, task-specific workflows loaded when relevant | A repeatable procedure with a clear trigger and useful supporting resources |
| Prompts or commands | Reusable task templates or explicit entry points | A prompt that is useful to invoke manually and is specific to a tool |
| Subagents | Separate agent instances with delegated work and context | Independent tasks that can be performed in parallel and reviewed separately |
| Hooks | Scripts run at defined agent lifecycle events | Deterministic checks or guardrails that must run at a specific point |
| MCP | Protocol for connecting agents to external tools and data | A concrete workflow needs an external service or capability |
| Plugins | Installable packages that can bundle skills, tools, MCP configuration, hooks, and other assets | Distribution of a tested set of capabilities |

Do not use one mechanism to solve a different problem. A skill describes a workflow; it does not provide authenticated access to an external service. MCP provides tools; it does not by itself explain the workflow. A hook executes at a lifecycle event; it is not a substitute for model judgement.

## AGENTS.md

AGENTS.md is an open, plain-Markdown convention for instructions to coding agents. It does not require YAML frontmatter or a prescribed schema.

It complements README.md:

- README.md explains the project to people evaluating or using it.
- AGENTS.md gives an agent the context and working instructions it needs before changing the project.

Use AGENTS.md for concise, durable instructions: project purpose, important paths, build and test commands, local conventions, constraints, and where to find deeper documentation.

Codex supports a global file at ~/.codex/AGENTS.md (or CODEX_HOME/AGENTS.md) and repository-level files from the repository root down to the working directory. More specific instructions are added later in the instruction chain. Keep the global file concise because it is loaded across projects.

Claude Code supports AGENTS.md directly in current versions, but its default selection behavior matters: when a CLAUDE.md or CLAUDE.local.md exists in the working directory or an ancestor, Claude reads the CLAUDE.md files instead of AGENTS.md unless configured otherwise. Direct AGENTS.md support requires Claude Code v2.1.277 or later. Check the active Project instructions setting.

Gemini CLI uses GEMINI.md by default. Its context filename can be configured, including to AGENTS.md. Do not assume it reads AGENTS.md without that configuration.

Cursor and GitHub Copilot support AGENTS.md in their documented agent workflows. Their other instruction mechanisms and precedence rules differ.

## Agent Skills

Agent Skills is an open format. A skill is a directory containing a required SKILL.md file and optional scripts, references, and assets.

The required YAML frontmatter includes:

- name: lowercase letters, numbers, and hyphens; it must match the skill directory name.
- description: what the skill does and when it should be considered.

The description is a routing hint. Make it specific enough that the agent can distinguish relevant requests from unrelated ones. Put the actual procedure in the body. Keep detailed reference material in supporting files and load it only when needed.

A common cross-tool location is .agents/skills/. Codex, Cursor, Gemini CLI, and GitHub Copilot support this location in documented contexts. Claude Code's native locations are .claude/skills/ and ~/.claude/skills/. The SKILL.md format is portable; installation paths and optional frontmatter features are not identical across tools.

## Current location matrix

These are documented locations, not a guarantee that every client, cloud session, or IDE surface reads every location.

| Tool | Personal instructions | Project instructions | Personal skills | Project skills |
|---|---|---|---|---|
| Codex | ~/.codex/AGENTS.md (or CODEX_HOME/AGENTS.md) | AGENTS.md, including nested files | ~/.agents/skills/ | .agents/skills/ |
| Claude Code | ~/.claude/CLAUDE.md | CLAUDE.md; AGENTS.md is supported subject to version and selection rules | ~/.claude/skills/ | .claude/skills/ |
| Cursor | User Rules in Cursor settings | AGENTS.md or .cursor/rules/*.mdc | ~/.agents/skills/ or ~/.cursor/skills/ | .agents/skills/ or .cursor/skills/ |
| Gemini CLI | ~/.gemini/GEMINI.md | GEMINI.md by default; configurable context filename | ~/.gemini/skills/ or ~/.agents/skills/ | .gemini/skills/ or .agents/skills/ |
| GitHub Copilot CLI | ~/.copilot/copilot-instructions.md | AGENTS.md and .github/copilot-instructions.md | ~/.copilot/skills/ or ~/.agents/skills/ | .github/skills/ or .agents/skills/ |

For GitHub Copilot, support varies between the CLI, IDE, GitHub.com, and cloud agent. For Gemini, the default context filename is GEMINI.md. For Claude Code, the AGENTS.md selection rules and version matter. For Cursor, User Rules are configured in the product; they are not simply another universal Markdown file path.

## Recommended arrangement for this toolkit

1. Keep personal defaults in global/AGENTS.md.
2. Keep each project's own facts and constraints in that project's AGENTS.md.
3. Keep reusable workflows in .agents/skills/ using the open SKILL.md format.
4. Keep longer reference material in standards/ and link to it from the relevant skill.
5. Install personal skills into the tool's documented user-level skill directory.
6. Add a tool-specific wrapper only when a real tool requires it.

The Codex installer in this repository is deliberately limited to Codex. It installs the global instructions to CODEX_HOME/AGENTS.md, skills to ~/.agents/skills/, and the standards they reference to ~/.agents/standards/.

## When to add other mechanisms

### Prompts and commands

Do not create a separate command system just to duplicate a skill. Add tool-specific prompts when there is a clear need for an explicit manual entry point or input template that the shared skill format does not meet.

### Subagents

A subagent is a separate agent instance, not just a skill with a role name. Use one when work is genuinely separable, parallelizable, and has a defined output that can be checked. Do not create specialist personas merely to make a system look sophisticated. Delegation adds coordination and verification costs.

### Hooks

Hooks can run shell commands at lifecycle events. They are useful for deterministic actions such as formatting, validating generated files, or blocking a known unsafe operation. They are not a reliable way to make an LLM exercise judgement. Treat hook scripts as executable code and review their side effects.

### MCP

MCP connects the agent to external tools or data. Add a server only for a concrete use case. Prefer an official service-provider server, read its tool definitions, understand what data it receives, and grant the minimum access required. Start read-only where possible. Keep credentials outside the repository.

### Plugins

Plugins are a distribution mechanism for bundles of skills and other capabilities. They are not needed to use ordinary local skills. Consider packaging only after the toolkit contains stable capabilities that are useful to distribute.

## Practical rule

Start with instructions and a small number of useful skills. Add commands, subagents, hooks, MCP servers, or plugins only when an actual workflow demonstrates the need.
