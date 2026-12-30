{
  etaf,
  lib,
  melpaBuild,
  source,
}:
melpaBuild {
  pname = "etaf-pi";
  ename = "etaf-pi";
  inherit (source) version src;
  packageRequires = [
    etaf.packages.etaf
    etaf.packages.etaf-ui
  ];
  files = ''
    ("etaf-pi.el" ("lisp" "lisp/*.el"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf-pi";
    description = "Pi agent client for Emacs with streamed conversations and tool output";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
