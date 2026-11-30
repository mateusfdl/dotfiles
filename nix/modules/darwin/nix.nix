{ lib, ... }:
{
  nix.enable = false;
  nix.gc.automatic = lib.mkForce false;
}
