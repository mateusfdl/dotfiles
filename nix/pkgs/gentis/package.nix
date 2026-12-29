{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:
let
  rev = "bae64fe3b2bb4353fdc2a1feb0b21ce7cbfd37d0";
  shortRev = lib.substring 0 7 rev;
in
buildGoModule (finalAttrs: {
  pname = "gentis";
  version = "0-unstable-2026-12-13";

  src = fetchFromGitHub {
    owner = "mateusfdl";
    repo = "zentis";
    inherit rev;
    hash = "sha256-M3/KLaH6Y+tKqNAOHqi3SF2+gXWcwNCZvc93VD+lW3w=";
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
    description = "Real-time pub/sub server with gRPC and WebSocket transports, and its publish and subscribe client";
    homepage = "https://github.com/mateusfdl/zentis";
    license = lib.licenses.mit;
    mainProgram = "gentis";
    platforms = lib.platforms.unix;
  };
})
