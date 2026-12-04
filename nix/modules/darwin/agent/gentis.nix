{ pkgs, ... }:
{
  environment.systemPackages = [ pkgs.gentis-connector ];
}
