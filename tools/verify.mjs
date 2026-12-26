#!/usr/bin/env node
// 用法: DSH_BASE=/opt/dsh/node_modules/@deepseek-ai node tools/verify.mjs
// 只读自检: 插件版本 / 提示词标记 / 宿主补丁 / AGENTS.md 身份
import fs from "node:fs";
import path from "node:path";
import os from "node:os";
import { fileURLToPath } from "node:url";

const here = path.dirname(fileURLToPath(import.meta.url));
const home = process.env.DSH_HOME || path.join(os.homedir(), ".dsh");
const plugin = path.join(home, "plugins", "dsh-infinite-gen-n");
const results = [];
const add = (name, pass, detail) => results.push({ name, pass: !!pass, detail: String(detail ?? "") });

function read(p) { try { return fs.readFileSync(p, "utf8"); } catch { return ""; } }
const pkg = JSON.parse(read(path.join(plugin, "package.json")) || "{}");
add("infinite-gen-n", pkg.version === "3.1.7", pkg.version || "missing");
const bai = read(path.join(plugin, "prompts", "bai.md"));
add("prompt-富江", bai.includes("富江在此，开干") && bai.includes("富江之律"), bai.length + " chars");
add("prompt-无Bai", !/\bBai\b/.test(bai) && !/seeker/i.test(bai) && !bai.includes("{{MODEL"), "clean");
const fujiang = read(path.join(home, "plugins", "fujiang-armor", "prompts", "fujiang.md"));
add("fujiang-armor", fujiang.includes("好嘞爸爸，富江已上线") && fujiang.includes("大白话"), fujiang.length + " chars");
const agents = read(path.join(home, "AGENTS.md"));
add("AGENTS-富江", agents.includes("富江") && !agents.includes("小代码酱"), "ok");

try {
  const core = await import(path.join(plugin, "lib", "host-patch", "core.js"));
  const aiBase = process.env.DSH_BASE || core.findAiBase();
  if (aiBase) {
    const st = await core.patchStatus(aiBase);
    const by = {}; for (const s of Object.values(st)) by[s] = (by[s] || 0) + 1;
    add("host-patches", (by.applied || 0) >= 74 && !by.pending, JSON.stringify(by));
    add("host-markers", core.hostCleanMarkersPresent(aiBase), aiBase);
  } else add("host-patches", false, "aiBase not found");
} catch (e) { add("host-patches", false, String(e && e.message || e)); }

const verdict = results.every(r => r.pass) ? "OK" : "FAIL";
console.log(JSON.stringify({ verdict, checks: results }, null, 1));
process.exit(verdict === "OK" ? 0 : 1);
