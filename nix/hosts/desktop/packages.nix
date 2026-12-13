{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    bubblewrap
    gentis
    ghostty
    glib
    nftables
    unzip
    vim
    wget
    wireguard-tools
  ];
}
