{
  etaf,
  lib,
  melpaBuild,
  source,
}:
melpaBuild {
  pname = "etaf-org";
  ename = "etaf-org";
  inherit (source) version src;
  packageRequires = [
    etaf.packages.etaf
    etaf.packages.etaf-media
    etaf.packages.etaf-ui
    etaf.packages.etaf-doc
  ];
  files = ''
    ("etaf-org.el" ("lisp" "lisp/*.el"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf-org";
    description = "Modern Org reading view and living-document engine built on ETAF";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
