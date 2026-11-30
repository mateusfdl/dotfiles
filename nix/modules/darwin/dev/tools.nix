{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    ast-grep
    htop
    k6
    tmux-xpanes
  ];
}
