{
  lib,
  melpaBuild,
  packageRequires ? [ ],
  source,
}:
melpaBuild {
  pname = "ecss";
  ename = "ecss";
  inherit (source) version src;
  sourceRoot = "source/packages/ecss";
  inherit packageRequires;
  files = ''
    (:defaults ("lisp" "lisp/*.el"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf";
    description = "CSS selector, schema, stylesheet, and cascade engine for Emacs";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
