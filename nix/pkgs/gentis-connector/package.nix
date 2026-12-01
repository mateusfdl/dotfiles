{
  lib,
  buildGoModule,
  fetchgit,
}:
let
  rev = "d75042920f4cfd8b007a2b087213cf0e0ed154e7";
  shortRev = lib.substring 0 7 rev;
in
buildGoModule {
  pname = "gentis-connector";
  version = "0-unstable-2026-12-01";

  src = fetchgit {
    url = "https://git.matheusfdl.dev/mateusfdl/channer.git";
    inherit rev;
    hash = "sha256-mZtiXspBLlmploFHIwNbrCXGJ5CVAvBbv00hwQI2vck=";
  };

  vendorHash = "sha256-7JqwcenKhaOgziXfkl32qz2VrZ0zKhNJMLfvHto/Pco=";

  subPackages = [
    "cmd/connector"
    "cmd/publish"
  ];

  env.CGO_ENABLED = 0;

  ldflags = [
    "-s"
    "-w"
  ];

  doCheck = false;

  postInstall = ''
    mv "$out/bin/publish" "$out/bin/gentis-publish"
  '';

  passthru = { inherit shortRev; };

  meta = {
    description = "Forwards Gentis events to Loki and Grafana Live";
    homepage = "https://git.matheusfdl.dev/mateusfdl/channer";
    mainProgram = "connector";
    platforms = lib.platforms.linux;
  };
}
