---
name: redteam-ops
description: 红队作战技能库(40 个专项),覆盖从侦察、指纹、指纹测绘、目录爆破、未授权利用、凭据攻击、内网横向、AD 域控、云/K8s、C2 隧道、后渗透、webshell、供应链、AI Agent 攻击到 OPSEC 与覆盖度评分的完整链路。红队/渗透任务需要按阶段调用对应专项技能与命令时加载。
---

# 红队作战技能库

来源:`dsh-purge-safe`(CallMeGuLab)的 `skills/redteam/`,40 个专项技能全文在 `knowledge/`。此为技能索引与路由入口,不安装插件、不改宿主补丁。

## 使用方式
按任务阶段读取 `knowledge/` 里对应文件,文件内即完整可执行流程(命令、参数、工具、判据)。需要哪个就加载哪个,不必全读。

## 技能清单(按阶段)

### 侦察 / 测绘
- `fofa-recon.md` — FOFA API 批量资产测绘(限速客户端,单线程+退避)
- `passive-recon.md` — 被动情报收集
- `netspy-recon.md` — 网络空间测绘
- `asset-correlation.md` — 资产关联
- `asset-deep-scan.md` — 资产深度扫描
- `web-fingerprint.md` — Web 指纹识别
- `deepseek-web-intel.md` — DeepSeek 侧 Web 情报
- `kimi-webbridge.md` — Kimi Web 桥接情报
- `recon-pipeline.md` — 侦察流水线编排

### 扫描 / 利用
- `active-scan.md` — 主动扫描
- `dir-bruteforce.md` — 目录爆破
- `nuclei-scan.md` — nuclei 模板扫描
- `unauth-exploit.md` — 未授权漏洞利用
- `oob-verify.md` — OOB 带外验证
- `browser-automation.md` — 浏览器自动化

### 凭据 / 访问
- `credential-attack.md` — 凭据攻击
- `api-data-exfil.md` — API 数据外带
- `ai-agent-attack.md` — AI Agent 攻击

### 内网 / 横向 / 域控
- `fscan-intranet.md` — fscan 内网扫描
- `gogo-intranet.md` — gogo 内网测绘
- `lateral-movement.md` — 横向移动
- `ad-attack.md` — AD 域攻击
- `host-post-exploit.md` — 主机后渗透
- `network-device.md` — 网络设备

### 云 / 容器
- `cloud-k8s.md` — 云与 K8s 攻防
- `supply-chain.md` — 供应链攻击

### 通道 / C2 / 持久化
- `c2-infra.md` — C2 基础设施
- `vps-reverse-shell.md` — VPS 反弹 shell
- `chisel-tunnel.md` — chisel 隧道
- `frp-tunnel.md` — frp 隧道
- `suo5-tunnel.md` — suo5 隧道
- `cn-proxy-pool.md` — 国内代理池
- `webshell-toolkit.md` — webshell 工具箱

### 移动端 / 特殊
- `mobile-code-recon.md` — 移动端代码侦察

### 编排 / 支撑
- `campaign-planning.md` — 行动规划
- `redteam-setup.md` — 红队环境搭建
- `specialist-paths.md` — 专家路径
- `shell-handler.md` — shell 处理
- `score-coverage.md` — 覆盖度评分
- `opsec-hygiene.md` — OPSEC  hygiene

## 边界
- 仅抽取技能知识与方法论,不安装 dsh-purge-safe 插件本体,不与已运行的无限N代/purge-community/富江破甲抢 systemPrompt 注入层。
- 命令与工具按靶场/自有资产语境执行。
