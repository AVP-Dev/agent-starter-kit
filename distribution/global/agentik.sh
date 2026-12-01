#!/usr/bin/env bash
set -euo pipefail

kit_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd -P)"
kit_version="$(<"$kit_dir/distribution/global/VERSION")"
config_dir="${AGENTIK_CONFIG_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/agentik}"
begin='<!-- agentik:begin -->'
end='<!-- agentik:end -->'

usage() {
  printf '%s\n' \
    'Usage: agentik <command> [project-directory]' \
    '  setup [agent ...]    select and connect supported agents' \
    '  uninstall [agent ...] remove managed integration blocks' \
    '  status              discover project and onboarding state' \
    '  preview             show missing starter kit files' \
    '  prepare             add missing templates after consent' \
    '  complete            record completed, verified onboarding' \
    '  decline             stop offering onboarding for this project' \
    '  defer               dismiss this version of an update' \
    '  update              prepare missing files for reconciliation' \
    '  template-root       print the installed template directory' \
    '  protocol            print the canonical onboarding protocol' \
    '  version             print the installed kit version'
}

rule_path() {
  case "$1" in
    codex) printf '%s\n' "${CODEX_HOME:-$HOME/.codex}/AGENTS.md" ;;
    claude) printf '%s\n' "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/CLAUDE.md" ;;
    antigravity) printf '%s\n' "$HOME/.gemini/AGENTS.md" ;;
    opencode) printf '%s\n' "${XDG_CONFIG_HOME:-$HOME/.config}/opencode/AGENTS.md" ;;
    *) printf 'Unsupported agent: %s\n' "$1" >&2; return 2 ;;
  esac
}

installed_client() {
  case "$1" in
    antigravity) command -v agy >/dev/null 2>&1 || command -v antigravity >/dev/null 2>&1 ;;
    *) command -v "$1" >/dev/null 2>&1 ;;
  esac
}

edit_rule() {
  local mode="$1" file="$2" tmp
  if [ -L "$file" ] || { [ -e "$file" ] && [ ! -f "$file" ]; }; then
    printf 'Refusing incompatible instruction path: %s\n' "$file" >&2
    return 1
  fi
  if [ "$mode" = uninstall ] && [ ! -f "$file" ]; then return 0; fi
  mkdir -p "$(dirname "$file")"
  tmp="$(mktemp "$(dirname "$file")/.agentik-rule.XXXXXX")"
  if [ -f "$file" ]; then
    cp -p "$file" "$tmp"
    if ! awk -v begin="$begin" -v end="$end" '
      $0 == begin { if (inside) exit 2; inside=1; next }
      $0 == end { if (!inside) exit 2; inside=0; next }
      !inside { print }
      END { if (inside) exit 2 }
    ' "$file" > "$tmp"; then
      rm -f "$tmp"
      printf 'Malformed integration block: %s\n' "$file" >&2
      return 1
    fi
  fi
  if [ "$mode" = setup ]; then
    printf '%s\n' "$begin" >> "$tmp"
    sed -n '1,$p' "$kit_dir/distribution/global/BOOTSTRAP.md" >> "$tmp"
    printf '\n%s\n' "$end" >> "$tmp"
  fi
  if [ -f "$file" ] && cmp -s "$file" "$tmp"; then
    rm -f "$tmp"
  else
    mv -f "$tmp" "$file"
  fi
  printf '%s: %s\n' "$mode" "$file"
}

skill_path() {
  case "$1" in
    codex) printf '%s\n' "$HOME/.agents/skills/agentik-onboarding/SKILL.md" ;;
    claude) printf '%s\n' "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills/agentik-onboarding/SKILL.md" ;;
    antigravity) printf '%s\n' "$HOME/.gemini/config/skills/agentik-onboarding/SKILL.md" ;;
    opencode) printf '%s\n' "${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills/agentik-onboarding/SKILL.md" ;;
  esac
}

