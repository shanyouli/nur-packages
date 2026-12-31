{
  lib,
  melpaBuild,
  packageRequires ? [ ],
  source,
}:
melpaBuild {
  pname = "etaf-ui";
  ename = "etaf-ui";
  inherit (source) version src;
  sourceRoot = "source/packages/etaf-ui";
  inherit packageRequires;
  files = ''
    (:defaults ("lisp" "lisp/*.el"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf";
    description = "Reusable UI components for ETAF";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
