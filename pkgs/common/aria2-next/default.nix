{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:
let
  release = builtins.fromJSON (builtins.readFile ./release.json);
  platform =
    release.platforms.${stdenv.hostPlatform.system}
      or (throw "aria2-next: unsupported system ${stdenv.hostPlatform.system}");
  src = fetchurl {
    url = "https://github.com/AnInsomniacy/aria2-next/releases/download/v${release.version}/${platform.asset}";
    inherit (platform) sha256;
  };
in
stdenv.mkDerivation {
  pname = "aria2-next";
  inherit (release) version;
  inherit src;

  dontUnpack = true;

  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];

  installPhase = ''
    runHook preInstall

    install -Dm755 "$src" "$out/bin/aria2-next"

    runHook postInstall
  '';

  meta = with lib; {
    description = "A download engine with aria2's command line and JSON-RPC, rebuilt on mature libraries";
    homepage = "https://github.com/AnInsomniacy/aria2-next";
    license = licenses.gpl2Plus;
    platforms = platforms.unix;
    mainProgram = "aria2-next";
  };
}
