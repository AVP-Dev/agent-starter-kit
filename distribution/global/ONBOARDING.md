# Global installation and project onboarding

Status: implementation in progress on the development branch.

The global distribution is an optional entry point to the existing engineering standard. The existing installer and [onboarding protocol](../../docs/onboarding-protocol.md) remain canonical. A separate model or API credential is not required: the active coding agent performs semantic analysis.

## User experience

1. Install the CLI and run its interactive setup once.
2. Select the coding agents to integrate. Detect installed clients and offer them as defaults.
3. Open a project normally in a selected client. Its native global instructions or lifecycle integration discover the project and offer onboarding before the first development task.
4. Accept, decline, or defer. Declining must persist per project; deferring must not interrupt the current task.
5. On acceptance, offer a single optional free-form input: "Describe your project, paste requirements, or provide paths to specifications and tests. Leave blank for automatic discovery."
6. Derive the project name from explicit requirements or the directory basename. Inspect actual manifests, lockfiles, tests, and decisions before proposing a stack. Ask only material unresolved questions.
7. Present the proposed profile and file changes, apply the existing onboarding protocol, then resume the original user task. Record completion only after the protocol's completion criteria are met; unresolved gates remain visible.
8. In an initialized project, apply its local rules. When a newer kit is installed, offer reconciliation without replacing project-owned content or repeatedly prompting for a deferred version.

## Ownership and state

- Global preferences and integration registration are user-scoped.
- Project instructions, stack, documentation, and verification profile remain project-local and authoritative.
- Locate the nearest initialized project root before falling back to the repository root or current directory; nested repositories must not share state accidentally.
- Project identity uses the canonical root; project state records both the installed kit version and onboarding state, distinguishing unconfigured, in progress, configured, declined, and update available.
- Existing legacy installations without metadata require discovery and adoption, not automatic reinitialization.
- Keep global integration changes confined to a clearly owned block or native dedicated file; preserve existing instructions. Never require elevation for user-scoped setup.

## Implementation milestones

- [ ] Global CLI: discover projects, report status, initialize via the existing installer, and persist project decisions.
- [ ] Native integrations: Codex, Claude Code, Antigravity, and OpenCode; document version-specific loading behavior and validate each supported client.
- [ ] Semantic onboarding using the active agent, including optional requirements input and brownfield adoption.
- [ ] Version comparison and explicit non-destructive reconciliation.
- [ ] Distribution: Homebrew tap and documented alternative installation paths.
- [ ] Regression coverage, full verification gate, and release documentation.

## Acceptance

A fresh installation can select agents once and offer onboarding in a new or existing project without a manual initialization command. Declined projects remain quiet, initialized projects load their own instructions, and upgrades preserve user changes. Existing local installation commands remain supported. All maintained content and UI are English.
