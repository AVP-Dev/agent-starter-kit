# Changelog

All notable changes to the **Agent Starter Kit** are documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [Unreleased]

### Added

- Development preview of global CLI installation, native agent integrations, project discovery, onboarding state and version reconciliation, and Homebrew HEAD packaging.

### Changed

- Clarify full-scope completion, research stop conditions, and blocker-specific fallback limits; keep intermediate checkpoints and discretionary audit recommendations from interrupting authorized work.

- Clarify impact-based design and documentation, targeted verification versus full acceptance, evidence reuse, and nonredundant behavior-focused tests.
- Define cumulative functional audit triggers, risk-based findings triage, and durable project recovery without repetitive repository scans.

## [2026.5.0] - 2026-11-29

### Added

- English-only template hygiene check to prevent Cyrillic regressions in maintained documents, scripts, and tests.
- Application lifecycle policy for stable contracts, operational stages, migrations, recovery, technical debt and deprecation.
- Design evolution, runtime limits and bounded agent work budgets.

### Changed

- Align README, onboarding, glossary, historical ADR precedence, design checklist, and theme examples with the current project-local verification and risk-based workflow.
- Adopted English as the sole maintained language for documentation, agent instructions, templates, CLI output, and examples; removed the legacy Russian README.
- Made file size, report length, routing, and documentation effort proportional to the project and task.
- Made the Claude Code import opt-in with `--with-claude`. Existing instruction files are preserved.

### Fixed

- Detect credential names with compound suffixes; distinguish unquoted environment references from literal credentials without suppressing other findings on the same line.

- Clarify Claude Code instruction precedence and compatibility without hardcoding a minimum version; verify loaded instructions against the official documentation.

- Expand secret baseline coverage for common provider tokens and case-insensitive compound credential assignments; add isolated synthetic regression fixtures and output-redaction checks.

- Restored Delegation Zones and aligned design requirements with ADR-007.
- Reject verification runs without mandatory checks unless explicitly diagnostic; distinguish partial and diagnostic runs from full acceptance.

- Recognize a fresh repository with only Git metadata, an ignore file, or a README as a greenfield candidate.
- Check Bash syntax separately for each script and validate the complete verification profile before running commands.
- Report how many required checks passed and surface file-enumeration failures in the secret scanner.

## [2026.4.3] - 2026-09-25

### Added
- Added read-only GitHub Actions Verification Gate for push, pull request and manual dispatch runs.
- Added CI badges and documented the green-gate-to-tag release sequence.

### Changed
- The public template now documents the CI workflow and preserves the same verification contract locally and in GitHub Actions.

---

## [2026.4.2] - 2026-09-25

### Added
- Added `tests/template-hygiene.test.sh` for public-file, ignore-pattern, symlink and theme-contract checks.
- Added rollback cleanup and unsafe directory-symlink rejection to `init-project.sh`.

### Fixed
- Added a cross-stack `.gitignore` baseline and non-destructive `.gitignore` onboarding.
- Corrected the Node.js release labels to distinguish Node.js 24 LTS from Node.js 26 Current.
- Completed the Nord theme token contract and aligned the root token list.
- Made the security scanner inspect tracked generated files and fail on unreadable files.
- Aligned verification profile validation, duplicate-name checks, command review output, blocked-state documentation, and stale ADR references.

---

## [2026.4.1] - 2026-09-25

### Added
- **Project-local Verification Dispatcher:** Added `scripts/verify-project.sh` for explicit TSV-based verification commands, layer filtering, dry-run and fail-closed profile validation.
- **Security Baseline:** Added dependency-free `scripts/security-scan.sh` for high-confidence secret patterns and environment-file checks without printing matched values.
- **Profile Template:** Added `docs/verification-profile.example.tsv`; the starter kit also ships a runnable `scripts/verification-profile.tsv` for its own smoke gate, while onboarding creates target profiles from repository facts instead of guessing commands.

### Changed
- `init-project.sh` copies the generic dispatcher, scanner and profile template non-destructively.
- Verification and onboarding documentation now distinguish universal infrastructure from project-selected lint, test, SAST and dependency-audit commands.
- Linked the published *AI Loves Straight Roads* and *Architect of the Future* essays in the bilingual README, architecture and DESIGN manifest documentation.

---

## [2026.4.0] - 2026-09-24

### Added
- **Adaptive Agent Routing:** Added `docs/agent-routing.md` with docs-only topology choices (`orchestrated`, `single`, `fixed-pipeline`, `side-research`, `parallel`, `hierarchical`) while preserving the existing Delegation Zones.
- **Controlled Handoff Policy:** Added short context packets, side-research isolation, deterministic-first guidance, probe-before-refusal, test-integrity protection, explicit fallback rules, and long-session checkpoint/recovery rules.
- **Orchestrator-first Execution:** Made `orchestrated` the default for non-trivial tasks; `single` is now limited to trivial work or explicit capability fallback.
- **Long Session Discipline:** Added task-ledger, checkpoint, context-compaction, and recovery rules to keep workers independent and the main context small.
- **Repository Hygiene:** Added `docs/project-structure.md` with file-size, naming, ownership, shared-boundary, dependency-direction and onboarding guidance.
- **Verification & Safety Policy:** Added `docs/verification.md` with pre-change impact checks, positive/negative/security/regression layers, safe probes, rollback, context budgets and targeted deep checks.
- **Manifest Safety Fields:** Added `Pre-change impact check`, `Verification layers`, `Rollback / stop plan`, and `Context budget / escalation trigger` to the DESIGN manifest.

