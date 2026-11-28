# Agent Toolkit

A personal, version-controlled collection of instructions, engineering standards, and reusable skills for AI coding agents.

The aim is to make agents work consistently across projects without turning every project into the same architecture or loading a large instruction manual into every session.

## Design

This repository separates four things:

- **Personal instructions** in **global/AGENTS.md**: working agreements that should follow me between projects.
- **Project instructions** in each project's **AGENTS.md**: facts, constraints, commands, and decisions that belong to that repository.
- **Standards** in **standards/**: the longer reference material behind the personal instructions.
- **Skills** in **skills/**: focused, distributable workflows in the open Agent Skills format.

The root **AGENTS.md** applies only when an agent is working in this repository. It is not the global instruction file.

## Skills in this repository

| Skill | Purpose | When to use it |
|---|---|---|
| [coding-style](skills/coding-style/SKILL.md) | Apply documented coding and commenting preferences without overriding local project conventions | When writing or modifying source code |
| [repository-investigation](skills/repository-investigation/SKILL.md) | Conduct a read-only investigation of an existing codebase | Before substantial work in an unfamiliar repository, or when asked to audit it |
| [code-review](skills/code-review/SKILL.md) | Review a proposed change for defects, regressions, and security problems | When asked to review a diff or pull request |
| [implementation-verification](skills/implementation-verification/SKILL.md) | Inspect the final diff and run relevant checks | After implementation, or when asked whether a change works |

Compatible agents can discover and load these skills when relevant; activation behavior depends on the host. They are not a collection of agents or personas.

## Install personal instructions for Codex

From a PowerShell session in the repository:

1. Review **global/AGENTS.md**.
2. Preview the installation:

   ~~~powershell
   .\install\install-codex.ps1 -WhatIf
   ~~~

3. Install:

   ~~~powershell
   .\install\install-codex.ps1
   ~~~

The script copies **global/AGENTS.md** to **$CODEX_HOME/AGENTS.md**, or **~/.codex/AGENTS.md** when CODEX_HOME is unset.

Existing instructions are skipped by default. Use **-Force** only when you intend to replace an existing file; the script backs it up first. This installer currently targets Codex only.

## Install skills

GitHub provides a CLI for installing and managing Agent Skills. This is the preferred way to distribute the skills in this repository rather than maintaining separate installation scripts for each agent.

The **gh skill** command is currently in public preview and subject to change. GitHub's current documentation requires GitHub CLI 2.90.0 or later.

Check the installed CLI:

~~~powershell
gh version
~~~

Preview a skill before installing it:

~~~powershell
gh skill preview gbjnewman/agent-toolkit coding-style
~~~

Install all skills for Codex, at user scope:

~~~powershell
gh skill install gbjnewman/agent-toolkit --all --agent codex --scope user
~~~

Install them into the current repository instead:

~~~powershell
gh skill install gbjnewman/agent-toolkit --all --agent codex --scope project
~~~

The same collection can be installed for other supported agents. For example:

~~~powershell
gh skill install gbjnewman/agent-toolkit --all --agent claude-code --scope user
gh skill install gbjnewman/agent-toolkit --all --agent cursor --scope user
gh skill install gbjnewman/agent-toolkit --all --agent gemini-cli --scope user
gh skill install gbjnewman/agent-toolkit --all --agent github-copilot --scope user
~~~

List and update installed skills:

~~~powershell
gh skill list
gh skill update --all
~~~

The skills live in the top-level **skills/** directory because that is the convention recognised by GitHub's skill installation and publishing commands. They are not automatically active just because this repository is cloned.

## Validate and publish skills

From a local clone, validate the collection without publishing:

~~~powershell
gh skill publish --dry-run
~~~

When the collection is ready to be released, **gh skill publish** can create a versioned GitHub release and add the **agent-skills** repository topic. Publishing creates a public release; do not run it until a version and release are intended.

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
│   └── security.md
├── skills/
│   ├── coding-style/
│   │   ├── SKILL.md
│   │   └── references/
│   ├── repository-investigation/
│   │   └── SKILL.md
│   ├── code-review/
│   │   └── SKILL.md
│   └── implementation-verification/
│       └── SKILL.md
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

The detailed profiles are packaged with the **coding-style** skill in [skills/coding-style/references/](skills/coding-style/references/). The general preference is to preserve an existing codebase's conventions, use readable names, and favour the smallest straightforward implementation that solves the actual problem.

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