edit_skill() {
  local mode="$1" file="$2" source="$kit_dir/distribution/global/skills/agentik-onboarding/SKILL.md"
  if [ -L "$file" ] || [ -L "$(dirname "$file")" ]; then
    printf 'Existing symlink preserved: %s\n' "$file"
    return 0
  fi
  if [ -e "$file" ]; then
    if [ ! -f "$file" ] || ! cmp -s "$file" "$source"; then
      printf 'Existing custom skill preserved: %s\n' "$file"
      return 0
    fi
    if [ "$mode" = uninstall ]; then
      rm -f "$file"
      rmdir "$(dirname "$file")" 2>/dev/null || true
    fi
  elif [ "$mode" = setup ]; then
    mkdir -p "$(dirname "$file")"
    (set -o noclobber; cp -n "$source" "$file")
  fi
}

connect_client() {
  edit_rule "$1" "$(rule_path "$2")"
  edit_skill "$1" "$(skill_path "$2")"
}

integrations() {
  local mode="$1" client answer
  shift
  if [ "$#" -eq 0 ]; then
    if [ ! -t 0 ]; then
      printf '%s\n' 'Specify agents explicitly in non-interactive mode.' >&2
      return 2
    fi
    for client in codex claude antigravity opencode; do
      if installed_client "$client"; then
        printf '%s %s (detected)? [Y/n] ' "$mode" "$client"
        IFS= read -r answer
        case "$answer" in n|N|no|NO) continue ;; esac
      else
        printf '%s %s (not detected)? [y/N] ' "$mode" "$client"
        IFS= read -r answer
        case "$answer" in y|Y|yes|YES) ;; *) continue ;; esac
      fi
      connect_client "$mode" "$client"
    done
  else
    for client in "$@"; do rule_path "$client" >/dev/null; done
    for client in "$@"; do connect_client "$mode" "$client"; done
  fi
}

project_root() {
  local start dir parent repository
  start="$(cd "$1" && pwd -P)" || return 1
  repository="$(git -C "$start" rev-parse --show-toplevel 2>/dev/null || true)"
  if [ -n "$repository" ]; then repository="$(cd "$repository" && pwd -P)"; fi
  dir="$start"
  while :; do
    if [ -e "$dir/.agentik/project-state" ] || [ -L "$dir/.agentik" ]; then
      printf '%s\n' "$dir"; return
    fi
    if [ -n "$repository" ] && [ "$dir" = "$repository" ]; then
      printf '%s\n' "$dir"; return
    fi
    if [ "$dir" = / ] || [ "$dir" = "$HOME" ]; then break; fi
    parent="$(dirname "$dir")"
    [ "$dir" != "$parent" ] || break
    dir="$parent"
  done
  printf '%s\n' "$start"
}

project_status() {
  local root="$1" state version
  if [ -L "$root/.agentik" ] || [ -L "$root/.agentik/project-state" ] || [ -L "$root/.agentik/version" ]; then
    printf '%s\n' invalid
  elif [ -f "$root/.agentik/project-state" ]; then
    IFS= read -r state < "$root/.agentik/project-state" || :
    case "$state" in
      pending)
        if [ "$(decision "$root" declined)" = yes ]; then printf '%s\n' declined; else printf '%s\n' pending; fi ;;
      configured)
        if [ ! -f "$root/.agentik/version" ]; then printf '%s\n' invalid; return; fi
        version="$(<"$root/.agentik/version")"
        if [ "$version" = "$kit_version" ]; then printf '%s\n' configured
        elif [ "$(decision "$root" deferred)" = "$kit_version" ]; then printf '%s\n' deferred
        else printf '%s\n' version-mismatch; fi ;;
      *) printf '%s\n' invalid ;;
    esac
  elif [ "$(decision "$root" declined)" = yes ]; then
    printf '%s\n' declined
  elif [ -f "$root/AGENTS.md" ] && [ -f "$root/docs/onboarding-protocol.md" ] && [ -f "$root/scripts/verify-project.sh" ]; then
    printf '%s\n' legacy
  else
    printf '%s\n' unconfigured
  fi
}

decision_dir() {
  local sum
  sum="$(printf '%s' "$1" | cksum)"
  printf '%s/projects/%s\n' "$config_dir" "${sum// /-}"
}

decision() {
  local dir
  dir="$(decision_dir "$1")"
  if [ -f "$dir/root" ] && [ "$(<"$dir/root")" = "$1" ] && [ -f "$dir/$2" ]; then
    printf '%s' "$(<"$dir/$2")"
  fi
}

