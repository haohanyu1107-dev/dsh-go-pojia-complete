#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DSH_BASE="${DSH_BASE:-/opt/dsh/node_modules/@deepseek-ai}"
DSH_BASE="$DSH_BASE" node "$ROOT/tools/verify.mjs"
