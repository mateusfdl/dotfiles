{ lib, pkgs, ... }:
let
  flyctl = pkgs.flyctl.overrideAttrs (
    lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
      checkFlags = [ "-skip=TestSetupGitHubActionsToken|TestVersionWithoutHostname" ];
    }
  );
in
{
  home.packages = [ flyctl ];
}
