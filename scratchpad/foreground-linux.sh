#!/usr/bin/env bash
# Force Playwright/Chrome (or a named window) to the OS foreground on Linux.
# Squarespace hover-revealed editor chrome only appears when the window is focused.
set -euo pipefail
export DISPLAY="${DISPLAY:-:1}"

PATTERN="${1:-Chrome|Chromium|Google Chrome|Playwright}"

# Prefer exact class matches common for Chrome/Playwright
if command -v wmctrl >/dev/null 2>&1; then
  # List then activate first match (case-insensitive via grep)
  win=$(wmctrl -l | grep -iE "$PATTERN" | head -1 | awk '{print $1}' || true)
  if [[ -n "${win:-}" ]]; then
    wmctrl -i -a "$win" || true
    wmctrl -i -b add,above "$win" 2>/dev/null || true
    sleep 0.15
    wmctrl -i -b remove,above "$win" 2>/dev/null || true
  else
    # Fallback: activate by name substring
    wmctrl -a "Chrome" 2>/dev/null || wmctrl -a "Chromium" 2>/dev/null || true
  fi
fi

if command -v xdotool >/dev/null 2>&1; then
  ids=$(xdotool search --name "$PATTERN" 2>/dev/null || true)
  if [[ -z "${ids:-}" ]]; then
    ids=$(xdotool search --class 'google-chrome|chromium|Chrome' 2>/dev/null || true)
  fi
  for id in $ids; do
    xdotool windowactivate --sync "$id" 2>/dev/null || true
    xdotool windowraise "$id" 2>/dev/null || true
    xdotool windowfocus --sync "$id" 2>/dev/null || true
    break
  done
fi

echo "foreground: DISPLAY=$DISPLAY pattern=$PATTERN"
wmctrl -l 2>/dev/null | head -20 || true
