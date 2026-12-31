{
  emacs,
  lib,
  melpaBuild,
  packageRequires ? [ ],
  source,
  stdenv,
}:
melpaBuild {
  pname = "etaf-media";
  ename = "etaf-media";
  inherit (source) version src;
  sourceRoot = "source/packages/etaf-media";
  inherit packageRequires;
  files = ''
    (:defaults
      ("lisp" "lisp/*.el")
      ("native" "native/*"))
  '';

  postBuild = ''
    EMACS="${emacs}/bin/emacs" EMACS_INCLUDE="${emacs}/include" \
      sh native/build-video-mpv-module.sh
  '';
  postInstall = ''
    for pkgdir in $out/share/emacs/site-lisp/elpa/etaf-media-*/; do
      install -Dm444 \
        "native/etaf-video-mpv${stdenv.hostPlatform.extensions.sharedLibrary}" \
        "$pkgdir/native/etaf-video-mpv${stdenv.hostPlatform.extensions.sharedLibrary}"
    done
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf";
    description = "Media playback, animation, and optional native video module for ETAF";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
