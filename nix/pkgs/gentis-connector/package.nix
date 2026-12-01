{
  lib,
  buildGoModule,
  fetchgit,
}:
let
  rev = "b96ec7419cfca7774190e7149917922d343b6eb9";
  shortRev = lib.substring 0 7 rev;
in
buildGoModule {
  pname = "gentis-connector";
  version = "0-unstable-2026-12-01";

  src = fetchgit {
    url = "https://git.matheusfdl.dev/mateusfdl/channer.git";
    inherit rev;
    hash = "sha256-ta7otQtLxr2L2Bw9N11nQT3+KO+zP7WKfXt6xeZdmdo=";
  };

  vendorHash = "sha256-VMKF82vS2W0aUR1Up3+3Su9IvkuUHO3Guj7jNamTbjA=";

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
