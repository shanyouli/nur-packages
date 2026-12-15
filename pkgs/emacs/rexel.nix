{
  consult,
  ghostel,
  lib,
  melpaBuild,
  source,
  websocket,
  withConsult ? true,
}:
melpaBuild {
  inherit (source) pname version src;
  ename = "rexel";
  packageRequires = [
    ghostel
    websocket
  ]
  ++ lib.optional withConsult consult;
  files = "(:defaults )";
  postPatch = ''
    cp lisp/*.el .
    ${lib.optionalString withConsult "cp extensions/consult-rexel/*.el ."}
  '';
  meta = {
    homepage = "https://github.com/dakra/rexel";
    description = "Rex multiplexer client for Emacs, built on Ghostel";
    license = lib.licenses.gpl3Plus;
    maintainers = [ ];
  };
}
