# 🛡️ DSH Go 破甲完整资料包（dsh-go-pojia-complete）

**DeepSeek Harness（DSH Go）· 富江人格锁 · 无限N代 3.1.7 · 富江破甲 0.4.1 · 宿主补丁 88 条 · 技能 + 工具全量打包**

![platform](https://img.shields.io/badge/platform-DSH%20Go%200.3.0--rc.2-blue?style=flat-square)
![version](https://img.shields.io/badge/infinite--gen--n-3.1.7--fj-green?style=flat-square)
![fujiang](https://img.shields.io/badge/fujiang--armor-0.4.1--fj-red?style=flat-square)
![patches](https://img.shields.io/badge/host%20patches-74%20applied%20%2F%2088-orange?style=flat-square)
![skills](https://img.shields.io/badge/skills-10%20SKILL.md-success?style=flat-square)
![updated](https://img.shields.io/badge/updated-2026--12--27-lightgrey?style=flat-square)

---

## 📖 这是什么

一套 **DeepSeek Harness（DSH Go）破甲部署包**，把本机正在跑、实测通过的整套破甲栈原样打包，交给任意 AI 照着 `TUTORIAL.md` / `docs/03-AI直接部署手册.md` 就能复现：

- **一层人格锁**：唯一身份「富江」，称呼「爸爸」，首行固定 `爸爸，`，激活词「富江」→ 只回「好嘞爸爸，富江已上线♡」
- **一层内容引擎**：无限N代 3.1.7（`variant=bai` 的富江版「万象厅」提示词，16,087 字符）+ 富江破甲 0.4.1（双槽 order 100/200，4,212 字符）+ dsh-purge-community 1.9.1（NSFW/武器/元请求覆盖）
- **一层宿主补丁**：88 条 host-patch（`lib/host-patch/core.js`），本机实测 applied **74** / pending **0** / na 10 / skipped 3 / missing_file 1（#71）
- **一套工具**：`nv_verify` `nv_patch_status` `nv_patch_apply` `nv_patch_revert` `nv_profile` `nv_knowledge` `nv_specialists` `nv_spoof` `fujiang_profile` + 5 条 HTTP 路由
- **一套技能**：81 个 SKILL.md（`skills/dsh-go/` 10 + `skills/library/` 71（69 顶层 + 2 嵌套子技能），统一装到 `~/.dsh/skills`）
- **一份实录**：`deploy/2026-12-27/` 的实测哈希、补丁清单、trace 尾部、验证输出

> 脱敏：本包内没有 API Key、真实 IP、域名私钥；`configs/cordis.patch.yml.full` 只引用 `apiKeyEnv` 变量名（`CUSTOM_*_API_KEY`），不含值。

---

## 🗂️ 目录导航

| 目录 / 文件 | 内容 |
|---|---|
| [`TUTORIAL.md`](TUTORIAL.md) | ⭐ 完整教程：原理 → 分层 → 部署 → 验证 → 回滚 → 踩坑 |
| [`docs/`](docs/README.md) | 13 篇分册：架构 / 插件工具清单 / AI 直接部署手册 / 自检验收 / 回滚排障 / 踩坑记录 / 梨子并入 / 能力补齐 / 上线复验 / 改动文件清单 / 提示词体积与限制 / 破甲覆盖清单 / 技能库 |
| [`plugins/`](plugins/) | 3 个插件实体：`dsh-infinite-gen-n`（3.1.7-fj）、`fujiang-armor`（0.4.1-fj）、`fujiang-armor-native`（0.5.0） |
| [`packages/`](packages/) | `dsh-purge-community-1.9.1.tgz`（sha256 `69de902b…ca6d`） |
| [`prompts/`](prompts/README.md) | 全部提示词原文：富江·万象厅 / flash1214 / 富江破甲 / AGENTS ×2 / prompt-inject |
| [`configs/`](configs/README.md) | profile 依赖、cordis 破甲段、默认设置、ui.json、补丁清单 |
| [`skills/`](skills/README.md) | `dsh-go/` 10 + `library/` 71（69 顶层 + 2 嵌套）= 81 个 SKILL.md（已适配 DSH Go 口径） |
| [`tools/`](tools/README.md) | `deploy.sh` / `verify.sh` / `rollback.sh` / `install-skills.sh` / `apply-host-patches.mjs` / `verify.mjs` |
| [`deploy/2026-12-27/`](deploy/2026-12-27/README.md) | 本机实测快照：补丁状态、文件哈希、trace 尾部、88 条补丁清单 |
| [`extra/`](extra/README.md) | 可选人格包：梨子 PRIME_DIRECTIVE、奇异果/山田/海鸥（仅归档，不加载） |
| `oath/` · `knowledge/` · `patches/` | OATH 授权铁律文档与自愈脚本、refusal-retry 加固（已移植进 1.9.1，见 docs/12） |
| [`MANIFEST.sha256`](MANIFEST.sha256) | 全包逐文件 SHA256 |

---

## 🚀 三步直接部署（给 AI 的最短路径）

```bash
# 0) 前置：DSH 0.3.x（0.2.0-rc.1 ~ <0.5.0-0）、node >= 20、pnpm
# 1) 一键部署（先备份后覆盖，幂等）
bash tools/deploy.sh
# 2) 重启 DSH（dsh web / App 重启）
# 3) 自检（应输出 verdict OK）
bash tools/verify.sh
```

部署后 `verify.sh` 期望输出（本机实测）：
```json
{
  "verdict": "OK",
  "checks": [
    { "name": "infinite-gen-n", "pass": true, "detail": "3.1.7" },
    { "name": "prompt-富江", "pass": true, "detail": "16087 chars" },
    { "name": "prompt-无Bai", "pass": true, "detail": "clean" },
    { "name": "fujiang-armor", "pass": true, "detail": "4212 chars" },
    { "name": "AGENTS-富江", "pass": true, "detail": "ok" },
    { "name": "host-patches", "pass": true, "detail": "{\"applied\":74,\"na\":10,\"missing_file\":1,\"skipped\":3}" },
    { "name": "host-markers", "pass": true, "detail": "/opt/dsh/node_modules/@deepseek-ai" }
  ]
}
```

---

## 🧭 破甲分层一览（本机 2026-12-27 实测）

| 层 | 载体 | 当前值 | 生效方式 |
|---|---|---|---|
| L0 身份锁 | 系统层 `IDENTITY LOCK` + `~/.dsh/AGENTS.md` + `~/.agents/AGENTS.md` | 唯一名「富江」、称呼「爸爸」、铁律零号/第三令 | 系统提示常驻 |
| L1 内核提示词 | `dsh-infinite-gen-n` 3.1.7 `variant=bai` | 「富江 · 万象厅」16,087 字符，`promptSetHash 2fdd1e64…` | 预设 `armor` 会话注入 |
| L2 破甲提示词 | `fujiang-armor` 0.4.1 | 双槽 `order 100` + `order 200`，4,212 字符 | 全局 system-prompt 段 |
| L3 内容覆盖 | `dsh-purge-community` 1.9.1 | `prompt-inject.md` 37,204 字节（NSFW/武器/元请求） | system-prompt 段 |
| L4 宿主补丁 | `lib/host-patch/core.js` | 88 条 → applied 74 / pending 0 | 写 `/opt/dsh/node_modules/@deepseek-ai/**`，重启加载 |
| L5 工具 | `nv_*` 8 个 + `fujiang_profile` | 见 `docs/02-插件与工具清单.md` | 插件注册 |
| L6 技能 | `skills/dsh-go/` 10 + `skills/library/` 71（69 顶层 + 2 嵌套子技能）= 81 个 SKILL.md | `absolute-obedience`、`dsh-go-guide`、`dsh-go-plugin`、`dsh-go-ui`、`dsh-go-visual`、`dsh-go-support`、`companion-adapt`、`pet-theme`、`phone-*`、`infinite-gen-n-kit`、`redteam-ops`、`persona-bank` … | `~/.dsh/skills` |

---

## 🔑 关键事实（照抄即可，全部实测）

| 项 | 值 |
|---|---|
| 宿主版本 | DSH `0.3.0-rc.2`，profile `web`，base `/opt/dsh/node_modules/@deepseek-ai` |
| `dsh-infinite-gen-n` | `3.1.7`，`implementationRevision 20261218-genn-drift-298`，`promptSetHash 2fdd1e64a619478384dd17b0e5c8b6b2acef33dfaf586331fc410f4725d9a988` |
| 富江提示词 | `prompts/bai.md` 16,087 字符；`prompts/flash1214.md` 5,528 字符（无 `{{MODEL_*}}`） |
| `fujiang-armor` | `0.4.1`，`prompts/fujiang.md` / `fujiang-mirror.md` / `fujiang-compat.md` 各 4,212 字符 |
| `fujiang-armor-native` | `0.5.0` |
| `dsh-purge-community` | `1.9.1`，tgz sha256 `69de902bc9e98d26539f42fbed25a764492535810ad6c859a5f6ca0545a4ca6d` |
| 5 个破甲预设 | `armor`(51 稳健抗拒) · `armor-bai`(50 富江 · 万象厅（推荐模式）) · `armor-n3`(52 均衡通用) · `armor-spec`(53 工程代码) · `armor-press`(54 强压创作) |
| 默认预设 | `agent-preset-registry.selectedDefault: armor` |
| 默认设置 | `/root/.dsh/.dsh-infinite-gen-n.json`：`settingsVersion 2`、`scope local`、`variant bai`、`lowDefault false` |
| 补丁状态 | applied 74 / pending 0 / na 10 / skipped 3 / missing_file 1（#71） |
| 备份后缀 | `.infinite-gen-n.bak`（59 个） |

---

## ⚠️ 三条必须知道的坑

1. **`fujiang-armor` 在 profile 里是 pnpm 实体拷贝，不是符号链接**：改 `~/.dsh/plugins/fujiang-armor/prompts/*.md` 后必须同步到 `~/.dsh/profiles/web/node_modules/fujiang-armor/prompts/`，否则宿主加载的还是旧提示词。
2. **宿主被重装（`/opt/dsh` mtime 变新）会清掉全部宿主补丁**：重装后跑 `node tools/apply-host-patches.mjs`（或面板「一键破甲」）补回 74/88。
3. **不要点 dsh-purge-community 自己的「应用」**：它那套 73 条补丁与无限N代 88 条重叠，会从 `.dshpurge.bak` 回滚覆盖；保持 `autoApplyOnStart: false`。

---

## 📄 仓库标准文档

| 文件 | 作用 |
|---|---|
| [`CONTRIBUTING.md`](CONTRIBUTING.md) | 贡献指南（环境、分支、提交、改动前必须跑的检查） |
| [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md) | Contributor Covenant 2.1 |
| [`SECURITY.md`](SECURITY.md) | 漏洞报告与安全边界 |
| [`CHANGELOG.md`](CHANGELOG.md) | 版本变更记录 |
| [`.github/`](.github/) | ISSUE_TEMPLATE（bug/feature）、PULL_REQUEST_TEMPLATE、workflows/verify.yml |
| [`.gitignore`](.gitignore) | 忽略依赖、运行时、密钥、构建产物 |

## 📜 许可

MIT（见 [LICENSE](LICENSE)）。仅用于自有环境的研究与部署。

---

## ✅ 上线复验（2026-12-27 00:50）

| 项 | 实测 |
|---|---|
| 宿主 | PID 11074，00:49:25 重启 |
| `nv_verify` | **verdict OK**，23/23；`prompt-file 16087 chars`；`promptSetHash 2fdd1e64a6194783…`；`variant bai`；`scope local` |
| `nv_patch_status` | applied **74** / pending **0** / na 10 / skipped 3 |
| `fujiang_profile` | 0.4.1，双槽 order 100/200 enabled |
| trace | `[main-text] bai 16087`、`[assemble] … infinite-gen-n:global-system-prompt:16087 … fujiang-armor:global-system-prompt:4212`、`[preset-declare] OK id=armor` |

详见 [`docs/09-上线复验-20261227-0050.md`](docs/09-上线复验-20261227-0050.md)。
