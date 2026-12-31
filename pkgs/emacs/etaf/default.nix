{
  emacs,
  fetchurl,
  gnumake,
  lib,
  melpaBuild,
  python3,
  runCommand,
  source,
  stdenv,
}:
let
  packageDependencies = {
    ecss = [ ];
    ekp = [ ];
    ebox = [
      "ecss"
      "ekp"
    ];
    etaf = [
      "ebox"
      "ecss"
    ];
    etaf-ui = [
      "etaf"
      "ebox"
    ];
    etaf-gamekit = [ "etaf" ];
    etaf-ext = [
      "etaf"
      "etaf-ui"
    ];
    etaf-install = [ ];
    etaf-doc = [ "etaf" ];
    etaf-media = [
      "etaf"
      "ebox"
    ];
  };
  packageNames = builtins.attrNames packageDependencies;
  commonArgs = {
    inherit
      emacs
      fetchurl
      gnumake
      lib
      melpaBuild
      python3
      runCommand
      source
      stdenv
      ;
  };
  packageBuilds = lib.fix (
    packages:
    lib.genAttrs packageNames (
      name:
      let
        package = import (./. + "/${name}.nix");
        args = commonArgs // {
          packageRequires = map (dependency: packages.${dependency}) packageDependencies.${name};
        };
      in
      package (builtins.intersectAttrs (builtins.functionArgs package) args)
    )
  );
  packageOutputPaths = lib.concatStringsSep " " (
    map (name: toString packageBuilds.${name}) packageNames
  );
in
runCommand "etaf-packages-${source.version}"
  {
    passthru.packages = packageBuilds;
    meta = {
      homepage = "https://github.com/emacs-taf/etaf";
      description = "ETAF framework and bundled packages";
      license = lib.licenses.gpl3Plus;
      maintainers = [ ];
      pname = "etaf";
      inherit (source) version;
      platforms = lib.platforms.unix;
    };
  }
  ''
    mkdir -p "$out/share/emacs/site-lisp"
    for packageOutput in ${packageOutputPaths}; do
      for packageDir in "$packageOutput"/share/emacs/site-lisp/elpa/*; do
        [ -d "$packageDir" ] || continue
        packageName="$(basename "$packageDir")"
        ln -s "$packageDir" "$out/share/emacs/site-lisp/$packageName"
      done
    done
  ''
