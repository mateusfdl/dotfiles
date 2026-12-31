{ lib, ... }:
{
  nix.enable = true;
  nix.settings.auto-optimise-store = lib.mkForce false;
  nix.optimise.automatic = true;
  nix.gc.automatic = lib.mkForce false;
}
