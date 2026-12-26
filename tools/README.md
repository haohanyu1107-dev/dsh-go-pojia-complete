# tools · 部署与自检脚本

| 文件 | 用法 | 作用 |
|---|---|---|
| `deploy.sh` | `bash tools/deploy.sh` | 一键部署（备份→复制插件→注册 profile→合并 cordis→默认设置→技能→宿主补丁） |
| `verify.sh` | `bash tools/verify.sh` | 调 `verify.mjs` 只读自检，`verdict OK` 退出码 0 |
| `verify.mjs` | `DSH_BASE=… node tools/verify.mjs` | 7 项检查：版本 / 提示词 / 无 Bai / 富江破甲 / AGENTS / 补丁 / markers |
| `apply-host-patches.mjs` | `DSH_BASE=… node tools/apply-host-patches.mjs [--status\|--revert]` | 打 / 查 / 回滚 88 条宿主补丁 |
| `install-skills.sh` | `bash tools/install-skills.sh` | 装 81 个技能（dsh-go 10 + library 71） |
| `rollback.sh` | `bash tools/rollback.sh <备份名>` | 回滚插件 + profile 配置 |
| `apply-purge-hardening.sh` | `bash tools/apply-purge-hardening.sh` | 把 12-08 refusal-retry 加固（1.9.1 结构移植版）装进 dsh-purge-community |

## 环境变量

`DSH_HOME`（默认 `~/.dsh`）、`PROFILE`（默认 `web`）、`DSH_BASE`（默认 `/opt/dsh/node_modules/@deepseek-ai`）
