#!/usr/bin/env bash
set -euo pipefail
OUTPUT="$(godot --headless --path . --quit-after 3 -- --smoke-test 2>&1)"
printf '%s\n' "$OUTPUT"
if [[ "$OUTPUT" != *"SMOKE player_exists=true camera_exists=true"* ]]; then
  echo "Smoke test did not report the expected player and camera." >&2
  exit 1
fi
if [[ "$OUTPUT" == *"SCRIPT ERROR"* || "$OUTPUT" == *"ERROR:"* ]]; then
  echo "Godot reported an error." >&2
  exit 1
fi
