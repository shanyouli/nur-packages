{
  lib,
  melpaBuild,
  packageRequires ? [ ],
  source,
}:
melpaBuild {
  pname = "etaf-install";
  ename = "etaf-install";
  inherit (source) version src;
  sourceRoot = "source/packages/etaf-install";
  inherit packageRequires;
  files = ''
    (:defaults ("lisp" "lisp/*.el"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf";
    description = "Installer and manager for ETAF optional native components";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
