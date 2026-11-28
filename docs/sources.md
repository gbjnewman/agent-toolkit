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
- [GitHub Copilot: Add agent skills](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/customize-cloud-agent/add-skills) — project and personal skill locations and frontmatter requirements.
- [Gemini CLI: Agent Skills](https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/skills.md) — discovery tiers, aliases, activation, and consent.

## Engineering practice

- [OpenAI: Harness engineering](https://openai.com/index/harness-engineering/) — repository knowledge as a source of truth, progressive disclosure, enforceable feedback loops, and avoiding monolithic instruction files.
- [OpenAI: Using skills to accelerate OSS maintenance](https://developers.openai.com/blog/skills-agents-sdk) — practical use of repository-local skills, AGENTS.md, scripts, and GitHub Actions.
- [OpenAI: Iterating development workflows with Codex](https://developers.openai.com/cookbook/examples/codex/iterating-development-workflows-with-codex) — an example of a small repository harness and optional planning artifacts.

## Security

- [OpenAI: MCP servers](https://developers.openai.com/api/docs/guides/tools-connectors-mcp) — approval defaults, reviewing shared data, and choosing trusted servers.
- [OpenAI: Security and privacy for plugins](https://developers.openai.com/plugins/guides/security-privacy) — least privilege, explicit consent, input validation, and data handling.
- [Model Context Protocol: Specification](https://modelcontextprotocol.io/specification/2025-06-18) — protocol security considerations, consent, and tool safety.

## User coding examples inspected

These are examples used to derive the initial coding profiles. They are not treated as specifications for every future project.

- [Go acquisition program](https://github.com/gbjnewman/media-acquisition/blob/main/main.go) and [its tests](https://github.com/gbjnewman/media-acquisition/blob/main/main_test.go).
- [C++ SDL application entry point](https://github.com/gbjnewman/sdl3_app_base/blob/main/code/main.cpp).
- [Vim configuration](https://github.com/gbjnewman/dotfiles/blob/main/vim/.vim/vimrc).
- [Neovim configuration](https://github.com/gbjnewman/dotfiles/blob/main/neovim/init.vim).

The code profiles state the limits of the available evidence. They should be revised when additional representative examples or explicit preferences establish a more reliable convention.
