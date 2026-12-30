{
  etaf,
  lib,
  melpaBuild,
  source,
}:
melpaBuild {
  pname = "etaf-youtube";
  ename = "etaf-youtube";
  inherit (source) version src;
  packageRequires = [
    etaf.packages.etaf
    etaf.packages.etaf-media
    etaf.packages.etaf-ui
  ];
  # backends/youtube/youtube.mjs 是随包分发的 Node.js 后端
  files = ''
    ("etaf-youtube.el"
     ("lisp" "lisp/*.el")
     ("backends" "backends/*"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf-youtube";
    description = "Native YouTube client for Emacs built on ETAF";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
