{
  etaf,
  lib,
  melpaBuild,
  source,
}:
melpaBuild {
  pname = "etaf-bili";
  ename = "etaf-bili";
  inherit (source) version src;
  packageRequires = [
    etaf.packages.etaf
    etaf.packages.etaf-media
    etaf.packages.etaf-ui
  ];
  # backends/bili/bili.mjs 是随包分发的 Node.js 账号后端（扫码登录）
  files = ''
    ("etaf-bili.el"
     ("lisp" "lisp/*.el")
     ("backends" "backends/*"))
  '';

  meta = {
    homepage = "https://github.com/emacs-taf/etaf-bili";
    description = "Bilibili client built with ETAF";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
