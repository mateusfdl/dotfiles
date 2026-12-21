{ pkgs, ... }:
let
  flyctl = pkgs.flyctl.overrideAttrs {
    checkFlags = [ "-skip=TestSetupGitHubActionsToken|TestVersionWithoutHostname" ];
  };
in
{
  home.packages = [ flyctl ];
}
