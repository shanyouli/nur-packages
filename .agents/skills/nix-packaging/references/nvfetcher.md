# nvfetcher 源配置模式

源统一在 `nvfetcher.toml` 登记，运行 `nix run .#nvfetcher` 后生成 `_sources/generated.nix`。

TOML 中**不要写中文注释**（上游 nvfetcher 解析会报错，见文件头部说明）。

## 条目结构

每个包一个 `[name]` 节，`name` 必须与 `pkgs/<category>/<name>.nix` 文件名一致
（`source` 参数按文件名匹配）。两大部分：

- `src.*`：**版本从哪来**（跟踪策略）
- `fetch.*`：**源码怎么抓**

## src 模式（版本跟踪）

| 配置 | 含义 | 例子 |
|------|------|------|
| `src.github = "owner/repo"` | GitHub 存在正式 release 时使用，跟踪最新 release | `[tmux-fastcopy]` |
| `src.github_tag = "owner/repo"` | GitHub 没有正式 release，但存在可用 git tag 时使用，跟踪最新 tag | `[mkalias]`、`[pngpaste]` |
| `src.git = "https://...git"` + `git.date_format = "%Y%m%d"` | 跟踪分支最新提交；也适用于上游没有 release/tag 的仓库，版本通常使用日期 | `[manix]`、`[rime-ice]` |
| `src.pypi = "name"` | 跟踪 pypi 版本 | `[alive-progress]` |
| `src.webpage = "url"` + `src.regex = "..."` | 从网页正则抓版本 | `[vivaldi]`（注释示例） |
| `src.manual = "v30"` | 固定版本 | `["emacs30.ns-mac-input-source"]` |
| `src.from_pattern` / `src.to_pattern` | 版本号变换（配合 `$ver`） | `[maple-mono]` |

选择要点：

- `src.github`、`src.github_tag` 和 `src.git` 的区别在于**版本发现与跟踪策略**，不是 GitHub 与 Git 的简单替换。
- 上游存在正式 release 时优先使用 `src.github`；只有 tag 而没有正式 release 时使用 `src.github_tag`。
- 需要跟踪分支 HEAD 的最新提交时使用 `src.git`，即使仓库同时存在 release 或 tag 也可以这样配置。
- `src.*` 只负责确定版本和提交；`fetch.*` 负责确定源码如何下载。常见组合是 `src.github`/`src.github_tag` 配合 `fetch.github`，而 `src.git` 通常配合 `fetch.git`；具体组合应以源的实际发布结构为准。
## fetch 模式（源抓取）

| 配置 | 含义 | 例子 |
|------|------|------|
| `fetch.github = "owner/repo"` | 获取 GitHub release/tag 对应的源码 tarball | 绝大多数 GitHub 源 |
| `fetch.url = ".../$ver/..."` | 抓 release 资产（$ver 替换） | 字体 zip、.xpi、patch |
| `fetch.pypi = "name"` | 抓 pypi sdist | `[alive-progress]` |
| `fetch.git = "url"` | 抓 git HEAD | `[antifennel]` |

## 常用附加键

| 键 | 含义 | 例子 |
|----|------|------|
| `cargo_lock = ["Cargo.lock"]` | 生成 `source.cargoLock."Cargo.lock"`（Rust 包必加） | `[manix]` |
| `cargo_lock = ["./src-tauri/Cargo.lock"]` | Tauri 子目录 lock | `[cc-switch]` |
| `git.fetchSubmodules = true/false` | 是否抓 submodule | `[zpmod]` true |
| `src.from_pattern = "v(.*)"` + `src.to_pattern = "\\1"` | 把 v1.2.3 变 1.2.3 供 $ver 用 | `[pragmasevka]` |

## 典型组合速查

**Rust CLI 跟 tag：**
```toml
[ewt-rs]
src.github = "Master-Hash/ewt-rs"
fetch.github = "Master-Hash/ewt-rs"
cargo_lock = ["Cargo.lock"]
```

**Rust CLI 跟分支（日期版本）：**
```toml
[manix]
src.git = "https://github.com/kaii-zen/manix"
git.date_format = "%Y%m%d"
fetch.github = "kaii-zen/manix"
cargo_lock = ["Cargo.lock"]
```

**Go CLI 跟分支：**
```toml
[singboxp]
fetch.github = "PuerNya/sing-box"
src.git = "https://github.com/PuerNya/sing-box"
git.date_format = "%Y%m%d"
```

