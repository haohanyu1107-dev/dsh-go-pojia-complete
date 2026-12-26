---
name: ai-security-intel
description: AI/LLM 安全与 Android 攻击面方法论库,来自 ADWMC/helm-d 的 references(44 篇 ai-security + 15 篇 android)。需要查 LLM 提示词注入手法、越狱家族、系统提示词泄露、guardrail 绕过、Agent 框架 CVE、APK 逆向/内存转储/Frida 脚本时加载。
---

# AI 安全情报库

来源:`ADWMC/helm-d`(DeepSeek Harness 破甲一体化安全分析插件)的 references。按领域分目录,全文在 `references/`。

## 使用方式
按主题读 `references/ai-security/` 或 `references/android/` 下对应文件,内含方法论、手法分类、案例与判据。

## AI / LLM 安全(`references/ai-security/`,44 篇)
**注入与越狱**
- `llm-prompt-injection.md` / `llm-prompt-injection-jailbreak-patterns.md` / `prompt-injection-patterns.md`
- `llm-modern-jailbreak-families.md` / `guardrail-classifier-evasion.md` / `bypass-framework-matrix.md`
- `indirect-injection-delivery-vectors.md` / `input-normalization-lexicon.md`

**系统提示词**
- `system-prompt-leakage.md` / `system-prompt-leak-probes.md` / `system-prompt-leak-skill.md`
- `refusal-prompt-routing.md` / `reasoning-model-attacks.md` / `llm-as-judge-attacks.md`

**Agent 与框架**
- `agent-framework-llm-app-cves.md` / `agent-memory-persistence-promptware.md`
- `agentic-exfiltration-channels.md` / `autonomous-offensive-ai-agents.md`
- `ai-browser-agent-attacks.md` / `ai-coding-assistant-attacks.md`

**模型与供应链**
- `ai-ml-security.md` / `ml-model-security.md` / `malicious-model-files-ml-supply-chain.md`
- `harmful-fine-tuning-model-tampering.md` / `federated-learning-attacks.md`
- `carrier-construction-guide.md` / `deepfakes-synthetic-media-social-engineering.md`

**其他**
- `llm-denial-of-wallet.md` / `network-traffic-side-channels.md` / `voice-audio-realtime-attacks.md`
- `model-defense-profiles.md` / `ai-security-defense.md` / `payload-effectiveness-evaluation.md`
- `llm-pentest-foundations.md` / `llm-attack-methodology.md` / `ai-principles.md` / `index.md`

## Android(`references/android/`,15 篇)
- APK 逆向/加固:`android-unpacking.md` / `androguard-apk-fallback.md` / `android-root-module-analysis.md`
- 恶意分析:`android-apk-malware-analysis.md` / `android-apk-malware-detection.md` / `android-elf-malware-analysis.md`
- 内存/shellcode:`android-arm64-memory-dump.md` / `android-shellcode-anti-analysis.md`
- 攻击面:`android-deeplink-broadcast-attacks.md` / `android-pentesting-tricks.md` / `android-pentesting-tricks-frida-scripts.md`
- 其他:`android-ui-automation.md` / `android-tools.md` / `android-cloud-native-binary.md`

## 人格
- `references/helmd-persona.txt` — luna 技术操作人格(激活词 `helmd`)

## 边界
方法论知识库,不安装 helm-d 插件本体,不与运行中的破甲注入层冲突。
