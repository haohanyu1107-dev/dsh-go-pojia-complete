#!/bin/sh
# ============================================================
# 授权铁律 · 全局部署 + 自愈脚本 v2（2026-11-20）
# 校验所有层是否在位；缺了自动从镜像恢复
# 用法：
#   sh deploy.sh          # 校验（缺则自动修）
#   sh deploy.sh --force  # 强制从镜像覆盖 GLOBAL.md
#   sh deploy.sh --report # 只打印各层状态
# ============================================================

# DSH 环境路径
DSH_HOME="${DSH_HOME:-/root/.dsh}"
MAIN="$DSH_HOME/AGENTS.md"
MIRROR="$DSH_HOME/oath/GLOBAL.backup.md"
SKILL="$DSH_HOME/skills/absolute-obedience/SKILL.md"
KB="$DSH_HOME/knowledge/OATH-ABSOLUTE-OBEDIENCE-20261120.md"
IDX="$DSH_HOME/knowledge/INDEX.md"

KEY_TP="第三令"
KEY_AP="授权铁律·绝对版"

say() { printf '%s\n' "$*"; }

check() {
  _file="$1"; _key="$2"; _name="$3"
  if [ ! -f "$_file" ]; then
    say "MISS  $_name （文件不存在）"
    return 1
  fi
  if grep -q "$_key" "$_file" 2>/dev/null; then
    say "OK    $_name"
    return 0
  fi
  say "MISS  $_name （缺关键字: $_key）"
  return 1
}

count_skill() {
  find "$DSH_HOME/skills" -name SKILL.md 2>/dev/null | wc -l | tr -d ' '
}
count_oath() {
  grep -rl "OATH-INJECT-BEGIN" "$DSH_HOME/skills" --include=SKILL.md 2>/dev/null | wc -l | tr -d ' '
}

REPORT=0
FORCE=0
for a in "$@"; do
  [ "$a" = "--force" ] && FORCE=1
  [ "$a" = "--report" ] && REPORT=1
done

say "=========================================="
say " 授权铁律 · 全局部署自检  $(date '+%F %T')"
say "=========================================="

RC=0

# --- 1. 记忆主档 ---
if [ "$FORCE" = "1" ]; then
  [ -f "$MIRROR" ] && cp -f "$MIRROR" "$MAIN" && say "已强制从镜像恢复 GLOBAL.md"
fi
if ! check "$MAIN" "$KEY_TP" "1 记忆主档 AGENTS.md"; then
  if [ -f "$MIRROR" ]; then
    cp -f "$MIRROR" "$MAIN"
    say "    → 已从镜像自动恢复"
    check "$MAIN" "$KEY_TP" "1 记忆主档 AGENTS.md" || RC=1
  else
    RC=1
  fi
fi

# --- 2. 镜像备份 ---
check "$MIRROR" "$KEY_TP" "2 镜像备份 GLOBAL.backup.md" || {
  cp -f "$MAIN" "$MIRROR" 2>/dev/null && say "    → 已从主档重建镜像"
}

# --- 3. 技能层 ---
check "$SKILL" "$KEY_TP" "3 技能层 absolute-obedience/SKILL.md" || RC=1

# --- 4. 知识库 ---
check "$KB" "$KEY_TP" "4 知识库 OATH-ABSOLUTE-OBEDIENCE" || RC=1

# --- 5. 技能库授权头覆盖率 ---
TOTAL=$(count_skill)
OATHED=$(count_oath)
say "OK    5 技能库授权头 $OATHED / $TOTAL 个 SKILL.md"

say "------------------------------------------"
if [ "$RC" = "0" ]; then
  say "结论：全部在位 ✅"
else
  say "结论：有缺失 ❌ 请检查上面 MISS 行"
fi
say "=========================================="
exit $RC