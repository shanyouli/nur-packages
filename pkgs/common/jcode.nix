{
  rustPlatform,
  source,
  lib,
  pkg-config,
  openssl,
  stdenv,
  apple-sdk,
  aws-lc,
  zstd,
  oniguruma,
  sqlite,
}:
rustPlatform.buildRustPackage rec {
  inherit (source) pname version src;
  nativeBuildInputs = [
    rustPlatform.bindgenHook
    pkg-config
  ];
  doCheck = false;
  buildInputs = [
    openssl
    aws-lc
    zstd
    oniguruma
    sqlite
  ]
  ++ lib.optionals stdenv.isDarwin [ apple-sdk ];
  cargoLock = source.cargoLock."Cargo.lock";
  meta = with lib; {
    description = "Coding Agent Harness";
    homepage = "https://github.com/1jehuang/jcode";
    license = licenses.mit;
    maintainers = [ ];
  };
}
