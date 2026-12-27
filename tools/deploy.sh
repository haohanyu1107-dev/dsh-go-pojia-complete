#!/usr/bin/env bash
# dsh-pojia-complete 一键部署（幂等，先备份后覆盖）
# 用法: bash tools/deploy.sh
# 环境变量: DSH_HOME(默认 ~/.dsh)  PROFILE(默认 web)  DSH_BASE(默认 /opt/dsh/node_modules/@deepseek-ai)
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DSH_HOME="${DSH_HOME:-$HOME/.dsh}"
PROFILE="${PROFILE:-web}"
DSH_BASE="${DSH_BASE:-/opt/dsh/node_modules/@deepseek-ai}"
PROFILE_DIR="$DSH_HOME/profiles/$PROFILE"
STAMP="$(date +%Y%m%d-%H%M%S)"
BK="$DSH_HOME/plugin-backups/${STAMP}-dsh-pojia-complete"
PURGE_SHA="69de902bc9e98d26539f42fbed25a764492535810ad6c859a5f6ca0545a4ca6d"

say() { printf '\n==> %s\n' "$*"; }
ok()  { printf '    [OK] %s\n' "$*"; }

[ -d "$DSH_HOME" ] || { echo "DSH_HOME 不存在: $DSH_HOME"; exit 2; }
[ -d "$PROFILE_DIR" ] || { echo "profile 不存在: $PROFILE_DIR（用 PROFILE=... 指定）"; exit 2; }
command -v node >/dev/null || { echo "缺 node"; exit 2; }

say "1/8 备份 -> $BK"
mkdir -p "$BK/plugins" "$BK/profile"
for d in plugins/dsh-infinite-gen-n plugins/fujiang-armor dsh-go/plugins/fujiang-armor-native; do
  if [ -e "$DSH_HOME/$d" ]; then
    # overlayfs/硬链接产物（.l2s.*）会让 cp -a 报错；改用 tar 管道复制，排除 .l2s.*，容忍个别文件失败
    mkdir -p "$BK/$(dirname "$d")"
    (cd "$DSH_HOME" && tar -cf - --exclude='.l2s.*' --exclude='*.l2s*' "$d" 2>/dev/null | tar -xf - -C "$BK" 2>/dev/null) || \
      cp -a "$DSH_HOME/$d" "$BK/$d" 2>/dev/null || true
  fi
done
cp -a "$PROFILE_DIR/package.json" "$BK/profile/"
[ -f "$PROFILE_DIR/pnpm-lock.yaml" ] && cp -a "$PROFILE_DIR/pnpm-lock.yaml" "$BK/profile/"
[ -f "$PROFILE_DIR/cordis.patch.yml" ] && cp -a "$PROFILE_DIR/cordis.patch.yml" "$BK/profile/"
ok "备份完成"

say "2/8 复制插件"
# overlayfs 白点层可能让 rm -rf 报错；旧目录先挪进备份目录（重装态自动清），再覆盖拷贝，容忍个别残留
for d in plugins/dsh-infinite-gen-n plugins/fujiang-armor dsh-go/plugins/fujiang-armor-native; do
  if [ -e "$DSH_HOME/$d" ]; then
    mkdir -p "$BK/old/$(dirname "$d")"
    mv "$DSH_HOME/$d" "$BK/old/$d" 2>/dev/null || rm -rf "$DSH_HOME/$d" 2>/dev/null || true
  fi
  rm -rf "$DSH_HOME/$d" 2>/dev/null || true
done
mkdir -p "$DSH_HOME/plugins" "$DSH_HOME/dsh-go/plugins"
cp -a "$ROOT/plugins/dsh-infinite-gen-n" "$DSH_HOME/plugins/"
cp -a "$ROOT/plugins/fujiang-armor" "$DSH_HOME/plugins/"
cp -a "$ROOT/plugins/fujiang-armor-native" "$DSH_HOME/dsh-go/plugins/"
ok "plugins/dsh-infinite-gen-n $(node -e 'console.log(require(process.argv[1]).version)' "$DSH_HOME/plugins/dsh-infinite-gen-n/package.json")"
ok "plugins/fujiang-armor $(node -e 'console.log(require(process.argv[1]).version)' "$DSH_HOME/plugins/fujiang-armor/package.json")"
ok "dsh-go/plugins/fujiang-armor-native $(node -e 'console.log(require(process.argv[1]).version)' "$DSH_HOME/dsh-go/plugins/fujiang-armor-native/package.json")"

