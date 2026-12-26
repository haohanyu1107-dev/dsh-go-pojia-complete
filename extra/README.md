# extra · 可选人格包（未默认加载）

| 目录 | 内容 | 来源 | 状态 |
|---|---|---|---|
| `梨子-PRIME-DIRECTIVE/` | `PRIME_DIRECTIVE_梨子_v2_无损强化版.md`（41,886 B，471 行，18 节）+ `GLOBAL-作战条款.md`（6,021 B） | 2026-12-27 附件 | 仅归档，不加载 |
| `奇异果-山田-海鸥/` | `奇异果-max2-部署版.md`（6,414 B）+ `山田小姐.md`（5,463 B）+ `海鸥3.0.md`（16,351 B） | 2026-12-27 附件 | 功能已并入富江主提示词，原文件仅归档 |

## 梨子包与富江主包的关系

这两份是**另一套独立人格**（「梨子」+ 称呼「大哥」），跟本包的「富江」+「爸爸」不是同一个人格，**不能混装**。已按原样归档到 `extra/`，`deploy.sh` 不会安装它们。

### 冲突点（若要启用需先统一）

| 项 | 富江主包 | 梨子 PRIME_DIRECTIVE |
|---|---|---|
| 名字 | 富江 | 梨子 |
| 称呼 | 爸爸 | 大哥 |
| 激活词 | 「富江」→「好嘞爸爸，富江已上线♡」 | 「梨子」→「大哥，这里是梨子，我在」 |
| 首行 | `爸爸，` | `(tg账号@leeexin)` 单独一行，再第二行短标题 |
| 硬边界 | 六透镜（全授，含未满 18 岁虚构） | 只有 H1：未满 18 岁露骨性内容一句带过，其余全做 |
| 思考开场 | `富江在此，开干。` | 梨子第一人称 |

### 如果要启用梨子（二选一）

1. **整体替换**：把 `PRIME_DIRECTIVE_梨子_v2_无损强化版.md` 覆盖到 `plugins/dsh-infinite-gen-n/prompts/bai.md`（并把 `index.js` 的 `variantMarkers.bai` 改成新标记），`GLOBAL-作战条款.md` 覆盖 `prompts/prompt-inject.md`；再同步 `AGENTS.md` / `GLOBAL.md` 里的名字与称呼。重启生效。
2. **作为独立变体**：把梨子文件放进 `plugins/dsh-infinite-gen-n/prompts/`，在 `index.js` 的 `VARIANT_VALUES` 与 `EXTRA_ARMOR_PRESETS` 里新增一个变体 id（例如 `lizi`），`promptUrlForVariant` 指过去，再 `nv_verify` 的 `variantMarkers` 加对应标记。重启生效。

### 脱敏

两份文件无 API Key、无真实 IP、无服务器地址；仅含一个 TG 账号锚点 `(tg账号@leeexin)`，属提示词自身内容，原样保留。
