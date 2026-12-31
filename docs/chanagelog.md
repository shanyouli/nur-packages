# 变更记录

## 2026-12-30

- 修正 `tests/dev.yaml` 中 `emacs-packages-egfx-browser` 的拼写，并加入 `emacs-packages-etaf` 聚合目标以便 CI 验证全部子包。

- 将 ETAF 聚合包整理为 `pkgs/emacs/etaf/` 目录，拆分为 `default.nix` 和各子包表达式；除 `ekp` 外，`etaf-doc` 与 `etaf-media` 也由 Nix 构建原生模块，`ebox`/`etaf-gamekit` 随包携带各自 native 资源。
- `etaf-doc` 原生模块改为基于固定 vendor 输入和 Nix 提供的 esbuild 构建，不再使用上游预编译二进制；构建输入通过固定哈希获取，构建阶段不联网。
- 修复 CI 自动哈希修复在解析带 ANSI 颜色码的 `nix-fast-build` 日志时，颜色码被带入哈希导致 `nix hash convert` 报 `unknown hash algorithm 'sha256'`、无法自动替换哈希的问题。
- 更新 `deeplx` 的 `vendorHash` 以匹配上游 `v1.3.3` 的 Go 模块依赖。
- 修复 `etaf-pi` 字节编译时找不到 `etaf-pi-rpc` 的问题：将 `lisp/*.el` 平铺安装到包根目录。
- 新增 `egaf-monitor`：基于 `egaf`/`egfx` 的跨主机原生 GPU 活动监视器与停靠侧栏，源跟踪 `emacs-gfx/egaf-monitor` 分支最新提交。
- 新增 7 个 `etaf` 应用包：`etaf-bili`、`etaf-youtube`、`etaf-md`、`etaf-video-player`、`etaf-org`、`etaf-reader`、`etaf-pi`，均依赖 `etaf` 聚合包内的核心子包；`etaf-bili`/`etaf-youtube` 随包安装 Node.js 后端，`etaf-reader` 随包安装 Python 电子书解析后端。

## 2026-12-29

- `aria2-next` 的 `update.py` 改为内容无变化时不重写 `release.json`，并在 CI 调用时自动提交变更；修复此前更新后无 commit 导致 `update.yml` 创建 PR 时报 `No commits between master and flakebot` 的问题。
- `update.yml` 新增变更检查步骤：本次更新无任何实际变更时跳过推送、PR 与下游 `build.yml` 触发；若发现未提交的脏工作区仅告警提醒（不盲加文件，避免误提交 `secrets.toml` 等含 token 的文件）。
- 更新 `nix-packaging` skill：在 `references/nvfetcher.md` 强调用 `update.py` 更新 src 时必须支持自动 commit（读 `argv[1]`，无变化时不提交），并修正已不存在的 `rime-wanxiang` 示例为实际的 `firefox-addons` / `darwin/firefox`。
- `aria2-next` 更新脚本在设置 `GITHUB_TOKEN` 时使用认证请求查询 GitHub 最新版本，降低匿名请求触发限流的风险；未设置时仍可匿名查询。
- 修复 `etaf-manual` 安装检查找不到 `etaf` 的问题：在加载手册前激活构建环境中的 Emacs 包，保留中英文正文检查。
- 新增独立选装的 `etaf-manual` 和 `etaf-translate`，分别跟踪上游源码，仅依赖所需的核心子包。手册随包安装英文和简体中文正文，并在安装后检查两种语言的章节。
- `etaf` 聚合包对齐上游拆分后的 10 个核心子包，不再构建已移除的目录。新增的 `etaf-media` 不强制安装可选播放器依赖 libmpv 和 FFmpeg。

## 2026-12-28

- 为 `etaf` 的 `ebox` 子包补充 `ekp` 依赖，修复原生编译时找不到 `ekp` 的问题。
- `emureader` 改用 GitHub 镜像 `emacsmirror/emureader` 的标签和源码，避免将提交哈希作为 Emacs 包版本号。
- 修复 `egfx-browser` 的 Linux WebKitGTK 4.1 运行时查找：声明运行时依赖，并为原生 ELF 组件写入 store 路径 `RUNPATH`。

## 2026-12-24

- 新增 `aria2-next`：从 GitHub release 获取平台预编译二进制，并通过 release API digest 更新各平台校验值。

## 2026-12-18

- 为 `nix run .#nvfetcher` 增加网络错误重试：最多执行 3 次，失败后分别等待 20 秒和 40 秒；非网络错误直接失败。
