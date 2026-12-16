{
  emacs,
  gnumake,
  lib,
  stdenv,
  melpaBuild,
  source,
}:

melpaBuild rec {
  inherit (source) pname src version;
  ename = "egfx";
  nativeBuildInputs = [ gnumake ];
  files = ''
    (:defaults
      ("lisp" "lisp/*.el"))
  '';
  postBuild = ''
    make -C native PROFILE=portable CC="$CC" EMACS_INCLUDE="${emacs}/include"
  '';
  postInstall = ''
    for pkgdir in $out/share/emacs/site-lisp/elpa/egfx-*/; do
      install -Dm444 native/egfx-core${stdenv.hostPlatform.extensions.sharedLibrary} \
        "$pkgdir/native/egfx-core${stdenv.hostPlatform.extensions.sharedLibrary}"
    done
  '';
  meta = {
    homepage = "https://github.com/emacs-gfx/egfx";
    description = "Hardware-accelerated canvas and native container host for Emacs";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
