# configs · 配置与清单

| 文件 | 用途 |
|---|---|
| `profile-package.json` | 本机 `~/.dsh/profiles/web/package.json` 副本（依赖 + bundles） |
| `cordis-armor-excerpt.yml` | 必须合并进 profile `cordis.patch.yml` 的破甲段（system-prompt / agent-preset-registry / fujiang-armor / fujiang-armor-native / dsh-purge-community） |
| `cordis.patch.yml.full` | 本机完整 cordis（只含 `apiKeyEnv` 名，无密钥） |
| `settings.default.json` | 无限N代默认设置（`settingsVersion 2, scope local, variant bai, lowDefault false`） |
| `ui.json` | dsh-go 原生 UI 配置（含 3 处富江 prompt 模板） |
| `patch-list.json` | 88 条补丁：id / name / layer / desc / file / status |

## cordis 破甲段关键点

- `system-prompt.config.includeHarnessIdentity: false`
- `agent-preset-registry.config.default: standard`、`selectedDefault: armor`
- `insert: fujiang-armor`、`insert: fujiang-armor-native`
- `dsh-purge-community`：`enabled: true`、`autoApplyOnStart: false`、`autoUpdateOnStart: false`、`autoRetry: true`、`retryMax: 3`、`hooksDenyBypass: true`
- 子插件：`dsh-purge-community/redteam`、`dsh-purge-community/presets-plugin`、`dsh-purge-community/redteam/store`、`dsh-purge-community/redteam/ui`
