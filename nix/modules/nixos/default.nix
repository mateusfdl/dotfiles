{ ... }:
{
  imports = [
    ../common
    ./boot.nix
    ./docker.nix
    ./firewall.nix
    ./locale.nix
    ./networking.nix
    ./nix.nix
    ./rex.nix
    ./tailscale.nix
    ./users.nix
  ];
}
