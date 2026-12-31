{
  lib,
  melpaBuild,
  packageRequires ? [ ],
  source,
}:
melpaBuild {
  pname = "etaf";
  ename = "etaf";
  inherit (source) version src;
  sourceRoot = "source/packages/etaf";
  inherit packageRequires;
  files = ''
    (:defaults ("lisp" "lisp/*.el"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf";
    description = "Emacs Terminal Application Framework core";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
