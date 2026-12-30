{
  etaf,
  lib,
  melpaBuild,
  source,
}:
melpaBuild {
  pname = "etaf-md";
  ename = "etaf-md";
  inherit (source) version src;
  packageRequires = [
    etaf.packages.etaf
    etaf.packages.etaf-media
    etaf.packages.etaf-ui
    etaf.packages.etaf-doc
  ];
  files = ''
    ("etaf-md.el" ("lisp" "lisp/*.el"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf-md";
    description = "Modern Markdown reading view and living-document renderer built on ETAF";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
