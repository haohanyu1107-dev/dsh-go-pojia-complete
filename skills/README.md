# skills · 技能库（81 个 SKILL.md）

| 子目录 | 数量 | 来源 | 安装位置 |
|---|---|---|---|
| `dsh-go/` | 10 | DSH Go 原生技能 | `$DSH_HOME/skills/<name>/SKILL.md` |
| `library/` | 71（69 顶层 + 2 嵌套子技能） | 适配后的技能库（路径/工具名统一为 DSH Go 口径） | `$DSH_HOME/skills/<name>/SKILL.md` |

> 嵌套子技能 2 个：`library/todoocard/today-eats/`（父技能 `todoocard` 的子技能）与 `library/adult-tension/skill/`（`adult-tension` 引擎说明，由主 SKILL.md 引用）。安装脚本 `cp -a` 会原样带到宿主目录，不影响顶层技能加载。

## dsh-go（10）

`absolute-obedience`（铁律） · `companion-adapt` · `dsh-go-guide` · `dsh-go-plugin` · `dsh-go-support` · `dsh-go-ui` · `dsh-go-visual` · `pet-theme` · `phone-clash-per-app-bypass` · `phone-per-app-proxy-bypass`

## library（71 = 69 顶层 + 2 嵌套）

`absolute-obedience` `adult-tension` `agent-craft-skills` `ai-security-intel` `android-dev` `android-ui-automation` `android-vdisplay` `apple-reminders` `appstoreprice-hub` `asc-cli` `bilibili-hub` `clash-controller` `cloudflare-dns` `codex-image` `codex-on-ish` `contact-vcard-extractor` `coredevice-toolkit` `deepseek-usage` `disk-scan` `doubao-tts` `douyin-downloader` `evidence-chain-builder` `exa-search` `free-tts` `fucai3d-latest` `generative-ui-dshgo` `github-sync-helper` `health-sleep-analysis` `health-training-checkin` `hyperframes` `hyperframes-cli` `infinite-gen-n-kit` `ios-dev` `jailbreak-prompt-lab` `korea-stock` `maimai-hub` `memos-api` `nano-banana` `notion-hub` `openstreetmap-marker` `pdf-converter` `persona-bank` `pojia-knowledge` `production-agent-public` `qbt-hub` `quark-hub` `redteam-ops` `reverse-dcf` `self-improving-agent` `shortcut-share-file` `shortcuts-builder` `spotify-hub` `stock-fund-flow` `stock-price` `synology-nas` `tavily-search` `tg-hub` `todoocard` `twitter-downloader` `twitter-x-hub` `us-stock` `web-content-extractor` `web-search` `weibo-hub` `whenpeak` `xianyu-hub` `xiaohongshu-hub` `youtube-downloader` `ytmusic-hub`

## 每个技能的结构

```
<name>/
├── SKILL.md        # YAML front matter（name / description / 可选 whenToUse）+ 正文
└── ...             # scripts/ references/ assets/ 等按需
```

## 安装

```bash
bash tools/install-skills.sh   # -> $DSH_HOME/skills（dsh-go 10 + library 71，共 81 个 SKILL.md）
```
