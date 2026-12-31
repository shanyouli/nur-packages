{
  lib,
  melpaBuild,
  packageRequires ? [ ],
  source,
}:
melpaBuild {
  pname = "etaf-ext";
  ename = "etaf-ext";
  inherit (source) version src;
  sourceRoot = "source/packages/etaf-ext";
  inherit packageRequires;
  files = ''
    (:defaults ("lisp" "lisp/*.el"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf";
    description = "Extension platform for ETAF";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
