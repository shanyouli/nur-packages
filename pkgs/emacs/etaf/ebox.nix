{
  lib,
  melpaBuild,
  packageRequires ? [ ],
  source,
}:
melpaBuild {
  pname = "ebox";
  ename = "ebox";
  inherit (source) version src;
  sourceRoot = "source/packages/ebox";
  inherit packageRequires;
  files = ''
    (:defaults
      ("lisp" "lisp/*.el")
      ("native" "native/*"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf";
    description = "Retained-mode Emacs UI and layout engine";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
