{ username, ... }:
{
  imports = [
    ../../modules/darwin
    ../../modules/darwin/agent/claude-code.nix
    ../../modules/darwin/agent/gentis.nix
    ../../modules/darwin/agent/paseo.nix
    ../../modules/darwin/desktop/apps.nix
    ../../modules/darwin/desktop/fonts.nix
    ../../modules/darwin/desktop/ghostty.nix
    ../../modules/darwin/dev/cloud.nix
    ../../modules/darwin/dev/docker.nix
    ../../modules/darwin/dev/odin.nix
    ../../modules/darwin/dev/toolchain.nix
    ../../modules/darwin/dev/tools.nix
    ../../modules/darwin/dev/vscode.nix
    ../../modules/darwin/media/media.nix
    ../../modules/darwin/networking/wireguard.nix
  ];

  networking.hostName = "macbook";

  home-manager.users.${username} = import ../../home/matheus;

  system.stateVersion = 7;
}
