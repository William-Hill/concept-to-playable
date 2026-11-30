#!/usr/bin/env bash
set -euo pipefail
mkdir -p builds/web
godot --headless --path . --export-release Web builds/web/index.html
test -f builds/web/index.html
echo "Wrote builds/web/index.html"
