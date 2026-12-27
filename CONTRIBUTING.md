# Contributing

感谢参与 `dsh-go-pojia-complete`。本仓库是一套 **DSH Go 破甲部署包**（插件 + 提示词 + 配置 + 技能库 + 工具 + 实测快照），改动前请先读 `README.md` 与 `docs/10-改动文件清单.md`。

## 开发环境

| 项 | 要求 |
|---|---|
| 宿主 | DeepSeek Harness（DSH Go）`0.3.0-rc.2`（兼容 `>=0.2.0-rc.1 <0.5.0-0`） |
| Node | `>= 20` |
| 包管理 | `pnpm` |
| profile | `web`（`$DSH_HOME/profiles/web`） |

## 分支与提交

- 从 `main` 切分支：`git checkout -b feat/<short-name>`
- 提交信息：`<type>(<scope>): <summary>`，type ∈ `feat|fix|docs|chore|refactor|test`
- 一个 PR 只做一件事；改提示词请附上改动前后的 sha256。

## 改动前必须跑

```bash
# 1) 语法检查（17 个文件）
cd plugins/dsh-infinite-gen-n && node -e 'const s=require("./package.json").scripts["syntax-check"];require("child_process").execSync(s,{stdio:"inherit"})'

# 2) 包自检（7 项，verdict 必须 OK）
bash tools/verify.sh

# 3) 清单一致性
sha256sum -c MANIFEST.sha256 --quiet
```

## 改提示词

- 主提示词：`plugins/dsh-infinite-gen-n/prompts/bai.md`（16,087 chars，sha256 `2fdd1e64…`）
- 改完必须保留标记：`富江在此，开干`、`富江之律`（`nv_verify` 的 `merge-prompt-sections` 依赖）
- 不得引入 `Bai` / `seeker` / `{{MODEL_NAME}}` / `{{MODEL_TEAM}}` / `小代码酱`
- 改完同步到 `prompts/富江-万象厅-bai.md` 与 `plugins/dsh-infinite-gen-n/prompts/n35-bai.md`
- 同步更新 `README.md`、`TUTORIAL.md`、`docs/04`、`docs/11`、`docs/12` 里的字符数与 hash

## 改插件代码

- `fujiang-armor` 在 profile 里是 pnpm 实体拷贝：改 `plugins/fujiang-armor/prompts/*` 后必须同步 `~/.dsh/profiles/web/node_modules/fujiang-armor/prompts/`
- `dsh-infinite-gen-n` 有 origin 签名校验（`armor-rules.js` 的 `ORIGIN_SIGNATURES`）：不要改 `package.json` 的 `name`/`dsh.id`/`dsh.name`/`dsh.repo`、`client.js` 的 `FORUM_URL`/`WORKBENCH_TAB_LABEL`/`REPO_URL`/`PLUGIN_ID`
- 改完跑 `node --check`

## 改技能库

- `skills/dsh-go/`：DSH Go 原生技能（10 个）
- `skills/library/`：适配后的技能库（71 个 SKILL.md = 69 顶层 + 2 嵌套子技能），命名、路径、工具名已统一为 DSH Go 口径
- 技能必须带 YAML front matter（`name` + `description`），可选 `whenToUse`
- 新增技能请同步 `skills/README.md`

## 改宿主补丁

- 补丁集在 `plugins/dsh-infinite-gen-n/lib/host-patch/core.js`
- 本机状态：applied 74 / pending 0 / na 10 / skipped 3 / missing_file 1
- 改完必须 `nv_patch_status` 复检，且 `configs/patch-list.json` 同步

## 提交 PR

- 填写 `.github/PULL_REQUEST_TEMPLATE.md`
- 勾选已跑的检查项
- 关联 issue（`Closes #123`）
