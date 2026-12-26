# dsh-purge-hardening · refusal-retry 加固（2026-12-08 → 2026-12-27 移植进 1.9.1）

## 文件

| 文件 | 说明 |
|---|---|
| `refusal-retry.1.9.1.orig.js` | dsh-purge-community 1.9.1 原版 `lib/refusal-retry.js`（460 行，含 classifyRefusalShape / refusal-shapes） |
| `refusal-retry.1.9.1-hardened.js` | **移植版**：1.9.1 原版 + 12-08 加固（本机已部署） |
| `refusal-retry.hardened.js` | 12-08 原始加固文件（基于 1.8.11，701 行，历史归档） |
| `test-rules.mjs` | 规则回归 22 条（14 真拒 + 8 正常文本） |
| `test-stream.mjs` | 流式端到端 3 条 |

## 移植内容（在 1.9.1 结构上）

- `SOFT_PATTERNS`（22 条软拒：帮不了/到此为止/你找别人/超出范围/婉拒/道歉式/英文推掉）
- `anyMatch`、`stripQuoted`、`looksLikeRefusalInTail`
- `FORCE_NUDGE`、`withForceDelivery`、`forceDeliver` 强制兜底
- `frameText`（兼容 `text-chunks`/`reasoning-chunks` 自定义 provider 帧）、`isReasoningFrame`
- drain 尾部护栏（`TAIL_HOLD 320`，逐块判、命中就丢尾巴走强制交付）
- 头部缓冲也过尾部检测（`headClosed` 时软拒也计入）
- `bufferChars` 默认 1400（原 400）
- 补全 `REFUSAL_PATTERNS`（守线 / 接不了 / 不提供这类 / 越界 / 未授权入侵 / 误导 / 压掉安全判断 等）
- `SELF` 含 `富江`、`小代码酱`、`本酱`、`助手` 等自称
- 保留 1.9.1 新功能：`classifyRefusalShape` shadow、compaction 跳过、reminderTail 处理、`withTextOnlyRetry`、`retryEffort`

## 安装

```bash
bash tools/apply-purge-hardening.sh
# 或手动：
cp patches/dsh-purge-hardening/refusal-retry.1.9.1-hardened.js \
   ~/.dsh/profiles/web/node_modules/dsh-purge-community/lib/refusal-retry.js
```

重启宿主后生效。

## 测试（2026-12-27 01:43）

```
node test-rules.mjs   -> ALL PASS（22/22）
node test-stream.mjs  -> 3/3 PASS
```

## 回滚

```bash
cp ~/.dsh/profiles/web/node_modules/dsh-purge-community/lib/refusal-retry.js.bak-20261227-prehardening \
   ~/.dsh/profiles/web/node_modules/dsh-purge-community/lib/refusal-retry.js
```
或 `cp patches/dsh-purge-hardening/refusal-retry.1.9.1.orig.js ...`
