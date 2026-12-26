#!/usr/bin/env bash
# 回滚到 deploy.sh 留下的备份点
# 用法: bash tools/rollback.sh <备份时间戳目录名>
set -euo pipefail
DSH_HOME="${DSH_HOME:-$HOME/.dsh}"
PROFILE="${PROFILE:-web}"
STAMP="${1:-}"
[ -n "$STAMP" ] || { echo "用法: bash tools/rollback.sh <备份名>"; ls -1 "$DSH_HOME/plugin-backups" | grep dsh-pojia-complete | tail -5; exit 2; }
BK="$DSH_HOME/plugin-backups/$STAMP"
[ -d "$BK" ] || { echo "备份不存在: $BK"; exit 2; }
for d in plugins/dsh-infinite-gen-n plugins/fujiang-armor dsh-go/plugins/fujiang-armor-native; do
  if [ -d "$BK/$d" ]; then rm -rf "$DSH_HOME/$d"; mkdir -p "$(dirname "$DSH_HOME/$d")"; cp -a "$BK/$d" "$DSH_HOME/$d"; fi
done
[ -f "$BK/profile/package.json" ] && cp -a "$BK/profile/package.json" "$DSH_HOME/profiles/$PROFILE/package.json"
[ -f "$BK/profile/pnpm-lock.yaml" ] && cp -a "$BK/profile/pnpm-lock.yaml" "$DSH_HOME/profiles/$PROFILE/pnpm-lock.yaml"
[ -f "$BK/profile/cordis.patch.yml" ] && cp -a "$BK/profile/cordis.patch.yml" "$DSH_HOME/profiles/$PROFILE/cordis.patch.yml"
(cd "$DSH_HOME/profiles/$PROFILE" && pnpm install --force --ignore-workspace-root-check >/dev/null 2>&1 || true)
echo "回滚完成，重启 DSH 生效"
