{
  emacs,
  gnumake,
  lib,
  melpaBuild,
  runCommand,
  source,
  stdenv,
}:
let
  packageNames = builtins.attrNames packageDependencies;
  hasPortableNativeBuild = stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin;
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
  buildPackage =
    packages: name:
    melpaBuild (
      {
        pname = name;
        ename = name;
        inherit (source) version src;
        sourceRoot = "source/packages/${name}";
        packageRequires = map (dependency: packages.${dependency}) packageDependencies.${name};
        files = ''
          (:defaults
            ("lisp" "lisp/*.el")
            ("dictionaries" "dictionaries/*")
            ("native" "native/*"))
        '';
      }
      // lib.optionalAttrs (name == "ekp" && hasPortableNativeBuild) {
        nativeBuildInputs = [ gnumake ];
        postBuild = ''
          make -C native PROFILE=portable CC="$CC" EMACS_INCLUDE="${emacs}/include"
        '';
        postInstall = ''
          for pkgdir in $out/share/emacs/site-lisp/elpa/ekp-*/; do
            install -Dm444 native/ekp${stdenv.hostPlatform.extensions.sharedLibrary} "$pkgdir/native/ekp${stdenv.hostPlatform.extensions.sharedLibrary}"
          done
        '';
      }
    );
  packageBuilds = lib.fix (packages: lib.genAttrs packageNames (buildPackage packages));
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
