#!/usr/bin/env bash
set -euo pipefail

kit_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd -P)"

usage() {
  printf '%s\n' \
    'Usage: agentik <command> [project-directory]' \
    '  status    discover project root and onboarding state' \
    '  preview   show missing starter kit files' \
    '  prepare   add missing templates using the existing installer' \
    '  help      show this message'
}

project_root() {
  local start dir parent repository
  start="$(cd "$1" && pwd -P)" || return 1
  repository="$(git -C "$start" rev-parse --show-toplevel 2>/dev/null || true)"
  if [ -n "$repository" ]; then
    repository="$(cd "$repository" && pwd -P)"
  fi
  dir="$start"
  while :; do
    if [ -f "$dir/.agentik/project-state" ] && [ ! -L "$dir/.agentik" ] && [ ! -L "$dir/.agentik/project-state" ]; then
      printf '%s\n' "$dir"
      return
    fi
    if [ -n "$repository" ] && [ "$dir" = "$repository" ]; then
      printf '%s\n' "$dir"
      return
    fi
    if [ -z "$repository" ]; then
      printf '%s\n' "$start"
      return
    fi
    [ "$dir" != / ] || break
    parent="$(dirname "$dir")"
    [ "$dir" != "$parent" ] || break
    dir="$parent"
  done
  printf '%s\n' "$start"
}

project_status() {
  local root="$1" state
  if [ -L "$root/.agentik" ] || [ -L "$root/.agentik/project-state" ]; then
    printf '%s\n' 'invalid'
  elif [ -f "$root/.agentik/project-state" ]; then
    IFS= read -r state < "$root/.agentik/project-state" || :
    case "$state" in
      pending|configured) printf '%s\n' "$state" ;;
      *) printf '%s\n' 'invalid' ;;
    esac
  elif [ -f "$root/AGENTS.md" ] && [ -f "$root/docs/onboarding-protocol.md" ] && [ -f "$root/scripts/verify-project.sh" ]; then
    printf '%s\n' 'legacy'
  else
    printf '%s\n' 'unconfigured'
  fi
}

command="${1:-help}"
case "$command" in
  help|-h|--help) usage; exit 0 ;;
  status|preview|prepare) ;;
  *) usage >&2; exit 2 ;;
esac
[ "$#" -le 2 ] || { usage >&2; exit 2; }
root="$(project_root "${2:-.}")"
state="$(project_status "$root")"

case "$command" in
  status)
    printf 'Project: %s\nState: %s\n' "$root" "$state"
    ;;
  preview)
    bash "$kit_dir/scripts/init-project.sh" --dry-run "$root"
    ;;
  prepare)
    if [ "$state" = invalid ]; then
      printf '%s\n' 'Invalid project state. Inspect .agentik before proceeding.' >&2
      exit 1
    fi
    if [ "$state" = configured ]; then
      printf '%s\n' 'Project already configured. No changes applied.'
      exit 0
    fi
    if [ "$state" = legacy ]; then
      printf '%s\n' 'Existing kit detected. Follow the onboarding protocol to review and adopt its current configuration.'
      exit 0
    fi
    if [ -e "$root/.agentik" ] && [ ! -d "$root/.agentik" ]; then
      printf '%s\n' 'Invalid .agentik directory.' >&2
      exit 1
    fi
    bash "$kit_dir/scripts/init-project.sh" "$root"
    mkdir -p "$root/.agentik"
    if [ ! -e "$root/.agentik/project-state" ]; then
      (set -o noclobber; printf '%s\n' pending > "$root/.agentik/project-state")
    fi
    printf '%s\n' 'Templates prepared. Complete the project-specific onboarding protocol with the active agent.'
    ;;
esac