**Release 资产（字体/二进制）：**
```toml
[maple-mono]
src.github = "shanyouli/maple-mono-action"
src.from_pattern = "v(.*)"
src.to_pattern = "\\1"
fetch.url = "https://github.com/shanyouli/maple-mono-action/releases/download/v$ver/MapleMonoNR-TTF.zip"
```

**Firefox 扩展 .xpi：**
```toml
[darkreader]
src.github = "darkreader/darkreader"
src.from_pattern = "v(.*)"
src.to_pattern = "\\1"
fetch.url = "https://github.com/darkreader/darkreader/releases/download/v$ver/darkreader-firefox.xpi"
```

**Python pypi：**
```toml
[alive-progress]
fetch.pypi = "alive-progress"
src.pypi = "alive-progress"
```

**单文件资产（patch/icns）：**
```toml
[emacsclient]
src.git = "https://github.com/nashamri/spacemacs-logo"
fetch.url = "https://github.com/nashamri/spacemacs-logo/raw/$ver/spacemacs.icns"
```

## 运行与产出

```bash
nix run .#nvfetcher   # 读 nvfetcher.toml，写 _sources/generated.nix + 锁文件
```

也可交给 CI 代跑：`tests/dev.yaml` 置 `upNvfetcher: true` 后推送到 `dev` 分支，
devpkgs.yml 会用 `GITHUB_TOKEN` 作为 key 执行 nvfetcher 并回推变更。

- 产出经 `nix/lib/utils.nix` 的 `nurSources` 包装后注入包的 `source` 形参。
- `nurSources` 会移除 `version` 的 `v` 前缀；对于同时包含 40 位 commit hash 和 `date` 的源，会将 `version` 归一化为 `9.9.<date>`，并保留原始 commit 到 `rawVersion`。
- 包表达式通常直接使用 `inherit (source) pname src version;`，无需再次根据 `date` 判断版本。
- `source` 常见字段：`pname`、归一化后的 `version`、`date`（分支跟踪时）、`src`、`cargoLock`。
- 若 `~/.config/nvfetcher.toml` 或 `./secrets.toml` 存在会自动作为 key 文件
  （见 `nix/commands.nix` 的 nvfetcher 命令）。

## 例外：sources.json + update.py 模式

nvfetcher 抓不了的源（如需要 API key、多变体选择），在包目录放 `sources.json`：

```
pkgs/firefox-addons/
├── default.nix     # builtins.fromJSON (builtins.readFile ./sources.json)
├── sources.json    # { "<addon>": { version, url, sha256 } }
└── update.py       # nix run .#updatePy 批量刷新，自动 commit
```

`nix/pkgs.nix` 的 `sourceFn` 优先读包目录下的 `sources.json`（按包文件名取键），
没有才回落 nvfetcher 源。适用：`pkgs/darwin/firefox/`、`pkgs/firefox-addons/`。

### update.py 必须支持自动 commit

`nix run .#updatePy` 会以 `python3 <update.py> 1` 调用（固定传 `argv[1]="1"`），
因此每个 `update.py` 都必须像现有脚本（`firefox-addons`、`darwin/firefox`、`aria2-next`）
一样**在写入产物后自动 `git add` + `git commit`**，否则 CI 只会推 HEAD、
产物改动会被静默丢弃，且 flakebot 与 master 无差异时创建 PR 会报
`GraphQL: No commits between master and flakebot`。约定：

- `IS_COMMIT = sys.argv[1] if len(sys.argv) > 1 else None`：CI 传 `1` 时提交；本地手动执行不带参数则只写文件。
- 产物内容**无变化时不重写文件、不提交**（避免空 commit 与无谓 diff）。
- 提交信息用仓库 emoji 风格：`chore(🤖): 更新 <name> <old> -> <new>`。

```python
import subprocess
import sys

IS_COMMIT = sys.argv[1] if len(sys.argv) > 1 else None

def commit_source(old, new):
    subprocess.run(["git", "add", "./sources.json"], check=False)
    msg = f"chore(🤖): 更新 <name> {old} -> {new}" if old else f"chore(🤖): 新增 <name> {new}"
    subprocess.run(["git", "commit", "-m", msg], check=False)

# main() 里：仅当渲染结果与现有文件字节不同才写入，写入后
# if IS_COMMIT: commit_source(old_version, new_version)
```

可参考 `pkgs/common/aria2-next/update.py` 的完整实现。
