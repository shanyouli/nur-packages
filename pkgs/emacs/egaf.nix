{
  lib,
  melpaBuild,
  source,
  egfx,
}:

melpaBuild {
  inherit (source) pname src version;
  ename = "egaf";
  packageRequires = [ egfx ];
  files = ''
    (:defaults)
  '';
  meta = {
    homepage = "https://github.com/emacs-gfx/egaf";
    description = "Emacs Graphical Application Framework over EGFX";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
