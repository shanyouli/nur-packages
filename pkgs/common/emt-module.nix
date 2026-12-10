{
  lib,
  rustPlatform,
  pkg-config,
  zstd,
  sources,
}:
let
  source = sources.emt;
  version = lib.removePrefix "v" source.version;
in
rustPlatform.buildRustPackage {
  pname = "emt-module";
  inherit version;
  inherit (source) src;
  cargoRoot = "module";
  buildAndTestSubdir = "module";
  cargoLock = source.cargoLock."module/Cargo.lock";
  nativeBuildInputs = [
    rustPlatform.bindgenHook
    pkg-config
  ];
  buildInputs = [ zstd ];

  meta = {
    description = "Rust dynamic module for the emt Emacs package";
    homepage = "https://github.com/LuciusChen/emt";
    license = lib.licenses.gpl3Plus;
  };
}
