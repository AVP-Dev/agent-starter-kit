# Agent Starter Kit: AI Engineering Standard (2026 Edition)

[![Verification Gate](https://github.com/AVP-Dev/agent-starter-kit/actions/workflows/verification.yml/badge.svg)](https://github.com/AVP-Dev/agent-starter-kit/actions/workflows/verification.yml)

The starter kit helps adapt engineering guidance and automated checks to new and existing projects. English is the kit's sole maintained language; target projects can adapt the templates during onboarding.

- [AGENTS.md](https://agents.md/) is the primary instruction file. Loading and precedence depend on the client and settings.
- Claude Code can load `AGENTS.md` directly when supported by the installed version and instruction settings. By default, an existing `CLAUDE.md` or `CLAUDE.local.md` in the working directory or above takes precedence. Use `--with-claude` to add a missing `CLAUDE.md` with `@AGENTS.md`; if one already exists, preserve its content and add the import only when needed. Verify loaded instructions against the [Claude Code documentation](https://code.claude.com/docs/en/memory#agentsmd).

---

## 📖 Deep-Dive Article Series

This starter kit is the practical implementation of the AI engineering methodology published in the essay series:
👉 **[Code Became Cheap. Engineering Thinking Did Not (AVPDev Blog)](https://avpdev.com/en/blog/control-ideas-not-code/)**

- **Part 1:** [Code Became Cheap. Engineering Thinking Did Not](https://avpdev.com/en/blog/control-ideas-not-code/) — Shifting from syntax-level coding to architectural control, system invariants, and intent management.
- **Part 2:** [AI Loves Straight Roads: Why Local Optimization Breaks Complex Systems](https://avpdev.com/en/blog/ai-loves-straight-roads/) — Why removing architectural fences, queues, and boundaries creates technical debt even when local tests are green.
- **Part 3:** [The Architect of the Future: From Line Reviews to Design Reviews](https://avpdev.com/en/blog/architect-of-the-future/) — The `Skeleton + Pluggable Modules` pattern, `DESIGN.md` / Design Review, delegation boundaries, and the architect’s responsibility for system integrity.

---

## 🎯 Starter Kit Directory Layout

```
agent-starter-kit/
├── AGENTS.md                      # Single Source of Truth for rules, stack, and gates
├── .gitignore                     # Cross-stack local/secret artifact baseline
├── .github/workflows/verification.yml # CI Verification Gate for push/PR
├── docs/                          # Architectural core documentation
│   ├── onboarding-protocol.md     # ⚡ Automated repository scanning & onboarding protocol
│   ├── architecture.md            # System architecture (Skeleton + Pluggable Modules)
│   ├── theme-tokens.md            # 🎨 Semantic design tokens spec & hot-swappable themes
│   ├── decisions.md               # Architecture Decision Records (ADR registry)
│   ├── state.md                   # Session ledger (Done / In Progress / Tech Debt)
│   ├── glossary.md                # Domain terminology glossary
│   ├── agent-routing.md            # Adaptive agent routing and context containment
│   ├── project-structure.md        # File hygiene, ownership and project boundaries
│   ├── verification.md             # Impact, safety and test-coverage policy
│   ├── lifecycle.md                # Application evolution and operational stages
│   ├── verification-profile.example.tsv # Profile template; adapt per project
│   └── design-manifest-template.md # Zero Vibe Coding design and evolution manifest
├── scripts/
│   ├── init-project.sh            # One-click non-destructive setup script
│   ├── verify-project.sh          # Project-local verification profile dispatcher
│   ├── security-scan.sh           # Dependency-free secret baseline scanner
│   └── verification-profile.tsv   # This kit's runnable gate; not copied to targets
├── tests/
│   ├── template-hygiene.test.sh    # Template, language, and CI consistency checks
│   └── verification-tools.test.sh # Installer and verification-tool regression tests
├── LICENSE                        # License terms
├── CHANGELOG.md                   # Kit version history and releases
└── README.md                      # Project documentation
```

---

## Engineering Guidance

- **Apply project conventions.** Preserve existing architecture and practices. Consider [Skeleton + Pluggable Modules](docs/architecture.md) when its boundaries fit. Use the existing design system for UI changes.
- **Match design work to the risk.** For a local change, capture the goal, invariant, and check. Use relevant parts of the [DESIGN manifest](docs/design-manifest-template.md) for contract changes or complex failures. Get confirmation before changing data ownership, access rights, security contracts, or taking an irreversible action.
- **Verify what changed.** Use targeted checks during implementation, reuse valid evidence, and avoid redundant tests. Follow the project acceptance policy; compare relevant results against the starting state. Recommend a cumulative functional audit after meaningful milestones or accumulated related changes. Report new regressions, existing failures, and checks blocked by the environment. [Verification guide](docs/verification.md)
- **Evolve safely.** Apply [lifecycle requirements](docs/lifecycle.md) to the affected operational risk, preserve stable contracts, and keep migration, recovery and deprecation explicit. Full acceptance requires at least one mandatory check and all mandatory checks to pass; diagnostic runs are not acceptance.
- **Keep Git operations explicit.** Check remote state when integration depends on it. Local analysis can continue if the remote is unavailable. Follow the project’s commit process, stage explicit paths, and avoid a blind pull.
- **Check version-specific documentation.** Use local sources, Context7, or official documentation for the installed dependency version when needed to resolve an implementation uncertainty. Stop research once a sufficient safe path is established. Get approval if the requested work requires a breaking migration.
- **Complete the agreed scope.** Continue authorized work across milestones, limit repeated unsuccessful attempts on the same blocker, and stop once the requested deliverables and applicable acceptance criteria are met.
- **Organize work around the task.** Preserve durable project context and update architecture or decisions whenever their meaning changes, even for a small diff. Keep findings and next steps in the existing ledger or tracker. Delegate independent work when it helps. Save a checkpoint at a meaningful milestone, handoff, or pause. Treat line counts and report length as guidance. [Agent routing](docs/agent-routing.md) · [Project structure](docs/project-structure.md)

---

## ⚡ Automated Onboarding (Zero-Friction Setup)

You **do not need to write project descriptions manually**. The agent inspects your repository and synthesizes the necessary standards following [docs/onboarding-protocol.md](docs/onboarding-protocol.md). The same protocol supports manual completion, automatic brownfield discovery, and greenfield interviewing.

### Global installation (development preview)

The global CLI connects to Codex, Claude Code, Antigravity and OpenCode through their native user instructions and an installed onboarding skill. Install the development package with Homebrew from a checkout:

```bash
brew install --HEAD ./Formula/agentik.rb
agentik setup
```

Alternatively, run `bash distribution/global/install.sh` from a persistent kit checkout and ensure `~/.local/bin` is on your PATH (Git Bash on Windows). Run `agentik setup` if setup was skipped. The Homebrew formula is a development HEAD package; a stable tap release requires a verified tag and checksum. After upgrading the installed kit, run `agentik refresh` to update connected global integrations while preserving user-modified skills. Codex, Claude Code and Antigravity receive a read-only SessionStart check when jq is available; Codex requires normal hook trust review via /hooks. OpenCode and clients without enabled hooks use native global instructions at the first development request. Use `agentik status` to inspect it explicitly. The active agent performs the project analysis with its existing model and follows the original onboarding protocol. No additional API key is needed. See [global onboarding](distribution/global/ONBOARDING.md) for the workflow and constraints.

### Quick start

Requirements: Bash, Git, and standard command-line utilities (`find`, `grep`, `cp`, etc.). Python 3 is used by the kit's GitHub Actions Markdown-link check, not by the installer or dispatcher.

```bash
git clone https://github.com/AVP-Dev/agent-starter-kit.git
cd agent-starter-kit
./scripts/verify-project.sh
./scripts/init-project.sh --dry-run /path/to/your-project
```

Use a published tag when a reproducible kit version is required. Review the dry run, then run the installer without `--dry-run` to add missing files. The installer prepares templates; the agent performs repository discovery and completes the project-specific instructions and verification profile.

### Scenario A: Standalone Kit on Your Machine

Open a new or existing repository in your IDE or terminal and prompt your agent:

> **Copy & Paste Prompt:**
> ```text
> Read /path/to/agent-starter-kit/docs/onboarding-protocol.md.
> Inspect the current project, classify it as Brownfield or Greenfield,
> extract discoverable facts, preserve existing documentation, and prepare
> the non-destructive onboarding update. Ask only questions that cannot be
> answered from the repository and present a summary before applying changes.
> ```

### Scenario B: Setup via `init-project.sh`

The script only adds missing files, never overwrites existing project data, and copies the baseline `.gitignore` only when it is absent:

```bash
/path/to/agent-starter-kit/scripts/init-project.sh --yes /path/to/new-project
/path/to/agent-starter-kit/scripts/init-project.sh /path/to/your-project
/path/to/agent-starter-kit/scripts/init-project.sh --dry-run /path/to/your-project
/path/to/agent-starter-kit/scripts/init-project.sh --update /path/to/your-project
/path/to/agent-starter-kit/scripts/init-project.sh --with-claude /path/to/your-project
```

Then run the onboarding prompt from the protocol. Brownfield projects are scanned automatically; greenfield projects receive only the minimum necessary interview. The target receives the generic dispatcher, secret scanner and profile template, while the active profile is generated from its manifests. The kit workflow applies to this repository. Integrate target checks through its own CI. `--update` is intended only for an existing project and never creates a new target directory.

`--update` adds missing files only; it does not replace older copies. Existing files, including `CLAUDE.md` and the active verification profile, remain untouched by the installer. Review and reconcile older instructions with an agent when upgrading.

### Scenario C: Manual or Incremental Update

The agent preserves project-specific sections in `AGENTS.md`, adds only applicable guidance, and reports every preserved or created file. Existing documents, tests, configuration, secrets, and manual values are never silently replaced.

---

## Verification and acceptance

The target project defines its own checks in `scripts/verification-profile.tsv` using the supplied example profile; the kit's active profile and CI workflow are not installed into target projects.

```bash
./scripts/verify-project.sh --list
./scripts/verify-project.sh --dry-run
./scripts/verify-project.sh --only static,security
./scripts/verify-project.sh --diagnostic
./scripts/verify-project.sh
```

The full Acceptance Gate requires an unfiltered run with at least one required check and all required checks passing. Optional failures are warnings; invalid profiles or selection errors return exit code 2, and required check failures return 1. Partial, diagnostic, listing, and dry-run modes are not full acceptance.

The starter kit itself runs four required checks: shell syntax, verification-tool regression tests, template hygiene (including English-only text), and the secret baseline. GitHub Actions repeats the profile and checks relative Markdown links and checkout cleanliness. The secret baseline is heuristic, not a substitute for project-selected security tooling.

See the [verification policy](docs/verification.md) for profile syntax, evidence, and release requirements.

## Example Technology Choices

For a new project, choose tools to fit its needs and verify supported versions. For an existing project, read the manifests and lockfiles.

- **Runtimes & Languages:** Node.js / Bun / Python / Go / TypeScript
- **Frontend:** Next.js (App Router) / React / Astro / Tailwind CSS
- **Backend & Background:** Next.js Server Actions / FastAPI / Go microservices / WebSockets / BullMQ (Redis)
- **Databases & Vector:** PostgreSQL, Drizzle ORM, Redis, pgvector + HNSW indexes
- **AI & Inference:** LLM APIs (Anthropic Claude, OpenAI GPT, Gemini), ONNX Runtime, Agent Orchestration
- **Infra & DevOps:** Docker, Coolify / Dokploy (self-hosted PaaS), GitHub Actions (CI/CD), Linux (Bash, Nginx)

---

<div align="center">
<sub>AVPdev · Software Development &amp; Automation · <a href="https://avpdev.com/">avpdev.com</a></sub>
</div>
