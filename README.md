# Agent Toolkit

A personal, version-controlled collection of instructions, engineering standards, and reusable workflows for AI coding agents.

The aim is to make agents work consistently across projects without turning every project into the same architecture or loading a large instruction manual into every session.

## Design

This repository separates four things:

- **Personal instructions** in **global/AGENTS.md**: working agreements that should follow me between projects.
- **Project instructions** in each project's **AGENTS.md**: facts, constraints, commands, and decisions that belong to that repository.
- **Standards** in **standards/**: the longer reference material behind the personal instructions.
- **Skills** in **.agents/skills/**: focused, on-demand workflows in the open Agent Skills format.

The root **AGENTS.md** applies only when an agent is working in this repository. It is not the global instruction file.

## Current scope

- Codex is the first installation target.
- Skills use the open **SKILL.md** format and are kept as tool-independent as practical.
- Tool-specific locations and limitations are documented in [Agent configuration](standards/agent-configuration.md).
- The installation script targets Windows PowerShell and respects **CODEX_HOME**.
- There are no MCP server definitions, automatic hooks, credentials, custom subagents, or agent orchestration in this repository.

Those capabilities can be added later when a real workflow justifies them.

## Install for Codex

From a PowerShell session in the repository:

1. Review [the personal instructions](global/AGENTS.md) and the skills.
2. Preview the installation:

   ~~~powershell
   .\install\install-codex.ps1 -WhatIf
   ~~~

3. Install:

   ~~~powershell
   .\install\install-codex.ps1
   ~~~

The script installs:

| Source | Destination |
|---|---|
| **global/AGENTS.md** | **$CODEX_HOME/AGENTS.md**, or **~/.codex/AGENTS.md** when CODEX_HOME is unset |
| **.agents/skills/** | **~/.agents/skills/** |
| **standards/** | **~/.agents/standards/** |

The standards directory is copied because the skills refer to it using paths relative to their own directories.

Existing destinations are skipped by default. Use **-Force** only when you intend to replace an existing destination. The script moves replaced destinations to timestamped backup paths first. It does not remove unrelated skills or configuration.

This script does not configure Claude Code, Cursor, Gemini CLI, or GitHub Copilot. See [Agent configuration](standards/agent-configuration.md) for their supported locations.

## Repository layout

~~~text
agent-toolkit/
├── AGENTS.md
├── README.md
├── global/
│   └── AGENTS.md
├── standards/
│   ├── agent-configuration.md
│   ├── working-method.md
│   ├── security.md
│   └── coding/
│       ├── README.md
│       ├── general.md
│       ├── commenting.md
│       ├── cpp.md
│       ├── go.md
│       └── vimscript.md
├── .agents/
│   └── skills/
│       ├── coding-style/
│       ├── repository-investigation/
│       ├── code-review/
│       └── implementation-verification/
├── templates/
│   └── AGENTS.md
├── install/
│   └── install-codex.ps1
└── docs/
    └── sources.md
~~~

## Coding standards: evidence, not guesswork

The initial coding observations are based on examples in existing repositories:

- C++ formatting: [sdl3_app_base/code/main.cpp](https://github.com/gbjnewman/sdl3_app_base/blob/main/code/main.cpp).
- CMake and section comments: [sdl3_app_base/CMakeLists.txt](https://github.com/gbjnewman/sdl3_app_base/blob/main/CMakeLists.txt).
- Vimscript: [dotfiles/vim/.vim/vimrc](https://github.com/gbjnewman/dotfiles/blob/main/vim/.vim/vimrc).
- Windows batch and comments: [dotfiles/cmd/bat/alias.bat](https://github.com/gbjnewman/dotfiles/blob/main/cmd/bat/alias.bat).
- Neovim configuration: [dotfiles/neovim/init.vim](https://github.com/gbjnewman/dotfiles/blob/main/neovim/init.vim).

The profiles distinguish observed formatting from broader preferences. They do not turn project-specific architecture decisions into universal rules. The C++ profile records only the limited conventions supported by the inspected sample. There is not yet a representative user-authored Go sample from which to derive a personal Go style.

The general preference is to preserve an existing codebase's conventions, use readable names, and favour the smallest straightforward implementation that solves the actual problem. See [coding standards](standards/coding/README.md).

## How the collection should evolve

Add a global instruction only when it is genuinely useful across projects. Put project-specific facts and decisions in that project's own instruction file. Add a skill when a repeatable workflow has a clear trigger and a useful procedure.

Before adding a skill:

1. Identify the task it is meant to handle.
2. Define when it should and should not activate.
3. Separate model judgement from deterministic checks that belong in scripts or tests.
4. Include only the references and scripts it needs.
5. Test it with representative requests, including requests that should not trigger it.

Review imported skills and scripts before using them. A skill is executable guidance, not automatically trusted code.

## Research and maintenance

The sources behind the conventions are collected in [docs/sources.md](docs/sources.md). Tool support changes; verify the relevant vendor documentation before changing installation paths or relying on a feature.

This repository is intended to demonstrate a practical engineering approach to agent-assisted development as well as to provide reusable files. It is not an attempt to game automated recruitment systems.

## Licence

No licence has been selected yet. Public visibility does not by itself grant permission to reuse this material.
