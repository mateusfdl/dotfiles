{ pkgs, username, ... }:
let
  obsidianOnItsBundledElectronMajor = pkgs.obsidian.override { electron = pkgs.electron_43; };
in
{
  users.users.${username}.packages = [ obsidianOnItsBundledElectronMajor ];
}
