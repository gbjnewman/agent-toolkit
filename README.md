# Agent Toolkit

Personal configuration for AI coding agents: shared instructions, coding preferences, reusable skills, and installation files.

The aim is to make agents work consistently across projects without forcing every project into the same architecture or loading detailed instructions into every session.

## Structure

- **global/AGENTS.md** — personal working instructions intended to apply across projects.
- **standards/** — supporting instructions for working methods, security, and agent configuration.
- **skills/** — focused, reusable workflows in the Agent Skills format.
- **templates/AGENTS.md** — a starting point for project-specific instructions.
- **install/** — the installer for Codex global instructions.

The root **AGENTS.md** applies only when an agent is working in this repository.

## Skills

| Skill | Purpose |
|---|---|
| [coding-style](skills/coding-style/SKILL.md) | Apply coding and commenting preferences while respecting project conventions |
| [repository-investigation](skills/repository-investigation/SKILL.md) | Investigate or audit an existing repository |
| [code-review](skills/code-review/SKILL.md) | Review a proposed change for defects, regressions, and security problems |
| [implementation-verification](skills/implementation-verification/SKILL.md) | Inspect an implementation and run relevant checks |

Compatible agents can discover and load these skills when relevant. Activation behavior depends on the host.

## Install global instructions for Codex

From PowerShell in the repository:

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

Existing instructions are skipped by default. Use **-Force** only when you intend to replace an existing file; the script backs up the existing file first. This installer currently targets Codex only.

## Install skills

GitHub CLI provides the **gh skill** commands for installing and managing Agent Skills. Use GitHub CLI 2.106.0 or later.

Preview a skill:

~~~powershell
gh skill preview gbjnewman/agent-toolkit coding-style
~~~

Install all skills for Codex at user scope:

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

List installed skills and check for updates:

~~~powershell
gh skill list
gh skill update --dry-run
~~~

To update interactively:

~~~powershell
gh skill update
~~~

The skills live in the top-level **skills/** directory because that is the convention recognised by GitHub CLI's skill installation and publishing commands. They are not automatically active just because this repository is cloned.

## Validate and publish skills

From a local clone, validate the collection without publishing:

~~~powershell
gh skill publish --dry-run
~~~

When the collection is ready, **gh skill publish** can create a versioned GitHub release and add the **agent-skills** repository topic. Publishing creates a public release; do not run it until a version and release are intended.

## Coding style

The current coding preferences are contained in the **coding-style** skill and its references. They are self-contained. Project-specific instructions and the conventions already established in a project take precedence.

## Maintenance

Edit these files when preferences or workflows change. Keep the current configuration; do not maintain a separate history of how preferences were developed.
