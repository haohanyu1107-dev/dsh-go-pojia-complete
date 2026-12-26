# deploy/2026-12-27 · 本机实测快照

| 文件 | 内容 |
|---|---|
| `verify-patch-status.json` | `{base, counts:{applied:74,na:10,missing_file:1,skipped:3}, markers:true, total:88}` |
| `hashes-plugin.txt` | `prompts/bai.md`、`prompts/flash1214.md`、`index.js`、`client.js` 的 sha256 |
| `hashes-config.txt` | `AGENTS.md` ×2、profile `package.json`、`cordis.patch.yml` 的 sha256 |
| `trace-tail.txt` | 重启后 trace 尾部（含 `main-text bai 3278`、`assemble` 行） |
| `patch-list.json` | 88 条补丁逐条状态 |

## 实测值

- `dsh-infinite-gen-n` 3.1.7，`variant bai`
  - 宿主内存已加载（00:49 重启）：`promptSetHash 9c957a8cc0c7692dcd5bc9dfed94810d662a9dbff58315e68302a71e7d487142`（16,246 chars）
  - 磁盘最新（DSH Go 版，剔除 Minis 引用后）：`promptSetHash 2fdd1e64a619478384dd17b0e5c8b6b2acef33dfaf586331fc410f4725d9a988`（16,087 chars），下次重启生效
- `fujiang-armor` 0.4.1，`fujiang-armor:global-system-prompt:4212`
- `nv_verify verdict OK`（23/23）
- 宿主补丁 applied 74 / pending 0 / na 10 / skipped 3 / missing_file 1（#71）
