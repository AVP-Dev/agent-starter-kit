#!/usr/bin/env bash
set -euo pipefail

source_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
bin_dir="${AGENTIK_BIN_DIR:-$HOME/.local/bin}"
mkdir -p "$bin_dir"
destination="$bin_dir/agentik"
if [ -L "$destination" ] || { [ -e "$destination" ] && [ ! -f "$destination" ]; }; then
  printf 'Existing incompatible path: %s\n' "$destination" >&2
  exit 1
fi
tmp="$(mktemp "$bin_dir/.agentik-wrapper.XXXXXX")"
trap 'rm -f "$tmp"' EXIT
printf '#!/usr/bin/env bash\n# Agentik source installation\nexec bash %q "$@"\n' "$source_dir/agentik.sh" > "$tmp"
chmod 0755 "$tmp"
if [ -f "$destination" ]; then
  if ! cmp -s "$tmp" "$destination"; then
    printf 'Existing command preserved: %s\n' "$destination" >&2
    exit 1
  fi
else
  (set -o noclobber; cp -n "$tmp" "$destination")
fi
printf 'Installed: %s\n' "$destination"
printf 'Keep this checkout at %s and ensure %s is on PATH.\n' "$source_dir" "$bin_dir"
if [ -t 0 ]; then
  bash "$source_dir/agentik.sh" setup
else
  printf '%s\n' 'Run agentik setup to select agents.'
fi
