{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  protobuf,
  libpcap,
  openssl,
}:

rustPlatform.buildRustPackage rec {
  pname = "deadlock-api-ingest";
  version = "v0.4.1";

  src = fetchFromGitHub {
    owner = "deadlock-api";
    repo = "deadlock-api-ingest";
    rev = version;
    hash = "sha256-EgyqrodwOumL0MU1ED3ubv4M8pIiooa5EAPstFoQaB4=";
  };

  cargoHash = "sha256-HN2OWd7oyFoS+DmRep8aRNTNXIKr21HUXn36trNs2IA=";

  nativeBuildInputs = [
    pkg-config
    protobuf
  ];

  buildInputs = [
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
