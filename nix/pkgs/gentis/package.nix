{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:
let
  rev = "c0079d498d76142a64dbfb78ca39b4df91c0282e";
  shortRev = lib.substring 0 7 rev;
in
buildGoModule (finalAttrs: {
  pname = "gentis";
  version = "0-unstable-2026-12-13";

  src = fetchFromGitHub {
    owner = "mateusfdl";
    repo = "zentis";
    inherit rev;
    hash = "sha256-D8B2ONTfc+bSl22QzwGrpw6jb7LhWcfTzWsIk52QDBU=";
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
