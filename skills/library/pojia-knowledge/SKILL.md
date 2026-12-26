---
name: pojia-knowledge
description: 破甲生态知识库,来自 dsh-pojia-complete 的 knowledge/ 与 docs/。含破甲全链路、注入原理与排障、WorkBuddy 模型组/HTTPS/本地修复、soul 注入全流程、富江破甲与提示词、GitHub 仓库来源清单。需要理解本机破甲架构、排查注入失效或查历史部署实录时加载。
---

# 破甲生态知识库

来源:`haohanyu1107-dev/dsh-pojia-complete` 的 `knowledge/`(11 篇)与 `docs/`(16 篇),共 27 篇全文在 `knowledge/`。纯文档,不是插件,仅作知识参考。

## 使用方式
- 排查注入失效/模型降智/路由拒绝 → 读 `*-TROUBLESHOOT*`、`*-HOW-INJECTION-WORKS-*`、`*-INJECTION-TROUBLESHOOTING-*`
- 理解本机 WorkBuddy 模型组与 HTTPS → 读 `FEAT-workbuddy-modelgroups-*`、`FIX-workbuddy-https-*`
- 富江破甲体系 → 读 `12-富江破甲与提示词.md`、`soul-injection-pojia-full-flow-*`
- 部署实录/来源清单 → 读 `14-本机部署实录-*`、`09-GitHub仓库与来源清单.md`、`GITHUB_REPOS.md`

## 关键文档索引
- `README.md` / `docs/README.md` — 资料包总览
- `docs/01-DSHGO-破甲全链路.md` — 全链路
- `docs/02-破甲全流程完整实录-终极版.md` — 完整实录
- `docs/03-DSHGO-WORKBUDDY-全链路破甲实录.md` — WorkBuddy 实录
- `docs/04-DSH-PURGE-迁移映射.md` — purge 迁移映射
- `docs/07-HOW-INJECTION-WORKS.md` — 注入原理
- `docs/08-INJECTION-TROUBLESHOOTING.md` — 注入排障
- `docs/12-富江破甲与提示词.md` — 富江体系
- `docs/13-全盘文件清单.md` — 文件清单
- `docs/附录-人格库全文-脱敏版.md` — 人格库
- `knowledge/fujiang-proxy.md` — 富江代理
- `knowledge/soul-injection-pojia-full-flow-20261120.md` — soul 注入全流程
- `knowledge/SEC-pojia-ecosystem-20261027.md` — 生态安全

## 边界
参考资料,不安装、不改宿主、不覆盖当前 systemPrompt 注入层。文档中的历史部署步骤仅在需要复现时按当前环境折算。
