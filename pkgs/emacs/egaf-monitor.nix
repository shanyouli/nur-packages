{
  lib,
  melpaBuild,
  source,
  egfx,
  egaf,
}:

melpaBuild {
  inherit (source) pname src version;
  ename = "egaf-monitor";
  packageRequires = [
    egfx
    egaf
  ];
  files = ''
    (:defaults)
  '';
  meta = {
    homepage = "https://github.com/emacs-gfx/egaf-monitor";
    description = "Cross-host native GPU Activity Monitor and docked sidebar for GNU Emacs built on EGAF";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
