{ config, lib, ... }:
{
  determinateNix.enable = true;
  determinateNix.customSettings = {
    inherit (config.nix.settings)
      keep-derivations
      keep-outputs
      trusted-users
      warn-dirty
      ;
  };

  nix.gc.automatic = lib.mkForce false;
}
