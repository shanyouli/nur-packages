{
  emacs,
  fetchurl,
  gnumake,
  lib,
  melpaBuild,
  packageRequires ? [ ],
  python3,
  runCommand,
  source,
  stdenv,
}:
let
  esbuildAssets = {
    "aarch64-darwin" = {
      file = "darwin-arm64";
      hash = "sha512-mVwdUb5SRkPayVadIOI78K7aAnPamoeFR2bT5nszFUZ9P8UpK4ratOdYbZZXYSqPKMHfS1wdHCJk1P1EZpRdvw==";
    };
    "x86_64-darwin" = {
      file = "darwin-x64";
      hash = "sha512-DgDaYsPWFTS4S3nWpFcMn/33ZZwAAeAFKNHNa1QN0rI4pUjgqf0f7ONmXf6d22tqTY+H9FNdgeaAa+YIFUn2Rg==";
    };
    "aarch64-linux" = {
      file = "linux-arm64";
      hash = "sha512-9QAQjTWNDM/Vk2bgBl17yWuZxZNQIF0OUUuPZRKoDtqF2k4EtYbpyiG5/Dk7nqeK6kIJWPYldkOcBqjXjrUlmg==";
    };
    "x86_64-linux" = {
      file = "linux-x64";
      hash = "sha512-9yl91rHw/cpwMCNytUDxwj2XjFpxML0y9HAOH9pNVQDpQrBxHy01Dx+vaMu0N1CKa/RzBD2hB4u//nfc+Sd3Cw==";
    };
  };
  esbuildAsset =
    esbuildAssets.${stdenv.hostPlatform.system}
      or (throw "etaf-doc: unsupported esbuild platform ${stdenv.hostPlatform.system}");
  esbuildArchive = fetchurl {
    url = "https://registry.npmjs.org/@esbuild/${esbuildAsset.file}/-/${esbuildAsset.file}-0.25.0.tgz";
    inherit (esbuildAsset) hash;
  };
  esbuild = runCommand "esbuild-0.25.0" { } ''
    mkdir -p "$out/bin" "$TMPDIR/esbuild"
    tar -xzf ${esbuildArchive} -C "$TMPDIR/esbuild"
    install -m755 "$TMPDIR/esbuild/package/bin/esbuild" "$out/bin/esbuild"
  '';
  vendorArchives = {
    "pele-1.13.0.tgz" = fetchurl {
      url = "https://registry.npmjs.org/pele/-/pele-1.13.0.tgz";
      hash = "sha256-APh52Gxabs6JfvcOGP0iiplSu6M4oMsSk7NzkA10FL0=";
    };
    "quickjs-2026-06-04.tar.gz" = fetchurl {
      url = "https://github.com/bellard/quickjs/archive/3d5e064e9dd67c70f7962836505a7fa067bf0a4e.tar.gz";
      hash = "sha256-r8zRFTPiGk5Jr0PmkJ/HI27QuS8l4B4QYc6wtH4V4F0=";
    };
    "mathjax-full-3.2.2.tgz" = fetchurl {
      url = "https://registry.npmjs.org/mathjax-full/-/mathjax-full-3.2.2.tgz";
      hash = "sha256-2PCA0uS9+3UoSqw01e/xVQAuykd3I4bTkvexRT5lP4c=";
    };
    "mhchemparser-4.2.1.tgz" = fetchurl {
      url = "https://registry.npmjs.org/mhchemparser/-/mhchemparser-4.2.1.tgz";
      hash = "sha256-LjFPe0rOfyR4aRmmWsC5qwfWH2TRqWJiWmVWnrfKyvc=";
    };
  };
in
melpaBuild {
  pname = "etaf-doc";
  ename = "etaf-doc";
  inherit (source) version src;
  sourceRoot = "source/packages/etaf-doc";
  inherit packageRequires;
  files = ''
    (:defaults
      ("lisp" "lisp/*.el")
      ("native" "native/*"))
  '';

  nativeBuildInputs = [
    esbuild
    gnumake
    python3
  ];
  preBuild = ''
    vendor_cache="$TMPDIR/etaf-vendor-cache"
    mkdir -p "$vendor_cache"
    ${lib.concatMapStringsSep "\n" (name: ''
      ln -s ${vendorArchives.${name}} "$vendor_cache/${name}"
    '') (builtins.attrNames vendorArchives)}
    export ETAF_VENDOR_CACHE="$vendor_cache"
    make -C native EMACS="${emacs}/bin/emacs" PYTHON="${python3}/bin/python3" \
      EMACS_INCLUDE="${emacs}/include" TEXT_BACKEND=${
        if stdenv.hostPlatform.isLinux then "pango-dlopen" else "coretext"
      }
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf";
    description = "Documentation renderer and native typesetting backend for ETAF";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
