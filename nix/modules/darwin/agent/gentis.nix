{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.gentis
    pkgs.gentis-connector
  ];
}
