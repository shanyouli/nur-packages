{
  source,
  melpaBuild,
  lib,
  rustPlatform,
  stdenv,
  pkg-config,
  zstd,
}:
let
  version = lib.removePrefix "v" source.version;
  moduleName = "libemt_module${stdenv.hostPlatform.extensions.sharedLibrary}";
  emtModule = rustPlatform.buildRustPackage {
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
    buildInputs = [ zstd.dev ];
  };
in
melpaBuild {
  inherit (source) pname src;
  inherit version;
  ename = "emt";
  files = ''
    (:defaults )
  '';
  preBuild = ''
    substituteInPlace emt.el \
      --replace-fail '(concat "modules/libemt_module" module-file-suffix)' \
      "(concat \"$out/share/emacs/site-lisp/elpa/emt-${version}/libemt_module\" module-file-suffix)"
  '';
  postInstall = ''
    install -Dm444 ${emtModule}/lib/${moduleName} \
      $out/share/emacs/site-lisp/elpa/emt-${version}/${moduleName}
  '';
  meta = {
    homepage = "https://github.com/LuciusChen/emt";
    description = "Han word boundaries for Emacs via jieba-rs";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
