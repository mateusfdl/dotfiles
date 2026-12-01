{ pkgs, ... }:
let
  ruby = pkgs.ruby_4_0;
  rubyEnv = ruby.withPackages (_: builtins.attrValues (ruby.buildGems ./ruby/gemset.nix));
in
{
  home.packages = [ rubyEnv ];

  home.sessionPath = [
    "$HOME/.local/share/gem/ruby/${ruby.version.libDir}/bin"
  ];
}
