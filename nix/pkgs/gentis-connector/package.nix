{
  lib,
  buildGoModule,
  fetchgit,
}:
let
  rev = "e0e5f7f9367f8925c11b958e93262092b52b0fce";
  shortRev = lib.substring 0 7 rev;
in
buildGoModule {
  pname = "gentis-connector";
  version = "0-unstable-2026-12-01";

  src = fetchgit {
    url = "https://git.matheusfdl.dev/mateusfdl/channer.git";
    inherit rev;
    hash = "sha256-UQ/HPPPYHHoRznKZ4mE5Z3Pt3kSfBK2H2vk+pwU5U0Y=";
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
