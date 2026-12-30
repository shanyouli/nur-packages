{
  etaf,
  lib,
  melpaBuild,
  source,
}:
melpaBuild {
  pname = "etaf-reader";
  ename = "etaf-reader";
  inherit (source) version src;
  packageRequires = [
    etaf.packages.etaf
    etaf.packages.etaf-ui
  ];
  # backends/ebook-parse/ebook_parse.py 是随包分发的电子书解析后端（仅用 Python 标准库）
  files = ''
    ("etaf-reader.el"
     ("lisp" "lisp/*.el")
     ("backends" "backends/*"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf-reader";
    description = "Local ebook reader for Emacs built on ETAF";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
