#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cli="$root/distribution/global/agentik.sh"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
export HOME="$work/home"
export XDG_CONFIG_HOME="$HOME/.config"
export AGENTIK_CONFIG_DIR="$XDG_CONFIG_HOME/agentik"
export CODEX_HOME="$HOME/.codex"
export CLAUDE_CONFIG_DIR="$HOME/.claude"
mkdir -p "$HOME/.codex" "$work/project/sub" "$work/other"
printf '%s\n' 'Existing user instructions.' > "$HOME/.codex/AGENTS.md"

run() { bash "$cli" "$@"; }
expect() { run status "$1" | grep -Fx "State: $2"; }

AGENTIK_BIN_DIR="$work/bin" bash "$root/distribution/global/install.sh" </dev/null
"$work/bin/agentik" version | grep -Fx "$(run version)"
run setup codex claude antigravity opencode
run setup codex
[ -f "$HOME/.agents/skills/agentik-onboarding/SKILL.md" ]
[ -f "$HOME/.claude/skills/agentik-onboarding/SKILL.md" ]
[ -f "$HOME/.gemini/config/skills/agentik-onboarding/SKILL.md" ]
[ -f "$HOME/.config/opencode/skills/agentik-onboarding/SKILL.md" ]
[ "$(grep -c '^<!-- agentik:begin -->$' "$HOME/.codex/AGENTS.md")" -eq 1 ]
grep -Fx 'Existing user instructions.' "$HOME/.codex/AGENTS.md"
run uninstall codex
[ ! -e "$HOME/.agents/skills/agentik-onboarding/SKILL.md" ]
grep -Fx 'Existing user instructions.' "$HOME/.codex/AGENTS.md"
if grep -q '^<!-- agentik:begin -->$' "$HOME/.codex/AGENTS.md"; then exit 1; fi

git -C "$work/project" init -q
expect "$work/project/sub" unconfigured
run decline "$work/project"
expect "$work/project/sub" declined
expect "$work/other" unconfigured
run preview "$work/project"
[ ! -e "$work/project/AGENTS.md" ]
run prepare "$work/project"
expect "$work/project/sub" pending
run decline "$work/project"
expect "$work/project/sub" declined
run prepare "$work/project"
expect "$work/project/sub" pending
printf '%s\n' 'Project-owned rule.' >> "$work/project/AGENTS.md"
run prepare "$work/project"
grep -Fx 'Project-owned rule.' "$work/project/AGENTS.md"
if run complete "$work/project"; then exit 1; fi
printf 'local-check\tpositive\t1\ttrue\n' > "$work/project/scripts/verification-profile.tsv"
run complete "$work/project"
expect "$work/project" configured
printf '%s\n' 2026.1.0 > "$work/project/.agentik/version"
expect "$work/project" version-mismatch
run defer "$work/project"
expect "$work/project" deferred
run update "$work/project"
expect "$work/project" pending
run complete "$work/project"
expect "$work/project" configured
grep -Fx 'Project-owned rule.' "$work/project/AGENTS.md"
bash "$root/scripts/init-project.sh" "$work/other"
expect "$work/other" legacy
printf '%s\n' 'global onboarding: PASS'
