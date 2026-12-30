{
  etaf,
  lib,
  melpaBuild,
  source,
}:
melpaBuild {
  pname = "etaf-video-player";
  ename = "etaf-video-player";
  inherit (source) version src;
  packageRequires = [
    etaf.packages.etaf
    etaf.packages.etaf-media
    etaf.packages.etaf-ui
  ];
  files = ''
    ("etaf-video-player.el" ("lisp" "lisp/*.el"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf-video-player";
    description = "Local video and streams in Emacs as image frames with sound on ETAF";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
