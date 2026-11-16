{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  protobuf,
  aws-lc,
  libpcap,
  openssl,
}:

rustPlatform.buildRustPackage rec {
  pname = "deadlock-api-ingest";
  version = "v0.4.8";

  src = fetchFromGitHub {
    owner = "deadlock-api";
    repo = "deadlock-api-ingest";
    rev = version;
    hash = "sha256-7aFo2dlxLBUkbXW2r1OFe7ex6PqzjoNNJQ2lVpqHxgg=";
  };

  cargoHash = "sha256-wnYuT9M55PxrinnjwsmpfxVLf1Uxs7Uoy+IWxURqCB0=";

  nativeBuildInputs = [
    pkg-config
    protobuf
  ];

  buildInputs = [
    aws-lc
    libpcap
    openssl
  ];

  meta = {
    description = "A network packet capture tool that monitors HTTP traffic for Deadlock game replay files and ingests
    metadata to the Deadlock API.";
    homepage = "https://github.com/deadlock-api/deadlock-api-ingest";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.wizardlink ];
  };
}
