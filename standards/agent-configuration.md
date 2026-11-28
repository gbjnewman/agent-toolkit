# Agent configuration and conventions

Last checked: 2026-11-28.

This document records the main configuration mechanisms and their current locations. Product support changes; verify vendor documentation before relying on a path or feature.

## The different mechanisms

| Mechanism | What it is for | When to use it |
|---|---|---|
| Personal instructions | Defaults that apply across the user's projects | Stable working preferences and general engineering agreements |
| Project instructions | Context and constraints for one repository or directory | Project purpose, build/test commands, architecture, local conventions, boundaries |
| Skills | Reusable, task-specific workflows discovered and loaded when relevant by compatible agents | A repeatable procedure with a clear trigger and useful supporting resources |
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

Claude Code supports AGENTS.md directly from v2.1.277, subject to session and settings behavior. For reliable support across current environments, use v2.1.281 or later and check the Project instructions setting. By default, Claude reads AGENTS.md only when there is no CLAUDE.md, .claude/CLAUDE.md, or CLAUDE.local.md in the working directory or an ancestor. A user-level ~/.claude/CLAUDE.md does not suppress project AGENTS.md loading.

Gemini CLI uses GEMINI.md by default. Its context filename can be configured, including to AGENTS.md. Do not assume it reads AGENTS.md without that configuration.

Cursor and GitHub Copilot support AGENTS.md in their documented agent workflows. Their other instruction mechanisms and precedence rules differ.

## Agent Skills

Agent Skills is an open format. A skill is a directory containing a required SKILL.md file and optional scripts, references, and assets.

The required YAML frontmatter includes:

- **name:** 1–64 characters; lowercase letters, numbers, and hyphens only. It must not start or end with a hyphen, contain consecutive hyphens, or differ from the parent directory name.
- **description:** non-empty and no more than 1024 characters. It describes what the skill does and when the agent should consider using it.

The description is a routing hint. Make it specific enough that the agent can distinguish relevant requests from unrelated ones. Put the actual procedure in the body. Keep detailed reference material in supporting files and load it only when needed.

## Skill directory conventions

There are two related but different layouts:

- In an ordinary application repository, project-local skills commonly live in .agents/skills/ (or the agent's tool-specific equivalent). These are discovered by that agent when it works in the project.
- In a standalone skills repository intended for distribution, use a top-level skills/ directory with one directory per skill. This is the convention recognised by GitHub's gh skill install and gh skill publish commands.

This repository is a standalone skills collection, so its distributable packages live under skills/. The top-level directory also makes the collection straightforward for humans to browse.

## GitHub CLI: gh skill

GitHub's CLI provides commands to search, preview, install, list, update, validate, and publish Agent Skills.

Examples:

~~~powershell
gh skill preview gbjnewman/agent-toolkit coding-style
gh skill install gbjnewman/agent-toolkit --all --agent codex --scope user
gh skill list
gh skill update --all
gh skill publish --dry-run
~~~

The install command can target a supported agent and either user or project scope. It supports Codex, Claude Code, Cursor, Gemini CLI, GitHub Copilot, and many other agent hosts. Use the documented host identifier, such as codex, claude-code, cursor, gemini-cli, or github-copilot.

Installed skills include source-tracking metadata in their frontmatter. GitHub CLI uses this metadata to identify the upstream source and detect updates. Skills can be pinned to a version or commit when reproducibility is more important than automatically following the latest revision.

The gh skill command is currently in public preview and subject to change. GitHub's current documentation requires GitHub CLI 2.90.0 or later.

The publish command validates skills and, when run without --dry-run, can add the agent-skills repository topic, create a version tag, and publish a GitHub release. It is a release operation, not merely a local validation command. Do not publish until a version and release are intended.

## Current instruction locations

These are documented locations, not a guarantee that every client, cloud session, or IDE surface reads every location.

| Tool | Personal instructions | Project instructions |
|---|---|---|
| Codex | ~/.codex/AGENTS.md (or CODEX_HOME/AGENTS.md) | AGENTS.md, including nested files |
| Claude Code | ~/.claude/CLAUDE.md | CLAUDE.md; AGENTS.md is supported subject to version and selection rules |
| Cursor | User Rules in Cursor settings | AGENTS.md or .cursor/rules/*.mdc |
| Gemini CLI | ~/.gemini/GEMINI.md | GEMINI.md by default; configurable context filename |
| GitHub Copilot CLI | ~/.copilot/copilot-instructions.md | AGENTS.md and .github/copilot-instructions.md |

For GitHub Copilot, support varies between the CLI, IDE, GitHub.com, and cloud agent. For Gemini, the default context filename is GEMINI.md. For Claude Code, the AGENTS.md selection rules and version matter. For Cursor, User Rules are configured in the product; they are not simply another universal Markdown file path.

## Skills locations

| Tool | Personal skills | Project skills |
|---|---|---|
| Codex | ~/.agents/skills/ | .agents/skills/ |
| Claude Code | ~/.claude/skills/ | .claude/skills/ |
| Cursor | ~/.agents/skills/ or ~/.cursor/skills/ | .agents/skills/ or .cursor/skills/ |
| Gemini CLI | ~/.gemini/skills/ or ~/.agents/skills/ | .gemini/skills/ or .agents/skills/ |
| GitHub Copilot | ~/.copilot/skills/ or ~/.agents/skills/ | .github/skills/ or .agents/skills/ |

GitHub CLI's gh skill command can choose the destination for supported hosts, so use it rather than manually copying skills to each of these locations.

## Recommended arrangement for this toolkit

1. Keep personal defaults in global/AGENTS.md.
2. Keep each project's own facts and constraints in that project's AGENTS.md.
3. Keep distributable workflows in top-level skills/ using the open SKILL.md format.
4. Keep skill references, scripts, and assets inside the relevant skill directory so the package remains self-contained.
5. Use gh skill to install skills into the appropriate user or project location.
6. Add a tool-specific instruction wrapper only when a real tool requires it.

The Codex PowerShell installer in this repository handles only the personal global AGENTS.md file. GitHub CLI handles skill installation and updates.

## When to add other mechanisms

### Prompts and commands

Do not create a separate command system just to duplicate a skill. Add tool-specific prompts when there is a clear need for an explicit manual entry point or input template that the shared skill format does not meet.

### Subagents

A subagent is a separate agent instance, not just a skill with a role name. Use one when work is genuinely separable, parallelizable, and has a defined output that can be checked. Do not create specialist personas merely to make a system look sophisticated. Delegation adds coordination and verification costs.

### Hooks

Hooks can run shell commands at lifecycle events. They are useful for deterministic actions such as formatting, validating generated files, or blocking a known unsafe operation. They are not a reliable way to make an LLM exercise judgement. Treat hook scripts as executable code and review their side effects.

### MCP

MCP connects the agent to external tools or data. Add a server only for a concrete use case. Prefer an official service-provider server, read its tool definitions, understand what data it sends, and grant the minimum access required. Start read-only where possible. Keep credentials outside the repository.

### Plugins

Plugins are a distribution mechanism for bundles of skills and other capabilities. They are not needed to use ordinary local skills. Consider packaging only after the toolkit contains stable capabilities that are useful to distribute.

## Practical rule

Start with instructions and a small number of useful skills. Add commands, subagents, hooks, MCP servers, or plugins only when an actual workflow demonstrates the need.
