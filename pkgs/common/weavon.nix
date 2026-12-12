{
  lib,
  unstable,
  source,
}:
# weavon 是 Pandoc 3.14 的 Rust 重写版，含 61 个 workspace crate、
# Lua 5.4/LPeg（weavon-lua 的 build script 用 cc 编译其 C 源码）
# 与纯 Rust 的 PDF 引擎。唯一的外部工具是 C 编译器（由 stdenv 提供）。
# MSRV 为 1.88，故使用 nixpkgs-unstable 工具链构建。
unstable.rustPlatform.buildRustPackage rec {
  inherit (source) pname src;
  version =
    if (builtins.hasAttr "date" source) then source.date else lib.removePrefix "v" source.version;
  cargoLock = source.cargoLock."Cargo.lock";

  # 对应上游 `cargo build --release -p weavon-cli`；避免 workspace 其它 bin 一并安装。
  cargoBuildFlags = [
    "--package"
    "weavon-cli"
  ];

  # workspace 测试依赖外部夹具与 spec 数据，不适合在构建沙箱内运行。
  doCheck = false;

  meta = with lib; {
    description = "Fast Rust drop-in replacement for Pandoc with embedded PDF and Lua filters";
    homepage = "https://weavon.org/";
    changelog = "https://github.com/weavon/weavon/blob/${src.rev}/CHANGELOG.md";
    license = with licenses; [
      mit
      asl20
    ];
    mainProgram = "weavon";
    platforms = platforms.unix;
  };
}
