#!/usr/bin/env bash
# Linux setup for the token-saving mods (Ubuntu, Kubuntu and other Debian-based systems).
#
# What it does:
#   1. Checks which helper programs are missing.
#   2. Installs the missing ones with apt (not with --dry-run).
#   3. Prints the settings.json lines we suggest. It does not change settings.json
#      unless you pass --apply-settings, and then it only adds "deny" rules for secret files.
#
# Usage:
#   scripts/linux-setup.sh --dry-run          show what would happen, change nothing
#   scripts/linux-setup.sh                    install missing packages
#   scripts/linux-setup.sh --apply-settings   also add the deny rules (a backup is made first)
set -euo pipefail

DRY=0
APPLY=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY=1 ;;
    --apply-settings) APPLY=1 ;;
    -h|--help) sed -n '2,16p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "Unknown option: $arg (use --help)" >&2; exit 2 ;;
  esac
done

if [ "$(uname -s)" != "Linux" ]; then
  echo "This script is for Linux. Use INSTALL.md on Windows." >&2
  exit 1
fi

run() {
  if [ "$DRY" = 1 ]; then echo "[dry-run] $*"; else echo "+ $*"; "$@"; fi
}

# program to check -> apt package -> which mod needs it
declare -a CHECKS=(
  "magick|convert|imagemagick|efficient-browser-use (shrinks screenshots)"
  "pdftotext|pdftotext|poppler-utils|input-router (reads PDFs)"
  "wl-copy|wl-copy|wl-clipboard|handoff (copy on Wayland) and image paste in Claude Code"
  "xclip|xclip|xclip|handoff (copy on X11)"
  "xdg-open|xdg-open|xdg-utils|handoff, savings-proof, research-router (open files)"
  "python3|python3|python3|cache-clock (reads the cache length)"
  "jq|jq|jq|this script and general use"
  "rg|rg|ripgrep|fast search"
)

missing=()
echo "Checking helper programs:"
for row in "${CHECKS[@]}"; do
  IFS='|' read -r prog alt pkg why <<<"$row"
  if command -v "$prog" >/dev/null 2>&1 || command -v "$alt" >/dev/null 2>&1; then
    printf '  ok       %-12s %s\n' "$prog" "$why"
  else
    printf '  MISSING  %-12s %s  (apt: %s)\n' "$prog" "$why" "$pkg"
    missing+=("$pkg")
  fi
done

# Claude Code needs wl-paste for image paste on Wayland. It comes with wl-clipboard.
if [ "${XDG_SESSION_TYPE:-}" = "wayland" ]; then
  echo "Session type: Wayland. xclip cannot read the Wayland clipboard, so wl-clipboard is needed."
fi

if [ "${#missing[@]}" -gt 0 ]; then
  # Remove duplicates, keep order.
  mapfile -t pkgs < <(printf '%s\n' "${missing[@]}" | awk '!seen[$0]++')
  echo
  echo "Installing: ${pkgs[*]}"
  run sudo apt-get install -y "${pkgs[@]}"
else
  echo "Nothing to install."
fi

echo
echo "Suggested ~/.claude/settings.json lines (printed only; check each name in the docs first:"
echo "https://code.claude.com/docs/en/env-vars):"
cat <<'JSON'
{
  "env": {
    "CLAUDE_CODE_NO_FLICKER": "1"
  }
}
JSON
echo "Other names worth checking in the docs: ENABLE_TOOL_SEARCH, CLAUDE_AUTOCOMPACT_PCT_OVERRIDE, CLAUDE_CODE_SUBAGENT_MODEL."

SETTINGS="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/settings.json"
DENY='["Read(~/.ssh/**)","Read(~/.aws/**)","Read(~/.gnupg/**)","Read(./.env)","Read(./.env.*)"]'
echo
if [ "$APPLY" = 1 ]; then
  command -v jq >/dev/null 2>&1 || { echo "jq is needed for --apply-settings. Run without --dry-run first." >&2; exit 1; }
  if [ "$DRY" = 1 ]; then
    echo "[dry-run] would add these deny rules to $SETTINGS: $DENY"
  else
    mkdir -p "$(dirname "$SETTINGS")"
    [ -f "$SETTINGS" ] || echo '{}' > "$SETTINGS"
    backup="$SETTINGS.bak.$(date +%Y%m%d-%H%M%S)"
    cp "$SETTINGS" "$backup"
    tmp="$(mktemp)"
    jq --argjson rules "$DENY" '.permissions.deny = (((.permissions.deny // []) + $rules) | unique)' "$SETTINGS" > "$tmp"
    mv "$tmp" "$SETTINGS"
    echo "Added deny rules to $SETTINGS. Backup: $backup"
  fi
else
  echo "Deny rules for secret files (not applied; add --apply-settings to add them):"
  echo "  $DENY"
fi

echo
echo "Next: in Claude Code run /plugin marketplace add augustojse/token-saving-mods, then see INSTALL-LINUX.md."
