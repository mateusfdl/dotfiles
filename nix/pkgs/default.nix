pkgs: {
  cmakelint = pkgs.callPackage ./cmakelint/package.nix { };
  gentis = pkgs.callPackage ./gentis/package.nix { };
  gentis-connector = pkgs.callPackage ./gentis-connector/package.nix { };
  paseo-desktop = pkgs.callPackage ./paseo-desktop/package.nix { };
  raddebugger = pkgs.callPackage ./raddebugger/package.nix { };
  sf-pro-fonts = pkgs.callPackage ./sf-pro-fonts/package.nix { };
  vikunja-cli = pkgs.callPackage ./vikunja-cli/package.nix { };
}
