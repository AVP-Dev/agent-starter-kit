## Agentik project onboarding

At the first development request in a project, if the `agentik` command is available, run `agentik status` in the workspace. Do not initialize unrelated directories or interrupt questions that do not concern project development.

- **configured or deferred:** follow project-local instructions; continue the request.
- **declined:** continue without offering onboarding.
- **unconfigured:** offer "Agentik is available. Set up this project? (Yes / No / Later)".
- **legacy or pending:** offer to adopt or resume the existing configuration.
- **version-mismatch:** show both versions and offer reconciliation; do not assume that a mismatch is always an upgrade.

On No, run `agentik decline` for onboarding or `agentik defer` for a version mismatch. On Later, continue the original request and defer that offer for the session. On Yes, use the agentik-onboarding skill if available, read `agentik protocol` and use `agentik template-root` to locate current templates for reconciliation, inspect existing files and offer one optional free-form input: "Describe your project, paste requirements, or provide paths to specifications and tests. Leave blank for automatic discovery." Derive a missing name from the directory name. Prefer existing manifests and explicit user requirements over defaults. Ask only material unresolved questions.

Review the proposed project profile and changes with the user. Run `agentik preview`, then `agentik prepare` for new projects or `agentik update` for reconciliation after consent. Follow the canonical protocol, preserve project-owned files and rules, and complete the actual verification profile from confirmed commands. Only call `agentik complete` after the profile and project documentation are ready. If its gate fails, report the blocker and preserve pending status. Resume the original request when appropriate. For Claude Code, confirm the applicable local AGENTS.md import without replacing existing Claude instructions.

Use the current agent's own model for semantic work. Do not request separate API credentials. Never silently modify project files or apply upgrades.
