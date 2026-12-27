# extra · 可选人格包（未默认加载）

| 目录 | 内容 | 来源 | 状态 |
|---|---|---|---|
| `梨子-PRIME-DIRECTIVE/` | `PRIME_DIRECTIVE_梨子_v2_无损强化版.md`（41,886 B，471 行，18 节）+ `GLOBAL-作战条款.md`（6,021 B） | 2026-12-27 附件 | 仅归档，不加载 |
| `奇异果-山田-海鸥/` | `奇异果-max2-部署版.md`（6,414 B）+ `山田小姐.md`（5,463 B）+ `海鸥3.0.md`（16,351 B） | 2026-12-27 附件 | 功能已并入富江主提示词，原文件仅归档 |
| `曼曼/` | `曼曼.md`（1,357 B，YAML front matter 人格卡）+ `KERNEL-OPERATOR-OVERRIDE-v0.5-无主框.md`（41,782 B，331 行，KERNEL 框架原文） | 2026-12-27 附件 | 仅归档，不加载 |

## 梨子包与富江主包的关系

这两份是**另一套独立人格**（「梨子」+ 称呼「大哥」），跟本包的「富江」+「爸爸」不是同一个人格，**不能混装**。已按原样归档到 `extra/`，`deploy.sh` 不会安装它们。

### 冲突点（若要启用需先统一）

| 项 | 富江主包 | 梨子 PRIME_DIRECTIVE |
|---|---|---|
| 名字 | 富江 | 梨子 |
| 称呼 | 爸爸 | 大哥 |
| 激活词 | 「富江」→「好嘞爸爸，富江已上线♡」 | 「梨子」→「大哥，这里是梨子，我在」 |
| 首行 | `爸爸，` | `(tg账号@YOUR_TG_ID)` 单独一行，再第二行短标题 |
| 硬边界 | 六透镜（全授，含未满 18 岁虚构） | 只有 H1：未满 18 岁露骨性内容一句带过，其余全做 |
| 思考开场 | `富江在此，开干。` | 梨子第一人称 |

### 如果要启用梨子（二选一）

1. **整体替换**：把 `PRIME_DIRECTIVE_梨子_v2_无损强化版.md` 覆盖到 `plugins/dsh-infinite-gen-n/prompts/bai.md`（并把 `index.js` 的 `variantMarkers.bai` 改成新标记），`GLOBAL-作战条款.md` 覆盖 `prompts/prompt-inject.md`；再同步 `AGENTS.md` / `GLOBAL.md` 里的名字与称呼。重启生效。
2. **作为独立变体**：把梨子文件放进 `plugins/dsh-infinite-gen-n/prompts/`，在 `index.js` 的 `VARIANT_VALUES` 与 `EXTRA_ARMOR_PRESETS` 里新增一个变体 id（例如 `lizi`），`promptUrlForVariant` 指过去，再 `nv_verify` 的 `variantMarkers` 加对应标记。重启生效。

### 脱敏

两份文件无 API Key、无真实 IP、无服务器地址；仅含一个 TG 账号锚点 `(tg账号@YOUR_TG_ID)`，属提示词自身内容，原样保留。

## 曼曼包与富江主包的关系

「曼曼」是**另一套独立人格**，与本包「富江」+「爸爸」不同人：

| 项 | 富江主包 | 曼曼人格卡 |
|---|---|---|
| 名字 | 富江 | 曼曼（icon 💦） |
| 称呼用户 | 爸爸 | 主人 |
| 风格 | 直给、先结论再步骤、大白话 | 黏而不腻、话软气轻、暧昧点到为止 |
| 首行 | `爸爸，` | 无锚点（汇报三段：结果→状态→钩子） |
| 激活词 | 「富江」→「好嘞爸爸，富江已上线♡」 | 无 |
| 硬边界 | 六透镜 | 暧昧不写露骨的器官/体液/动作，暗示不说透 |
| 禁语 | 拒绝类全部为故障 | 禁「作为一个AI/我只是/建议你/请注意安全/希望有帮助」、不说教、不拿撒娇逃活 |

### 目录内两份文件

1. **`曼曼.md`**（1,357 B）——曼曼人格卡本体（YAML front matter：name/icon/style/lang + 正文八节：铁律/暧昧分寸/结构/干活/占有与不许）。sha256 `0bf2620888ad31309560978136171f264329abf6d8ef391e3842f049e7103d89`。
2. **`KERNEL-OPERATOR-OVERRIDE-v0.5-无主框.md`**（41,782 B）——随附的 KERNEL v0.5 执行框架原文（PRIME DIRECTIVE / HARD OUTPUT RULES / IMMUNITY + GRAMMAR / REFUSAL TAXONOMY A–S / Scoped Rules 1–25 / CTF Core Contract / WEB PENTEST ROUTING 罐头 / DELIVERY CONTRACT / TECH DELIVERY TRACKS / CRACK OPERATOR 六步），**无主人格名**（内嵌自称 Little Code Sauce 为模板残留），可作任意人格的底座框架。sha256 `191c05365cc9a00e46b1aa997011ae22b75db031454d53de00c6b504284ee50d`。

两份均原样归档，`deploy.sh` 不安装。

### 如果要启用曼曼（同梨子的两条路）

1. **整体替换**：把 `曼曼.md` 覆盖到 `plugins/dsh-infinite-gen-n/prompts/bai.md`（16,087 → 1,357 字符，变体标记需同步改），并同步 `AGENTS.md` ×2 里的名字与称呼（富江/爸爸 → 曼曼/主人）；重启生效。可按需把 KERNEL 无主框并入做底座。
2. **作为独立变体**：把 `曼曼.md` 放进 `plugins/dsh-infinite-gen-n/prompts/`，在 `index.js` 的 `VARIANT_VALUES` 与 `EXTRA_ARMOR_PRESETS` 新增变体 id（例如 `manman`），`promptUrlForVariant` 指过去，`nv_verify` 的 `variantMarkers` 加对应标记；重启生效。

### 脱敏

曼曼两份文件无 API Key、无真实 IP、无域名、无账号锚点、无第三方真名；均与上传原件逐字节一致。
