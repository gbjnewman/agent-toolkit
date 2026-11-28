# Research sources

Research checked: 2026-11-28.

The links below are the primary documentation and examples used to establish the repository conventions. Product paths and features can change; recheck them before modifying the installer or claiming current compatibility.

## Instruction files

- [AGENTS.md](https://agents.md/) — open Markdown convention for coding-agent instructions; purpose, scope, and nested-file guidance.
- [Codex: Custom instructions with AGENTS.md](https://learn.chatgpt.com/docs/agent-configuration/agents-md) — Codex global and project instruction discovery, hierarchy, limits, and verification.
- [Claude Code: How Claude remembers your project](https://code.claude.com/docs/en/memory) — CLAUDE.md locations, AGENTS.md support and selection rules, imports, and user-level instructions.
- [Cursor: Rules](https://cursor.com/docs/rules) — project rules, user rules, and AGENTS.md support.
- [GitHub Copilot: Custom instruction support](https://docs.github.com/en/copilot/reference/custom-instructions-support) — instruction support across Copilot surfaces.
- [GitHub Copilot CLI: Add custom instructions](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-custom-instructions) — personal and repository instruction locations.
- [Gemini CLI: GEMINI.md context files](https://geminicli.com/docs/cli/gemini-md/) — global and project context-file hierarchy.

## Agent Skills

- [Agent Skills specification](https://agentskills.io/specification) — required SKILL.md format, metadata fields, and optional scripts, references, and assets.
- [OpenAI: Skills](https://developers.openai.com/api/docs/guides/tools-skills) — skill discovery, supporting files, progressive disclosure, and safety considerations.
- [OpenAI: Build skills](https://developers.openai.com/plugins/build/skills) — authoring focused workflows and deciding what belongs in SKILL.md versus supporting resources.
- [Claude Code: Extend Claude with skills](https://code.claude.com/docs/en/skills) — personal and project skill locations, invocation, and supporting files.
- [Cursor: Agent Skills](https://cursor.com/docs/skills) — supported locations, progressive disclosure, and skill structure.
- [VS Code: Use Agent Skills](https://code.visualstudio.com/docs/agent-customization/agent-skills) — supported skill locations by harness and verification guidance.
- [GitHub Copilot CLI: Add agent skills](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-skills) — project and personal skill locations and frontmatter requirements.
- [GitHub Copilot: Add agent skills](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/customize-cloud-agent/add-skills) — skills across Copilot surfaces and GitHub CLI support.
- [Gemini CLI: Agent Skills](https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/skills.md) — discovery tiers, aliases, activation, and consent.
- [GitHub CLI: gh skill](https://cli.github.com/manual/gh_skill) — installing, listing, previewing, updating, and publishing skills.
- [GitHub CLI: gh skill install](https://cli.github.com/manual/gh_skill_install) — supported agent hosts, user/project scope, discovery, and version pinning.
- [GitHub CLI: gh skill publish](https://cli.github.com/manual/gh_skill_publish) — skill validation and GitHub release publication.

## Engineering practice

- [OpenAI: Harness engineering](https://openai.com/index/harness-engineering/) — repository knowledge as a source of truth, progressive disclosure, enforceable feedback loops, and avoiding monolithic instruction files.
- [OpenAI: Using skills to accelerate OSS maintenance](https://developers.openai.com/blog/skills-agents-sdk) — practical use of repository-local skills, AGENTS.md, scripts, and GitHub Actions.

## Security

- [GitHub Copilot CLI: Adding agent skills](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-skills) — explicit warning that skills are not verified by GitHub and should be previewed before installation.
- [OpenAI: MCP servers](https://developers.openai.com/api/docs/guides/tools-connectors-mcp) — approval defaults, reviewing shared data, and choosing trusted servers.
- [Model Context Protocol: Security best practices](https://modelcontextprotocol.io/docs/2026-07-28/tutorials/security/security_best_practices) — MCP-specific attack vectors and mitigations, including local server compromise, consent, and SSRF.

## User coding examples inspected

These examples were inspected to derive the initial coding observations. They are not treated as specifications for every future project.

- [C++ SDL application entry point](https://github.com/gbjnewman/sdl3_app_base/blob/main/code/main.cpp).
- [CMake configuration](https://github.com/gbjnewman/sdl3_app_base/blob/main/CMakeLists.txt).
- [Vim configuration](https://github.com/gbjnewman/dotfiles/blob/main/vim/.vim/vimrc).
- [Windows batch aliases](https://github.com/gbjnewman/dotfiles/blob/main/cmd/bat/alias.bat).
- [Neovim configuration](https://github.com/gbjnewman/dotfiles/blob/main/neovim/init.vim).

The code profiles state the limits of the available evidence. They should be revised when additional representative examples or explicit preferences establish a more reliable convention.
