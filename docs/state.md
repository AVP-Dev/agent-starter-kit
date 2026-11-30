# Current Project State (Session Ledger)

> This file preserves durable project context: what is done, what is in progress, what is broken, and what comes next.
> In a new project, the agent fills in this template after onboarding; in an existing project, update at meaningful state changes, handoff, or pause, not after every command. Keep current facts concise, retain historical evidence through references or the adopted tracker, and avoid copying architecture or ADR content. Record the last known verified revision or working-tree status and distinguish verified, accepted, blocked, and planned work.

---

###### Last updated
Date: [YYYY-MM-DD] (Status: Initialization / Active development)

**Key results of the last session:**
1. [Result 1]
2. [Result 2]
3. [Session achievements]

**Work in progress:**
- [ ] [Current task, component, or module under development]

## Active Runs

> For long-running tasks and multi-agent work. Update at meaningful checkpoints or changes in gate status. Do not record secrets or raw transcripts.

| Run ID | Task / Topology | Owner | Scope | Status | Evidence | Last good commit | Next step |
|---|---|---|---|---|---|---|---|
| [run-id] | [task / topology] | [worker or orchestrator] | [files/modules] | [planned / running / verified / accepted / blocked] | [link to evidence] | [commit or `—`] | [one action] |

**What is broken / Known technical debt:**
- None (or a specific list of known issues and tradeoffs requiring resolution).
- For each entry, record the reason, scope, risk, owner, and date or measurable condition for reconsideration. See the [lifecycle policy](lifecycle.md).

**Backlog / audit findings:**
- [Actionable finding, severity/business impact, evidence, owner or next decision, and status; use the existing tracker if adopted.]
- Escalate critical out-of-scope findings; do not silently implement unrelated improvements.

**Next steps:**
1. [Next priority task on the plan]
2. [Check available project commands: typecheck, lint, test]