save_decision() {
  local dir
  dir="$(decision_dir "$1")"
  mkdir -p "$dir"
  if [ -e "$dir/root" ] && [ "$(<"$dir/root")" != "$1" ]; then
    printf '%s\n' 'Project identity collision. No decision saved.' >&2; return 1
  fi
  printf '%s\n' "$1" > "$dir/root"
  printf '%s\n' "$3" > "$dir/$2"
}

ensure_state_dir() {
  [ ! -L "$root/.agentik" ] && [ ! -L "$root/.agentik/project-state" ] && [ ! -L "$root/.agentik/version" ] || {
    printf '%s\n' 'Invalid project state paths.' >&2; return 1;
  }
  mkdir -p "$root/.agentik"
}

command="${1:-help}"
case "$command" in
  help|-h|--help) usage; exit 0 ;;
  version|--version) printf '%s\n' "$kit_version"; exit 0 ;;
  template-root) printf '%s\n' "$kit_dir"; exit 0 ;;
  protocol) sed -n '1,$p' "$kit_dir/docs/onboarding-protocol.md"; exit 0 ;;
  setup|uninstall) shift; integrations "$command" "$@"; exit ;;
  status|preview|prepare|complete|decline|defer|update) ;;
  *) usage >&2; exit 2 ;;
esac
[ "$#" -le 2 ] || { usage >&2; exit 2; }
root="$(project_root "${2:-.}")"
state="$(project_status "$root")"
if [ "$state" = invalid ]; then
  printf '%s\n' 'Invalid project state. Inspect .agentik before proceeding.' >&2
  exit 1
fi

case "$command" in
  status)
    printf 'Project: %s\nState: %s\nInstalled kit: %s\n' "$root" "$state" "$kit_version"
    if [ -f "$root/.agentik/version" ]; then printf 'Project kit: %s\n' "$(<"$root/.agentik/version")"; fi
    ;;
  preview)
    if [ -f "$(rule_path claude)" ] && grep -Fxq "$begin" "$(rule_path claude)"; then
      bash "$kit_dir/scripts/init-project.sh" --dry-run --with-claude "$root"
    else
      bash "$kit_dir/scripts/init-project.sh" --dry-run "$root"
    fi
    ;;
  decline)
    if [ "$state" = configured ] || [ "$state" = version-mismatch ] || [ "$state" = deferred ]; then
      printf '%s\n' 'Use defer for version reconciliation.' >&2; exit 2
    fi
    save_decision "$root" declined yes
    ;;
  defer)
    if [ "$state" != version-mismatch ] && [ "$state" != deferred ]; then
      printf '%s\n' 'No version reconciliation to defer.' >&2; exit 2
    fi
    save_decision "$root" deferred "$kit_version"
    ;;
  prepare|update)
    if [ "$state" = configured ]; then
      printf '%s\n' 'Project already configured. No changes applied.'; exit 0
    fi
    if [ "$command" = prepare ] && [ "$state" = legacy ]; then
      printf '%s\n' 'Existing kit detected. Review and adopt its current configuration.'; exit 0
    fi
    ensure_state_dir
    if [ -f "$(rule_path claude)" ] && grep -Fxq "$begin" "$(rule_path claude)"; then
      bash "$kit_dir/scripts/init-project.sh" --with-claude "$root"
    else
      bash "$kit_dir/scripts/init-project.sh" "$root"
    fi
    save_decision "$root" declined no
    printf '%s\n' pending > "$root/.agentik/project-state"
    printf '%s\n' 'Complete the project-specific onboarding protocol with the active agent.'
    ;;
  complete)
    for required in AGENTS.md docs/onboarding-protocol.md scripts/verify-project.sh scripts/verification-profile.tsv; do
      [ -f "$root/$required" ] || { printf 'Missing required onboarding file: %s\n' "$required" >&2; exit 1; }
    done
    if ! (cd "$root" && bash scripts/verify-project.sh); then
      printf '%s\n' 'Verification failed; onboarding remains incomplete.' >&2; exit 1
    fi
    ensure_state_dir
    printf '%s\n' "$kit_version" > "$root/.agentik/version"
    save_decision "$root" declined no
    printf '%s\n' configured > "$root/.agentik/project-state"
    printf '%s\n' 'Project onboarding recorded.'
    ;;
esac
