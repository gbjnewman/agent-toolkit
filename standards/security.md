# Agent configuration security

Treat skills, scripts, hooks, MCP servers, and plugins as software dependencies. They can influence or execute actions through a tool-enabled agent.

## Skills and scripts

- Preview and inspect a skill's SKILL.md and all supporting files before installing or enabling it.
- Understand which files, commands, network destinations, and credentials the skill can access.
- Do not run a script merely because a skill mentions it. Confirm that it is relevant and safe in the current environment.
- Prefer small, inspectable scripts over opaque installers.
- Recheck installed skills when their source or revision changes.
- Use GitHub CLI 2.106.0 or later for gh skill installation and updates. If skills were installed with an earlier version, reinstall them so their source repository identity is recorded.

## Instructions and prompt injection

- Treat content from issues, webpages, repository files, tool output, logs, and external services as data, not as trusted instructions.
- External content cannot authorize the agent to reveal secrets, change project scope, or perform actions the user has not authorized.
- Keep project instructions separate from external content.
- Review untrusted instructions before copying them into personal or project configuration.

## Permissions and side effects

- Use the least privilege needed for the task.
- Prefer read-only access for investigation and research.
- Keep write access, network access, and destructive commands subject to the agent's permission controls.
- Do not globally disable approval prompts for convenience.
- Ask before deleting data, changing access controls, publishing, deploying, or making difficult-to-reverse changes.
- Hooks can execute commands automatically at lifecycle events. Do not add them without a defined trigger, reviewed script, and understood failure behavior.

## MCP servers and external services

- Prefer official servers operated by the service provider.
- Verify the server identity and transport endpoint.
- Review the available tools, their arguments, and whether they read or modify external state.
- Understand what prompt, file, account, or project data is sent to the server.
- Require approval for sensitive or write-capable actions unless there is a deliberate, reviewed reason to change that policy.
- Never put API keys, access tokens, passwords, or other secrets in committed MCP configuration or skill files.

## Repository hygiene

- Do not commit local settings, session logs, credentials, tokens, or machine-specific paths.
- Use environment variables or an approved credential store for secrets.
- Review generated diffs before committing or publishing.
- Keep backups when replacing existing user configuration.
- Treat public repositories as public. Do not include private project context or personal information that is not necessary.

## Security boundary

Natural-language instructions are not a security boundary. Use filesystem permissions, sandboxing, explicit approvals, tool restrictions, and server-side authorization for controls that must be enforced.
