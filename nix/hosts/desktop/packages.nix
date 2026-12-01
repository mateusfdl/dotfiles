{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    bubblewrap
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