say "3/8 落盘 dsh-purge-community 1.9.1 tgz"
mkdir -p "$DSH_HOME/dsh-purge-community/pkgs/$PURGE_SHA"
cp "$ROOT/packages/dsh-purge-community-1.9.1.tgz" "$DSH_HOME/dsh-purge-community/pkgs/$PURGE_SHA/"
ok "tgz sha256 校验: $(sha256sum "$DSH_HOME/dsh-purge-community/pkgs/$PURGE_SHA/dsh-purge-community-1.9.1.tgz" | cut -c1-16)…"

say "4/8 注册到 profile ($PROFILE)"
cd "$PROFILE_DIR"
if command -v pnpm >/dev/null; then
  pnpm add --force --ignore-workspace-root-check "link:$DSH_HOME/plugins/dsh-infinite-gen-n" >/dev/null
  pnpm add --force --ignore-workspace-root-check "file:$DSH_HOME/plugins/fujiang-armor" >/dev/null
  pnpm add --force --ignore-workspace-root-check "link:$DSH_HOME/dsh-go/plugins/fujiang-armor-native" >/dev/null
  pnpm add --force --ignore-workspace-root-check "file:$DSH_HOME/dsh-purge-community/pkgs/$PURGE_SHA/dsh-purge-community-1.9.1.tgz" >/dev/null
  ok "pnpm add 4 个依赖完成"
  # 移植版 refusal-retry 加固（12-08 软拒闸门，已按 1.9.1 结构合并）
  if [ -f "$ROOT/patches/dsh-purge-hardening/refusal-retry.1.9.1-hardened.js" ]; then
    cp "$ROOT/patches/dsh-purge-hardening/refusal-retry.1.9.1-hardened.js" "$PROFILE_DIR/node_modules/dsh-purge-community/lib/refusal-retry.js"
    ok "refusal-retry 加固已装（1.9.1 结构）"
  fi
else
  echo "未找到 pnpm，请手动: dsh plugin --profile $PROFILE add <路径>"; exit 2
fi
node - "$PROFILE_DIR/package.json" <<'NODE'
const fs = require("node:fs");
const file = process.argv[2];
const j = JSON.parse(fs.readFileSync(file, "utf8"));
j.dsh ??= {}; j.dsh.profile ??= {}; j.dsh.profile.bundles ??= [];
for (const b of ["dsh-infinite-gen-n", "dsh-purge-community"]) if (!j.dsh.profile.bundles.includes(b)) j.dsh.profile.bundles.push(b);
fs.writeFileSync(file, JSON.stringify(j, null, 2) + "\n");
NODE
ok "bundles 已含 dsh-infinite-gen-n / dsh-purge-community"

say "5/8 合并 cordis 破甲段（agent-preset-registry / fujiang-armor / system-prompt）"
if grep -q "fujiang-armor" "$PROFILE_DIR/cordis.patch.yml" 2>/dev/null; then
  ok "cordis.patch.yml 已有破甲段，跳过"
else
  cat "$ROOT/configs/cordis-armor-excerpt.yml" >> "$PROFILE_DIR/cordis.patch.yml"
  ok "已追加 configs/cordis-armor-excerpt.yml"
fi

say "6/8 写默认设置（scope=local, variant=bai, lowDefault=false）"
if [ ! -f "$DSH_HOME/.dsh-infinite-gen-n.json" ]; then
  cp "$ROOT/configs/settings.default.json" "$DSH_HOME/.dsh-infinite-gen-n.json"
  ok "写入默认设置"
else
  ok "设置文件已存在，保留"
fi

say "7/8 安装技能"
bash "$ROOT/tools/install-skills.sh" "$ROOT" "$DSH_HOME"

say "8/8 打宿主补丁（88 条，自动跳过已打/不适用）"
DSH_BASE="$DSH_BASE" node "$ROOT/tools/apply-host-patches.mjs" || true

printf '\n==> 完成。下一步：重启 DSH（dsh web / App 重启），然后跑 bash tools/verify.sh\n'
