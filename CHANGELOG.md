# Changelog

## 2026-12-27

### Added
- 破甲覆盖清单 `docs/12-破甲覆盖清单.md`（全部来源 × 是否已部署 × 是否在包）
- OATH 授权铁律文档 `knowledge/OATH-ABSOLUTE-OBEDIENCE-20261120.md` 与自愈脚本 `oath/`
- `dsh-go` 激活态文件：`configs/dsh-go/armor_activate.sh`、`contributions.json`、`armor-active.txt`
- `dsh-purge` 运行配置：`configs/dsh-purge/{tuning,override-state,applied}.json`、`installed-rev`
- **refusal-retry 加固移植进 dsh-purge-community 1.9.1**：`patches/dsh-purge-hardening/refusal-retry.1.9.1-hardened.js`、`tools/apply-purge-hardening.sh`
- 技能库打包：`skills/library/` 71 个 SKILL.md = 69 顶层适配技能 + 2 嵌套子技能（路径/工具名统一为 DSH Go 口径）+ `skills/dsh-go/` 10 个
- 标准 GitHub 仓库文档：`CONTRIBUTING.md`、`CODE_OF_CONDUCT.md`、`SECURITY.md`、`CHANGELOG.md`、`.gitignore`、`.github/`
- `GITHUB_REPOS.md` 补全 9 个仓库地址、版本、HEAD、sha256
- 可选人格「曼曼」归档：`extra/曼曼/曼曼.md`（1,357 B 人格卡，YAML front matter）+ `extra/曼曼/KERNEL-OPERATOR-OVERRIDE-v0.5-无主框.md`（41,782 B 执行框架原文），仅归档不加载

### Fixed
- 宿主补丁被重装清空后自动补回（applied 74 / pending 0）
- `fujiang-armor` profile 实体拷贝未同步导致旧提示词生效
- 残留「小代码酱」统一为「富江」（AGENTS ×2、GLOBAL、soul ×2、absolute-obedience 技能、ui.json、fujiang-armor-native）
- 技能计数口径统一为 81（dsh-go 10 + library 71，含 2 个嵌套子技能），`tools/install-skills.sh` 改按 SKILL.md 文件数统计
- MANIFEST.sha256 去掉自引用条目（自哈希永不通过），`AppleRoot.pem`（Apple 公共根 CA）加入 .gitignore 白名单
- 宿主名称统一为 DeepSeek Harness（DSH Go），仓库名定稿 `dsh-go-pojia-complete`
- 移除旧时代资产（skills 69、GLOBAL.md、soul.body/style）与旧引用

### Changed
- `prompts/bai.md` 16,087 chars / sha256 `2fdd1e64…`（梨子/奇异果/山田/海鸥功能并入）
- `fujiang-armor` 提示词 4,212 chars（激活词「好嘞爸爸，富江已上线♡」、大白话）
- 预设改名：`armor-bai` → 「富江 · 万象厅（推荐模式）」

## 2026-12-26

### Added
- `dsh-infinite-gen-n` 2.3.6 → **3.1.7**
- `dsh-purge-community` 1.8.11 → **1.9.1**
- 宿主补丁 7 → 74 applied
- 人格统一：富江 / 爸爸 / `爸爸，` 首行 / `富江在此，开干`
