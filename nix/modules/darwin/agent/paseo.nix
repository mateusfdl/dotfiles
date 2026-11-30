{ pkgs, ... }:
let
  paseo-cli = pkgs.writeShellScriptBin "paseo" ''
    exec /Applications/Paseo.app/Contents/Resources/bin/paseo "$@"
  '';
in
{
  environment.systemPackages = [ paseo-cli ];
}
