{ pkgs, ... }:
{
  home.packages = with pkgs; [
    delta
    git
    git-lfs
  ];
}
