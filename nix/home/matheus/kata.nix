{ inputs, ... }:
{
  imports = [ inputs.kata.homeModules.default ];

  programs.kata.enable = false;
}
