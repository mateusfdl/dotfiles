{ pkgs, ... }:
{
  environment.systemPackages = [
    (pkgs.wrapOBS { plugins = [ pkgs.obs-studio-plugins.obs-shaderfilter ]; })
  ];
}
