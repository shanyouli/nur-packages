# Shanyouli NUR PACKAGES

![Build and populate cache](https://github.com/shanyouli/nur-packages/workflows/Build%20and%20populate%20cache/badge.svg)

[![Cachix Cache](https://img.shields.io/badge/cachix-shanyouli-blue.svg)](https://shanyouli.cachix.org)

- LAST_MODIFY: 2027-01-02 01:05:09 UTC


## How to use

```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    nur-shanyouli = {
      url = "github:shanyouli/nur-packages";
      inputs.flake-utils.follows = "flake-utils";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, ... }@inputs: {
    nixosConfigurations.default = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({ ... }: {
          nixpkgs.overlays = [inputs.nur-shanyouli.overlay];
          # Binary cache (optional)
          nix.settings.substituters = [ "https://shanyouli.cachix.org" ];
          nix.settings.trusted-public-keys = [ "shanyouli.cachix.org-1:19ndCE7zQfn5vIVLbBZk6XG0D7Ago7oRNNgIRV/Oabw=" ];
        })
      ];
    };
  };
}
```


## Binary Cache

```nix
{
  nix.settings.substituters = [ "https://shanyouli.cachix.org" ];
  nix.settings.trusted-public-keys = [ "shanyouli.cachix.org-1:19ndCE7zQfn5vIVLbBZk6XG0D7Ago7oRNNgIRV/Oabw=" ];
}
```


## apps

- `ci`: Perform the verification process for github's workflows
- `devci`: Test commands used when developing or writing a package
- `nvfetcher`: Use the nvfetcher command to update the original code of the package
- `updatePy`: Updating the source code of certain packages using python scripts
- `upFlake`: Automatic `inputs` source
- `readme`: Automatic generation of readme.md files using python


## packages

Currently builds on **aarch64-darwin**, **aarch64-linux** and **x86_64-linux**, total: **97** packages.

### common

<details>
<summary>Default support for <b>aarch64-linux</b>, <b>aarch64-darwin</b> and <b>x86_64-linux</b>. , Total: <b>62</b> packages </summary>

|name|broken system|version|description|
|:---|:---|:---|:---|
|[**aria2-next**](https://github.com/AnInsomniacy/aria2-next)||3.1.5|A download engine with aria2's command line and JSON-RPC, rebuilt on mature libraries|
|[**aubeshim**](https://github.com/mwolson/aubeshim)||1.9.0|Replace all {bun, npm, pnpm, yarn} with aube|
|[**bash-env-json**](https://github.com/tesujimath/bash-env-json)||0.11.0| export of Bash environment as JSON|
|[**cc-switch**](https://github.com/saladday/cc-switch-cli)||5.13.1|CLI manager for Claude Code, Codex, Gemini, OpenCode, and OpenClaw|
|[**clash2singbox**](https://github.com/xmdhs/clash2singbox)||0.2.0|将 clash.meta 格式的配置文件或链接转换为 sing-box 格式|
|[**deeplx**](https://github.com/OwO-Network/DeepLX)||1.3.3|DeepL Free API (No TOKEN required|
|[**emacs**](https://www.gnu.org/software/emacs/)||31.1|Extensible, customizable GNU text editor|
|[**emacs**](https://www.gnu.org/software/emacs/)||20261204.0|Extensible, customizable GNU text editor|
|[**egaf**](https://github.com/emacs-gfx/egaf)||9.9.20270101|Emacs Graphical Application Framework over EGFX|
|[**egaf-monitor**](https://github.com/emacs-gfx/egaf-monitor)||9.9.20261231|Cross-host native GPU Activity Monitor and docked sidebar for GNU Emacs built on EGAF|
|[**egfx**](https://github.com/emacs-gfx/egfx)||9.9.20270101|Hardware-accelerated canvas and native container host for Emacs|
|[**egfx-browser**](https://github.com/emacs-gfx/egfx-browser)||9.9.20270101|Native OS WebView browser embedded inside GNU Emacs|
|[**elog**](https://github.com/Kinneyzhang/elog)||9.9.20251217|A powerful logging system for Emacs Lisp inspired by Log4j, Winston and loguru|
|[**emt**](https://github.com/LuciusChen/emt)||0.12.3|Han word boundaries for Emacs via jieba-rs|
|[**emureader**](https://codeberg.org/MonadicSheep/emureader)||0.4.1|An all-in-one document reader for all formats in Emacs, backed by MuPDF|
|[**emacs-packages-etaf**](https://github.com/emacs-taf/etaf)|||ETAF framework and bundled packages|
|[**etaf-bili**](https://github.com/emacs-taf/etaf-bili)||9.9.20261226|Bilibili client built with ETAF|
|[**etaf-manual**](https://github.com/emacs-taf/etaf-manual)||9.9.20270102|Bilingual reference manual for the Emacs Text Application Framework|
|[**etaf-md**](https://github.com/emacs-taf/etaf-md)||9.9.20261231|Modern Markdown reading view and living-document renderer built on ETAF|
|[**etaf-org**](https://github.com/emacs-taf/etaf-org)||9.9.20261227|Modern Org reading view and living-document engine built on ETAF|
|[**etaf-pi**](https://github.com/emacs-taf/etaf-pi)||9.9.20261022|Pi agent client for Emacs with streamed conversations and tool output|
|[**etaf-reader**](https://github.com/emacs-taf/etaf-reader)||9.9.20261228|Local ebook reader for Emacs built on ETAF|
|[**etaf-translate**](https://github.com/emacs-taf/etaf-translate)||9.9.20261226|Inline and side-by-side translation for ETAF views|
|[**etaf-video-player**](https://github.com/emacs-taf/etaf-video-player)||9.9.20261229|Local video and streams in Emacs as image frames with sound on ETAF|
|[**etaf-youtube**](https://github.com/emacs-taf/etaf-youtube)||9.9.20261229|Native YouTube client for Emacs built on ETAF|
|[**herdrel**](https://github.com/ChyuWei/herdrel)||0.2.3|Emacs frontend for persistent Herdr Core terminals and AI agents|
|[**rexel**](https://github.com/dakra/rexel)||0.8.0|Rex multiplexer client for Emacs, built on Ghostel|
|[**emacs**](https://www.gnu.org/software/emacs/)||31.2-rc1|Extensible, customizable GNU text editor|
|[**emt-module**](https://github.com/LuciusChen/emt)||0.12.3|Rust dynamic module for the emt Emacs package|
|[**fav**](https://github.com/kingwingfly/fav)||1.5.0|Back up your favorite bilibili resources with CLI|
|[**fisher**](https://github.com/jorgebucaran/fisher)||5.0.0|A plugin manager for Fish|
|[**flexfox**](https://github.com/yuuqilin/FlexFox)||7.1.3|Firefox Chrome css|
|[**jcode**](https://github.com/1jehuang/jcode)||1.12.3|Coding Agent Harness|
|[**antifennel**](https://git.sr.ht/~technomancy/antifennel)||20260926|Turn Lua code into Fennel code|
|[**jeejah**](https://gitlab.com/technomancy/jeejah)||0.3.2-1|An nREPL server|
|[**manix**](https://github.com/kaii-zen/manix/tree/master)||20210728|A fast CLI documentation searcher for Nix|
|[**maple-mono**](https://github.com/shanyouli/maple-mono-action)||8-1bd275a|我的自定义 Maple Mono (NR 窄体)|
|[**maple-mono-cn**](https://github.com/shanyouli/maple-mono-action)||8-1bd275a|我的自定义 Maple Mono (NR 窄体, 含简体中文)|
|[**maple-mono-cn-vf**](https://github.com/shanyouli/maple-mono-action)||8-1bd275a|我的自定义 Maple Mono (NR 窄体, 含简体中文, 可变字体)|
|[**maple-mono-nf**](https://github.com/shanyouli/maple-mono-action)||8-1bd275a|我的自定义 Maple Mono (NR 窄体, 带 Nerd Font 图标)|
|[**maple-mono-nf-cn**](https://github.com/shanyouli/maple-mono-action)||8-1bd275a|我的自定义 Maple Mono (NR 窄体, 含简体中文与 Nerd Font 图标)|
|[**maple-mono-nf-cn-vf**](https://github.com/shanyouli/maple-mono-action)||8-1bd275a|我的自定义 Maple Mono (NR 窄体, 含简体中文与 Nerd Font 图标, 可变字体)|
|[**maple-mono-nf-vf**](https://github.com/shanyouli/maple-mono-action)||8-1bd275a|我的自定义 Maple Mono (NR 窄体, 可变字体)|
|[**maple-mono-vf**](https://github.com/shanyouli/maple-mono-action)||8-1bd275a|我的自定义 Maple Mono (NR 窄体, 可变字体)|
|[**mtranserver**](https://github.com/xxnuo/MTranServer)||5.7.1|Offline translation model server|
|[**nix-index**](None)|||None|
|[**nu-lint**](https://github.com/wvhulle/nu-lint)||20261220|Linter for Nu shell scripts that helpfully suggests improvements|
|[**pragmasevka**](https://github.com/shanyouli/iosevka)||34.10.0|我的自定义 iosvake|
|[**pragmasevka-nerd**](https://github.com/shanyouli/iosevka)||34.10.0|我的自定义 iosvake|
|[**pragmasevka-sans**](https://github.com/shanyouli/iosevka)||34.10.0|我的自定义 iosvake|
|[**pragmasevka-sc**](https://github.com/shanyouli/iosevka)||34.10.0|我的自定义 iosvake, 使用 LXGW-wenKai 作为中文字体|
|[**pragmasevka-sc-nf**](https://github.com/shanyouli/iosevka)||34.10.0|我的自定义 iosvake, 使用 LXGW-wenKai 作为中文字体|
|[**pragmasevka-serif**](https://github.com/shanyouli/iosevka)||34.10.0|我的自定义 iosvake|
|[**rime-frost**](https://github.com/gaboolic/rime-frost)||1.0.6|Rime 配置:白霜拼音|
|[**rime-ice**](https://dvel.me/posts/rime-ice/)||9.9.20261223|Rime 配置:雾凇拼音|
|[**sarasa-term**](https://github.com/laishulu/Sarasa-Term-SC-Nerd)||2.3.1|中英文宽度完美 2:1 字体|
|[**seam**](https://github.com/Borber/seam)||_cli.0.1.39|获取多直播平台的直播源|
|[**singboxp**](https://sing-box.sagernet.org)||20260112|The universal proxy platform|
|[**tmux-fastcopy**](https://github.com/abhinav/tmux-fastcopy/tree/main)||0.15.0|easymotion-style text copying for tmux.|
|[**userChromeJS**](https://github.com/benzBrake/userChrome.js-Loader)||20261229|Firefox scripts |
|[**weavon**](https://weavon.org/)||0.3.3|Fast Rust drop-in replacement for Pandoc with embedded PDF and Lua filters|
|[**zpmod**](https://github.com/z-shell/zpmod)||2.0.6|Zsh module transparently and automatically compiles sourced scripts|
</details>

### darwin

<details>
<summary>Only support for <b>aarch64-darwin</b>. , Total: <b>12</b> packages </summary>

|name|broken system|version|description|
|:---|:---|:---|:---|
|[**borders**](https://github.com/FelixKratz/JankyBorders)||1.9.0|window border system for macOS|
|[**dutis**](https://github.com/tsonglew/dutis)||2.24.1|A command-line tool to select default applications, based on duti|
|[**EmacsClient**](None)||29.2|None|
|[**firefox-esr**](http://www.mozilla.com/en-US/firefox/)||153.9.0esr|Mozilla Firefox, free web browser (binary package)|
|[**lporg**](https://github.com/blacktop/lporg)||20.4.32|Organize Your macOS Launchpad Apps|
|[**mkalias**](https://github.com/reckenrode/mkalias)||0.4.0|Simple command-line tool to create Finder aliases|
|[**nowplaying-cli**](https://github.com/kirtan-shah/nowplaying-cli)||2.1.0|macOS command-line utility for retrieving currently playing media|
|[**openwith**](https://github.com/ColeMei/openwith)||0.7.1|Manage macOS file extension associations from the terminal |
|[**pngpaste**](https://github.com/jcsalterego/pngpaste)||0.2.3|Paste PNG into files, much like pbpaste does for text. |
|[**switchaudio-osx**](https://github.com/deweller/switchaudio-osx)||1.2.2|Change the audio source for Mac OS X from the command line|
|[**yabai**](https://github.com/Christian-SC26/yabai)||7.14.0|Tiling window manager for macOS (maintained macOS 27 fork of yabai)|
|[**yabai-zsh-completions**](https://github.com/Amar1729/yabai-zsh-completions)||20231113|zsh completions for yabai, the tiling window manager|
</details>

### firefox-addons

<details>
<summary><b>firefox extension</b>, default support for all systems that support firefox. , Total: <b>18</b> packages </summary>

|name|broken system|version|description|
|:---|:---|:---|:---|
|[**auto-tab-discard**](https://webextension.org/listing/tab-discard.html)||0.7.7|Dark Reader Chrome and Firefox extension|
|[**browserpass-ce**](https://github.com/browserpass/browserpass-extension)||3.13.0|Browserpass is a browser extension for Firefox and Chrome to retrieve login details from zx2c4's pass (<a href="https://prod.outgoing.prod.webservices.mozgcp.net/v1/fcd8dcb23434c51a78197a1c25d3e2277aa1bc764c827b4b4726ec5a5657eb64/http%3A//passwordstore.org" rel="nofollow">passwordstore.org</a>) straight from your browser. Tags: passwordstore, password store, password manager, passwordmanager, gpg|
|[**chrome-mask**](https://github.com/denschub/chrome-mask)||11.0.0|Makes Firefox wear a mask to look like Chrome.|
|[**darkreader**](https://darkreader.org/)||4.9.138|Dark Reader Chrome and Firefox extension|
|[**download-with-aria2**](https://github.com/jc3213/download_with_aria2)||5.0.0.4343|Browser extension for aria2c json-rpc |
|[**easy-image-blocker**](https://addons.mozilla.org/en-US/firefox/addon/easy-image-blocker/)||3.1.5|Easy Image Blocker is the Add-on to control the loading of the image.|
|[**immersive-translate**](https://immersivetranslate.com/)||1.36.7|Immersive Dual Web Page Translation Extension |
|[**kiss-translator**](https://github.com/fishjar/kiss-translator)||2.2.10|Simple, open source bilingual translation extension & Greasemonkey script|
|[**noscript**](https://noscript.net/)||13.6.40|NoScript Security Suite|
|[**privacy-pass**](https://github.com/cloudflare/pp-browser-extension)||4.0.2|Client for Privacy Pass protocol providing unlinkable cryptographic tokens|
|[**raindropio**](https://app.raindrop.io/)||6.8.11|All-in-one bookmark manager|
|[**sidebery**](https://github.com/mbnuqw/sidebery)||5.7.0|Firefox extension for managing tabs and bookmarks in sidebar|
|[**styl-us**](https://add0n.com/stylus.html)||2.4.21|Stylus - Userstyles Manager|
|[**surfingkeys_ff**](https://github.com/brookhong/Surfingkeys)||1.19.5|Map your keys for web surfing, expand your browser with javascript and keyboard. |
|[**ublock-origin**](https://github.com/gorhill/uBlock)||1.78.2|uBlock Origin - An efficient blocker for Chromium and Firefox. Fast and lean. |
|[**user-agent-string-switcher**](https://add0n.com/useragent-switcher.html)||0.7.3|User-Agent Switcher and Manager|
|[**violentmonkey**](https://violentmonkey.github.io)||2.50.0|An open source userscript manager.|
|[**zeroomega**](https://github.com/zero-peak/ZeroOmega)||3.6.0| Manage and switch between multiple proxies quickly & easily.|
</details>

### python3-apps

<details>
<summary>Installing <b>python programs</b> with nix. , Total: <b>5</b> packages </summary>

|name|broken system|version|description|
|:---|:---|:---|:---|
|[**alive-progress**](None)||3.3.0|None|
|[**musicdl**](https://github.com/CharlesPikachu/musicdl)||20261230|A lightweight music downloader written in pure python.|
|[**pyfreeproxy**](https://github.com/CharlesPikachu/freeproxy)||20270101|FreeProxy: Collecting free proxies from internet|
|[**sd**](None)||20261208|My system command line|
|[**websocket-bridge-python**](None)||0.0.2|None|
</details>

