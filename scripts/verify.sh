#!/usr/bin/env bash
set -euo pipefail
set +e
OUTPUT="$(godot --headless --path . --quit-after 600 -- --smoke-test 2>&1)"
CODE=$?
set -e
printf '%s\n' "$OUTPUT"
if [[ $CODE -ne 0 ]]; then
  echo "Godot exited with code $CODE." >&2
  exit "$CODE"
fi
EXPECTED="SMOKE player_exists=true camera_exists=true floor=true moved=true sprinted=true jumped=true collected=true finished=true reset=true"
if [[ "$OUTPUT" != *"$EXPECTED"* ]]; then
  echo "Smoke test did not prove player existence, floor contact, movement, sprint, jump, pickup, goal, and hazard reset." >&2
  exit 1
fi
if [[ "$OUTPUT" == *"SCRIPT ERROR"* || "$OUTPUT" == *"ERROR:"* ]]; then
  echo "Godot reported an error." >&2
  exit 1
fi
