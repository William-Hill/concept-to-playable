#!/usr/bin/env bash
set -euo pipefail
cd builds/web
python3 -m http.server 8000
