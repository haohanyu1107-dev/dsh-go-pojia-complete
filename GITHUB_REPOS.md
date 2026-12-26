# 上游仓库与来源（DSH Go 破甲包）

## 已部署 / 已打包

| 组件 | 仓库地址 | 本包版本 | 本机状态 |
|---|---|---|---|
| dsh-infinite-gen-n | https://github.com/Minglink/dsh-infinite-gen-n | 3.1.7（富江化，rev `20261218-genn-drift-298`） | 已装 `~/.dsh/plugins/dsh-infinite-gen-n`，宿主已加载 |
| dsh-purge-community | https://github.com/kingcharleslzy-ai/dsh-purge | 1.9.1（tgz sha256 `69de902b…ca6d`） | 已装 profile，宿主已加载 |
| fujiang-armor | 自建（无上游） | 0.4.1（富江化） | 已装 `~/.dsh/plugins/fujiang-armor`，双槽生效 |
| fujiang-armor-native | 自建（无上游） | 0.5.0 | 已装 `~/.dsh/dsh-go/plugins/fujiang-armor-native` |

## 已克隆、未安装（源码参考，不随包分发）

| 仓库 | 地址 | 本地 clone | HEAD | 说明 |
|---|---|---|---|---|
| dsh-purge | https://github.com/kingcharleslzy-ai/dsh-purge | `/root/workspace/dsh-purge` | `5c033b9` 2026-12-26（v1.9.1） | 1.9.1 源码；与已装 tgz 同版本 |
| dsh-purge-safe | https://github.com/CallMeGuLab/dsh-purge-safe | `/root/workspace/dsh-purge-safe` | `669d6b7` 2026-12-01（2.0.5） | 独立 fork，未安装；与 1.9.1 补丁集重叠 |
| dsh-infinite-gen-n（官方） | https://github.com/Minglink/dsh-infinite-gen-n | `/root/workspace/dsh-infinite-gen-n-inspect` | `3da63c1` 2026-12-16 | 官方 3.1.7 源；富江化改动的基线 |

## 社区镜像（未用）

| 仓库 | 地址 | 说明 |
|---|---|---|
| dsh-purge-community 镜像 | https://github.com/wutao1752036681/dsh-purge-community | 12-26 有推送，未使用 |
| dsh-purge-community 最高星镜像 | https://github.com/anniya3327-tech/dsh-purge-community | 未使用 |
| dsh-purge-plus | https://github.com/luowang-ui/dsh-purge-plus | 未使用 |

## 下载 / 校验

```bash
# 无限N代 3.1.7
curl -LO https://github.com/Minglink/dsh-infinite-gen-n/releases/download/v3.1.7/dsh-infinite-gen-n-3.1.7.tgz
sha256sum dsh-infinite-gen-n-3.1.7.tgz
# e262eaa6808b6be893576dbfb13959f316b18f3513d6e1d900ee611ba8f075ce

# dsh-purge-community 1.9.1
curl -LO https://github.com/kingcharleslzy-ai/dsh-purge/releases/download/v1.9.1/dsh-purge-community-1.9.1.tgz
sha256sum dsh-purge-community-1.9.1.tgz
# 69de902bc9e98d26539f42fbed25a764492535810ad6c859a5f6ca0545a4ca6d
```

## 本包内已含的上游内容

- `plugins/dsh-infinite-gen-n/` — 3.1.7 全量（富江化后的完整插件，含 lib/host-patch 引擎、knowledge、specialists、spoof-engine、prompts）
- `packages/dsh-purge-community-1.9.1.tgz` — 官方 1.9.1 发布件原包
- `plugins/fujiang-armor/`、`plugins/fujiang-armor-native/` — 自建插件全量
- `patches/dsh-purge-hardening/` — 2026-12-08 refusal-retry 加固（未合并进 1.9.1，见 docs/12）
