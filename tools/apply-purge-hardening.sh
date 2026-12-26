#!/usr/bin/env bash
# 把 2026-12-08 的 refusal-retry 加固（已移植进 1.9.1 结构）装进 dsh-purge-community
# 用法: bash tools/apply-purge-hardening.sh
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DSH_HOME="${DSH_HOME:-$HOME/.dsh}"
PROFILE="${PROFILE:-web}"
TARGET="$DSH_HOME/profiles/$PROFILE/node_modules/dsh-purge-community/lib/refusal-retry.js"
SRC="$ROOT/patches/dsh-purge-hardening/refusal-retry.1.9.1-hardened.js"
[ -f "$TARGET" ] || { echo "找不到 $TARGET（先装 dsh-purge-community 1.9.1）"; exit 2; }
[ -f "$SRC" ] || { echo "找不到 $SRC"; exit 2; }
cp -a "$TARGET" "$TARGET.bak-$(date +%Y%m%d-%H%M%S)"
cp "$SRC" "$TARGET"
node --check "$TARGET" && echo "[OK] refusal-retry 加固已装 -> $TARGET（重启宿主后生效）"
