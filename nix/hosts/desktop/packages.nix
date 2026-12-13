{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    bubblewrap
    gentis
    gentis-connector
    ghostty
    glib
    nftables
    unzip
    vim
    wget
    wireguard-tools
  ];
}
