{ pkgs, ... }:
{
  home.packages = with pkgs; [
    deadnix
    neovim-unwrapped
    nil
    nixfmt
    statix
  ];
}
