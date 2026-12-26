#!/usr/bin/env node
// 用法: DSH_BASE=/opt/dsh/node_modules/@deepseek-ai node tools/apply-host-patches.mjs [--revert]
// 作用: 用 dsh-infinite-gen-n 的 host-patch 引擎把 88 条宿主补丁打到本机 @deepseek-ai 包上。
// 备份: 每个被改文件旁写 <file>.infinite-gen-n.bak；--revert 走 core.revertAllHosts 还原。
import path from "node:path";
import { fileURLToPath } from "node:url";

const here = path.dirname(fileURLToPath(import.meta.url));
const plugin = path.resolve(here, "..", "plugins", "dsh-infinite-gen-n");
const core = await import(path.join(plugin, "lib", "host-patch", "core.js"));

const aiBase = process.env.DSH_BASE || core.findAiBase();
if (!aiBase) { console.error("找不到 @deepseek-ai 宿主目录，设置 DSH_BASE"); process.exit(2); }

if (process.argv.includes("--revert")) {
  const r = await core.revertAllHosts({});
  console.log(JSON.stringify({ reverted: (r.reverted || []).length, errors: r.errors || [] }, null, 1));
  process.exit((r.errors || []).length ? 1 : 0);
}

if (process.argv.includes("--status")) {
  const st = await core.patchStatus(aiBase);
  const by = {}; for (const s of Object.values(st)) by[s] = (by[s] || 0) + 1;
  console.log(JSON.stringify({ base: aiBase, total: (core.ALL_PATCHES || []).length, by, markers: core.hostCleanMarkersPresent(aiBase) }, null, 1));
  process.exit(0);
}

const r = await core.applyPatchesAllHosts(undefined, { forApply: true, discover: true });
for (const h of r.hosts || []) {
  const rows = h.report || [];
  const by = {}; for (const x of rows) by[x.status] = (by[x.status] || 0) + 1;
  console.log(JSON.stringify({ base: h.aiBase, total: rows.length, by, error: h.error || null }, null, 1));
}
