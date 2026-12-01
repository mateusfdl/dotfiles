{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:
let
  rev = "ec709f7557be12fd7c1a90b38183e6809080463f";
  shortRev = lib.substring 0 7 rev;
in
buildGoModule (finalAttrs: {
  pname = "gentis";
  version = "0-unstable-2026-12-01";

  src = fetchFromGitHub {
    owner = "mateusfdl";
    repo = "zentis";
    inherit rev;
    hash = "sha256-y+R960VCfsTg/iCpPzQeHNgEX9Ys8nItnBWFFGx8rk4=";
  };

  vendorHash = "sha256-wQHR/cOVZNrBOdjnCWAKKqHDMwuxebxrEz10zeyRaD0=";

  subPackages = [ "cmd/gentis" ];

  env.CGO_ENABLED = 0;

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${finalAttrs.version}"
    "-X main.commit=${shortRev}"
  ];

  doCheck = false;

  passthru = { inherit shortRev; };

  meta = {
    description = "Real-time pub/sub server with gRPC and WebSocket transports";
    homepage = "https://github.com/mateusfdl/zentis";
    license = lib.licenses.mit;
    mainProgram = "gentis";
    platforms = lib.platforms.linux;
  };
})
