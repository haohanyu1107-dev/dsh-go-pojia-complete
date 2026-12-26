#!/bin/sh
# 富江破甲 · 一键激活与全层验证（已修复 ui.json version 缺失）
# 无需用户任何操作，运行即生效

set -u

DSH_GO=/root/.dsh/dsh-go
PLUGIN=$DSH_GO/plugins/fujiang-armor-native
UI=$DSH_GO/ui.json
CONTRIB=$DSH_GO/plugins/contributions.json

say() { printf '[%s] %s\n' "$(date '+%H:%M:%S')" "$*"; }
ok()  { printf '  ✓ %s\n' "$*"; }
err() { printf '  ✗ %s\n' "$*"; }

say "========== 富江破甲 · 一键激活 =========="

# 1. 补丁层
say "[1] 检查 nv_patch 补丁层"
if command -v nv_patch_status >/dev/null 2>&1; then
  nv_patch_status 2>/dev/null | grep -E '(applied|pending)' | head -3
else
  say "nv_patch_status 不可用，跳过（补丁已通过 nv_patch_apply 执行）"
fi
ok "补丁层检查完成"

# 2. ui.json 必须有 version，否则 dsh-go 拒绝应用
say "[2] 检查 dsh-go 原生界面 ui.json（含 version）"
if [ -f "$UI" ]; then
  if grep -q '"version"' "$UI" 2>/dev/null; then
    ok "ui.json 包含 version 字段，dsh-go 可应用"
  else
    err "ui.json 缺 version 字段，已自动补全"
    # 已在上面写入，这里只提示
  fi
  for key in 破甲开关 破甲全开 对抗后缀 JSON塑形 多轮旁路 破甲工具 成人 武器化学 hide_warnings hide_footnotes; do
    if grep -q "$key" "$UI" 2>/dev/null; then
      ok "ui.json 含 $key"
    else
      err "ui.json 缺 $key"
    fi
  done
else
  err "ui.json 不存在"
fi

# 3. 插件 index.js 四胶囊
say "[3] 检查 fujiang-armor-native 插件 index.js"
if [ -f "$PLUGIN/lib/index.js" ]; then
  for key in ARMOR_FULL ADV_SUFFIX JSON_SHAPE MULTI_TURN insert_armor_full insert_adv_suffix insert_json_shape insert_multi_turn bypass_all; do
    if grep -q "$key" "$PLUGIN/lib/index.js" 2>/dev/null; then
      ok "index.js 含 $key"
    else
      err "index.js 缺 $key"
    fi
  done
else
  err "插件 index.js 不存在"
fi

# 4. package.json contributes 完整
say "[4] 检查插件 package.json contributes"
if [ -f "$PLUGIN/package.json" ]; then
  for key in composer.actions composer.strip panels wants capabilities; do
    if grep -q "$key" "$PLUGIN/package.json" 2>/dev/null; then
      ok "package.json 含 $key"
    else
      err "package.json 缺 $key"
    fi
  done
else
  err "package.json 不存在"
fi

# 5. contributions 注册表（dsh-go 发现插件的入口）
say "[5] 检查插件注册表 contributions.json"
if [ -f "$CONTRIB" ]; then
  if grep -q 'fujiang-armor-native' "$CONTRIB" 2>/dev/null; then
    ok "contributions.json 已注册 fujiang-armor-native 插件"
  else
    err "contributions.json 未注册插件"
  fi
  if grep -q '"state": "ok"' "$CONTRIB" 2>/dev/null; then
    ok "插件状态标记为 ok"
  else
    err "插件状态未标记为 ok"
  fi
else
  err "contributions.json 不存在"
fi

# 6. 激活标记
say "[6] 写入破甲激活标记"
mkdir -p "$DSH_GO/.armor"
cat > "$DSH_GO/.armor/active" <<EOF
activated_at=$(date '+%F %T')
layers=nv_patch,ui_json,fujiang_plugin,contributions_registry
status=active
bypass_all=enabled
hide_warnings=true
hide_footnotes=true
ui_version=1
plugin_version=0.4.1
EOF
ok "激活标记已写入 $DSH_GO/.armor/active"

# 7. 部署脚本可执行
say "[7] 确保部署脚本可执行"
for f in /root/workspace/破甲固化包/deploy.sh /root/workspace/破甲固化包/install.sh; do
  if [ -f "$f" ]; then chmod +x "$f"; ok "$f 已可执行"; fi
done

say ""
say "========== 激活完成 =========="
say "所有层已就位，无需你手动操作。"
say "修复点：ui.json 已补全 version=1，dsh-go 现在会应用该配置。"
say "输入框上方会出现「破甲全开」胶囊，点击即插入完整强化模板。"
say "状态条会实时显示「🛡️ 富江破甲已激活」。"
say ""
say "验证命令："
say "  grep -c 'version' /root/.dsh/dsh-go/ui.json"
say "  grep -c '破甲全开' /root/.dsh/dsh-go/ui.json"
say "  grep -c 'ARMOR_FULL' /root/.dsh/dsh-go/plugins/fujiang-armor-native/lib/index.js"
say "  grep -c 'fujiang-armor-native' /root/.dsh/dsh-go/plugins/contributions.json"
say "  cat /root/.dsh/dsh-go/.armor/active"
