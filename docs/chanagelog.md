# 变更记录

## 2026-12-29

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