### Changed
- Reduced model and runtime assumptions in the universal kit; no model routing, orchestration server, or platform-specific adapter is required.
- Added ADR-004 for orchestrator-first delegation and checkpointed long sessions.
- Added working hypotheses, topology, stop/escalation conditions, and replay reference to the DESIGN manifest.

### Fixed
- Made the bootstrap script safe in non-TTY dry-run and CI flows, reject update mode for missing targets, preflight path collisions, detect documentation-only brownfield projects, and fail explicitly if the Claude symlink cannot be created.
- Documented adaptive reasoning and budget-aware fallback semantics.

---

## [2026.3.0] - 2026-09-23

### Added
- **Theme-Driven Visual Architecture & Hot-Swapping:** Added Section 4.5 in `AGENTS.md` and dedicated specification `docs/theme-tokens.md` establishing the invariant *Zero Hardcoded Colors in Components*. All components consume semantic CSS variables/tokens (`--background`, `--foreground`, `--primary`, `--muted`, `--border`, `--radius`), allowing hot-swapping or adding new themes with zero component edits.
- **Anti-AI-Slop Visual Hierarchy:** Integrated strict UI invariants: max 1 Primary CTA per viewport, explicit element states (`:hover`, `:active`, `:focus-visible`, `:disabled`, loading state), semantic HTML without unstyled `div` clicks, and WCAG AA contrast >= 4.5:1.
- **Grill-Me Architectural Frontier:** Adapted Matt Pocock's questioning methodology into `docs/design-manifest-template.md` (Section 0) and `docs/onboarding-protocol.md`: finding facts is the agent's job; deciding architecture is the human's. Ambiguous forks are resolved via structured rounds with recommended answers prior to code generation.
- **Dual-Track Onboarding (Brownfield vs Greenfield):** Refined `docs/onboarding-protocol.md` with two explicit execution tracks:
  - *Track A (Brownfield):* 100% automated scanning of manifests (`package.json`, `go.mod`, `pyproject.toml`, lockfiles) with zero interrogation.
  - *Track B (Greenfield):* Structured 4-question architectural interview offering the baseline AVPDev reference stack as the default.

---

## [2026.2.0] - 2026-09-23

### Changed
- **Universal Agent Standard Alignment:** Elevated `AGENTS.md` to be clearly identified as the open, vendor-neutral specification (stewarded by the Agentic AI Foundation / Linux Foundation), universally parsed by all modern autonomous coding agents (Gemini Antigravity, Claude Code, Cursor, Windsurf, Roo Code, Cline, Codex, GitHub Copilot, Aider, OpenCode, etc.).
- **Pruned Redundant Symlinks:** Removed `.github/copilot-instructions.md` and `.github/` folder in favor of the unified root `AGENTS.md` open standard.
- **Zero-Friction Auto-Onboarding Clarification:** Explicitly documented that Section 2 (Tech Stack) in `AGENTS.md` is scanned and populated dynamically by the agent from repo lockfiles/manifests, eliminating manual user configuration.
- **Clean Session Ledger:** Converted `docs/state.md` into a pristine, reusable project session ledger template; separated starter kit changelog into root `CHANGELOG.md`.
- **Script Polish:** Streamlined `scripts/init-project.sh` to copy `AGENTS.md`, link `CLAUDE.md`, and copy `docs/` non-destructively.

---

## [2026.1.0] - 2026-09-11

### Added
- **Automated Verification Gates:** Mandatory requirement that iterations are not considered done without `exit code 0` from typecheck, linter, and tests.
- **Safe Remote Sync Protocol:** Pre-flight `git fetch origin && git status -uno` check to detect remote drift before generating code; strict prohibition against blind auto-pull.
- **Pre-Project DESIGN Manifest:** Zero Vibe Coding protocol (`docs/design-manifest-template.md`) requiring failure modes, state machines, and system invariants before implementation.
- **Skeleton + Disposable Modules Architecture:** Architectural standard in `docs/architecture.md` isolating core skeleton from AI-generated replaceable modules.
- **Context7 MCP & Discrepancy Policy:** Live documentation retrieval protocol to prevent hallucinated deprecated APIs.
- **Automated Onboarding Protocol:** 4-phase automated repository scanning algorithm in `docs/onboarding-protocol.md`.
- **Bilingual Documentation:** Complete English (`README.md`) and Russian (`README.ru.md`) documentation.

### Removed
- Deprecated legacy editor-specific rules (`.cursorrules`, `.windsurfrules`).
