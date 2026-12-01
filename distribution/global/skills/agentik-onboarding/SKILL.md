---
name: agentik-onboarding
description: Initialize, adopt, resume, or reconcile Agentik Starter Kit in a new or existing software project. Use when the user requests Agentik setup or the global project rule identifies an onboarding or version mismatch.
---

# Agentik project onboarding

Run `agentik status` in the project workspace. Follow the project state and obtain consent before making changes. Do not initialize unrelated directories.

For accepted onboarding, read `agentik protocol` and locate the installed templates with `agentik template-root`. Ask for an optional free-form project description or paths to requirements, specifications, and tests. Inspect the repository; use the directory name when no explicit name exists. Preserve existing project rules and derive stack and verification commands from evidence. Clarify only consequential unknowns.

Review the profile and proposed changes. Use `agentik preview`, then `agentik prepare` or `agentik update` as appropriate. Reconcile project-owned instructions without silently replacing them. Run `agentik complete` only after onboarding documents and the actual verification profile are complete. If the gate fails, retain pending state and report the blocker.

Continue the user's original task after onboarding. Use the current agent's model and configured tools.
