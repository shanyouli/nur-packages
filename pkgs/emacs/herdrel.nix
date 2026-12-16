{
  lib,
  melpaBuild,
  source,
  ghostel,
}:

melpaBuild {
  inherit (source) pname src version;
  ename = "herdrel";
  packageRequires = [ ghostel ];
  files = ''
    (:defaults
      ("assets" "assets/*"))
  '';
  meta = {
    homepage = "https://github.com/ChyuWei/herdrel";
    description = "Emacs frontend for persistent Herdr Core terminals and AI agents";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
