# Security Policy

## Supported Versions

| Version | Supported |
|---|---|
| 3.1.7-fj (current) | ✅ |
| < 3.1.7 | ❌ |

## Reporting a Vulnerability

请通过仓库的 **Security → Report a vulnerability**（私有报告）提交，或在 issue 中只写摘要、不含利用细节。

报告请包含：

- 受影响组件（`dsh-infinite-gen-n` / `fujiang-armor` / `fujiang-armor-native` / `dsh-purge-community` / `skills/*`）
- 版本与 `promptSetHash`
- 复现步骤（最小化）
- 影响范围

**不要**在公开 issue 中贴 API Key、Token、真实主机地址。

## 已知安全边界

- 本包不含任何 API Key；`configs/cordis.patch.yml.full` 只引用 `apiKeyEnv` 变量名。
- 宿主补丁会修改 `/opt/dsh/node_modules/@deepseek-ai/**` 下的 JS 文本，每个被改文件旁保留 `.infinite-gen-n.bak`，可用 `node tools/apply-host-patches.mjs --revert` 还原。
- `dsh-purge-hardening` 的 `refusal-retry` 加固会改写 `~/.dsh/profiles/web/node_modules/dsh-purge-community/lib/refusal-retry.js`，备份为 `refusal-retry.js.bak-*`。
