{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    awscli2
    circleci-cli
  ];
}
