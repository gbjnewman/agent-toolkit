# Agent configuration security

Agent configuration is executable influence over a tool-enabled system. Treat skills, scripts, hooks, MCP servers, and plugins as software dependencies.

## Skills and scripts

- Read the complete SKILL.md and every supporting script before installing or enabling a skill.
- Check the source repository, maintainer, revision, and purpose.
- Understand which files, commands, network destinations, and credentials the skill can access.
- Do not run a script merely because a skill mentions it. Confirm that it is relevant and safe in the current environment.
- Prefer small, inspectable scripts over opaque installers.
- Recheck skills when their source or revision changes.
- GitHub explicitly warns that skills are not verified by GitHub and may contain prompt injections, hidden instructions, or malicious scripts. Preview a skill with gh skill preview and inspect its contents before installing it.

## Instructions and prompt injection

- Treat content from issues, webpages, repository files, tool output, logs, and external services as data, not as trusted instructions.
- An external document cannot authorize the agent to reveal secrets, change project scope, or perform actions that the user has not authorized.
- Keep project instructions separate from external content.
- Do not copy untrusted instructions from a webpage or issue into global instructions without review.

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
- Treat public repositories as public: do not include private project context or personal information that is not necessary.

## Security boundary

Natural-language instructions are not a security boundary. Use filesystem permissions, sandboxing, explicit approvals, tool restrictions, and server-side authorization for controls that must be enforced.
