{
  etaf,
  lib,
  melpaBuild,
  source,
}:
melpaBuild {
  pname = "etaf-manual";
  ename = "etaf-manual";
  inherit (source) version src;
  packageRequires = [
    etaf.packages.etaf
    etaf.packages.etaf-ui
    etaf.packages.etaf-doc
  ];
  files = ''
    ("etaf-manual.el" ("lisp" "lisp/*.el"))
  '';

  postInstall = ''
    dir="$out/share/emacs/site-lisp/elpa/etaf-manual-${source.version}"
    cp -R book "$dir/book"
    emacs --batch -Q -f package-activate-all -L "$dir" -L "$dir/lisp" -l etaf-manual \
      --eval '(dolist (lang (list "en" "zh-CN"))
                (unless (plist-get (etaf-manual-book lang) :chapters)
                  (error "Empty ETAF manual: %s" lang)))'
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf-manual";
    description = "Bilingual reference manual for the Emacs Text Application Framework";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
