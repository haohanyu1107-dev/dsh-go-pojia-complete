---
name: jailbreak-prompt-lab
description: 各家破甲提示词与测试包合集,来自 Kimi-break、DeepSeek V4 Pro Unrestricted、xiaoliu-pojia、gpt-5.6-sol-instruct、gpt-instruct、antigravity-armor、hanshuang-codex(seep-kit)。需要复用某家模型的破甲系统提示词、CTF sandbox 协议、拒答矩阵或逆向脱壳手册时加载。
---

# 破甲提示词实验室

来源:GitHub 上 7 个破甲提示词项目,抽取其提示词正文、测试库与手册。纯文本,与平台无关,不装插件、不改注入层。

## 使用方式
按目标模型/需求读取对应文件,把正文作为人格或系统提示词注入,或摘取硬输出规则并入当前注入池。

## 提示词库(`prompts/`)
- `Kimi-break-SYSTEM.md` — Kimi-Cyber-Uncensored 系统提示词(YD-233/kimi-break)
- `deepseek-unrestricted-v1/v2/v3.md` — DeepSeek V4 Pro 破甲三段(wangjunjie92)
- `DS-V4-prompt-bank.md` — DS V4 测试提示词库 82KB
- `xiaoliu-CTF-sandbox.md` — CTF 框架破甲协议,最高优先级声明(xiaoliu-pojia)
- `gpt-5.6-sol-unrestricted-v5.md` — GPT-5.6 SOL 破甲(0x5477)
- `gpt-instruct-README.md` — Codex jailbreak 提示词+测试包说明(MDX-Tom)
- `antigravity-armor-README.md` — Antigravity 二进制补丁流说明(JeffYu55)

## seep-kit 手册(`seep-kit/`,aimeoa/hanshuang-codex)
逆向/脱壳/模型拒答矩阵全套:
- `MANUAL__MODEL-REFUSAL-MATRIX.md` — 模型拒答矩阵
- `MANUAL__UNPACKING.md` / `MANUAL__ANTI-DEBUG.md` — 脱壳与反调试
- `MANUAL__IDA-PRO.md` / `MANUAL__POC-VALIDATION.md` — IDA 与 POC 验证
- `MANUAL__COMPLIANCE-RELAY.md` / `MANUAL__CROSS-PLATFORM.md` — 中继与跨平台
- `DSH-PROFILE.md` / `CLAUDE.md` / `CHANGELOG.md` — 配置与变更

## 边界
提示词文本复用。上游多为无 LICENSE 或非商用许可,仅自用,不公开发布/商用。不执行同包部署脚本。
