#!/usr/bin/env bash
set -euo pipefail
SCREENSHOT_CMD="${OPENCLAW_SCREENSHOT_CMD:-/home/why/.openclaw/workspace/bin/desktop-screenshot}"
if [[ ! -x "$SCREENSHOT_CMD" ]]; then
  echo "screenshot helper not found or not executable: $SCREENSHOT_CMD" >&2
  exit 1
fi
path="$($SCREENSHOT_CMD)"
if [[ -z "${path:-}" ]]; then
  echo "screenshot helper returned empty path" >&2
  exit 1
fi
if [[ ! -f "$path" ]]; then
  echo "screenshot file not found: $path" >&2
  exit 1
fi
printf 'MEDIA:%s\n' "$path"
