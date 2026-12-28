{
  emacs,
  gnumake,
  lib,
  stdenv,
  melpaBuild,
  source,
  sources,
  egfx,
  webkitgtk_4_1,
  patchelf,
  egaf,
}:

melpaBuild rec {
  inherit (source) pname src version;
  ename = "egfx-browser";
  packageRequires = [
    egfx
    egaf
  ];
  nativeBuildInputs = [
    gnumake
    patchelf
  ];
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ webkitgtk_4_1 ];
  files = ''
    (:defaults
      ("bin" "bin/*"))
  '';
  postBuild = ''
    make -C native PROFILE=portable CC="$CC" \
      EMACS_INCLUDE="${emacs}/include" \
      EGFX_INCLUDE="${sources.egfx.src}/native/include"
  '';
  postInstall = ''
    for pkgdir in $out/share/emacs/site-lisp/elpa/egfx-browser-*/; do
      install -Dm444 native/egfx-browser-webview${stdenv.hostPlatform.extensions.sharedLibrary} \
        "$pkgdir/native/egfx-browser-webview${stdenv.hostPlatform.extensions.sharedLibrary}"
      install -Dm755 native/egfx-browser-host "$pkgdir/bin/egfx-browser-host"
      install -Dm755 -t "$pkgdir/bin" bin/*
      cp -R server "$pkgdir/"
    done
  '';
  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
    for f in \
      $out/share/emacs/site-lisp/elpa/egfx-browser-*/native/egfx-browser-webview${stdenv.hostPlatform.extensions.sharedLibrary} \
      $out/share/emacs/site-lisp/elpa/egfx-browser-*/bin/egfx-browser-host; do
      [ -f "$f" ] || continue
      patchelf --add-rpath "${lib.makeLibraryPath [ webkitgtk_4_1 ]}" "$f"
    done
  '';

  meta = {
    homepage = "https://github.com/emacs-gfx/egfx-browser";
    description = "Native OS WebView browser embedded inside GNU Emacs";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
