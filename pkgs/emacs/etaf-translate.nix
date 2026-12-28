{
  etaf,
  lib,
  melpaBuild,
  source,
}:
melpaBuild {
  pname = "etaf-translate";
  ename = "etaf-translate";
  inherit (source) version src;
  packageRequires = [
    etaf.packages.etaf
    etaf.packages.etaf-ui
    etaf.packages.etaf-ext
  ];
  files = ''
    ("etaf-translate.el" ("lisp" "lisp/*.el"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf-translate";
    description = "Inline and side-by-side translation for ETAF views";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
