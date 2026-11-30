{ pkgs, ... }:
let
  rubyEnv = pkgs.ruby.withPackages (_: builtins.attrValues (pkgs.ruby.buildGems ./ruby/gemset.nix));
in
{
  home.packages = [ rubyEnv ];

  home.sessionPath = [
    "$HOME/.local/share/gem/ruby/${pkgs.ruby.version.libDir}/bin"
  ];
}
