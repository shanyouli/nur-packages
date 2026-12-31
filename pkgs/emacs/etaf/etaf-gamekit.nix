{
  lib,
  melpaBuild,
  packageRequires ? [ ],
  source,
}:
melpaBuild {
  pname = "etaf-gamekit";
  ename = "etaf-gamekit";
  inherit (source) version src;
  sourceRoot = "source/packages/etaf-gamekit";
  inherit packageRequires;
  files = ''
    (:defaults
      ("lisp" "lisp/*.el")
      ("native" "native/*"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf";
    description = "Game runtime and backend adapters for ETAF";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
