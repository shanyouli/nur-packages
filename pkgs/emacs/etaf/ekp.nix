{
  emacs,
  gnumake,
  lib,
  melpaBuild,
  packageRequires ? [ ],
  source,
  stdenv,
}:
melpaBuild {
  pname = "ekp";
  ename = "ekp";
  inherit (source) version src;
  sourceRoot = "source/packages/ekp";
  inherit packageRequires;
  files = ''
    (:defaults
      ("lisp" "lisp/*.el")
      ("dictionaries" "dictionaries/*")
      ("native" "native/*"))
  '';

  nativeBuildInputs = [ gnumake ];
  postBuild = ''
    make -C native PROFILE=portable CC="$CC" EMACS_INCLUDE="${emacs}/include"
  '';
  postInstall = ''
    for pkgdir in $out/share/emacs/site-lisp/elpa/ekp-*/; do
      install -Dm444 native/ekp${stdenv.hostPlatform.extensions.sharedLibrary} \
        "$pkgdir/native/ekp${stdenv.hostPlatform.extensions.sharedLibrary}"
    done
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf";
    description = "Emacs paragraph and CJK layout engine with an optional native module";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
