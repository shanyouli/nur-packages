# 变更记录

## 2026-12-18

- 为 `nix run .#nvfetcher` 增加网络错误重试：最多执行 3 次，失败后分别等待 20 秒和 40 秒；非网络错误直接失败。

## 2026-12-24

- 新增 `aria2-next`：从 GitHub release 获取平台预编译二进制，并通过 release API digest 更新各平台校验值。

## 2026-12-28

- 修复 `egfx-browser` 的 Linux WebKitGTK 4.1 运行时查找：声明运行时依赖，并为原生 ELF 组件写入 store 路径 `RUNPATH`。
- `emureader` 通过 Codeberg 分支 API 获取 commit hash，并改用对应源码归档下载，避免 `nix-prefetch-git` 的 Git fetch。
