{ pkgs, username, ... }:
{
  users.users.${username}.packages = [ pkgs.discord ];
}
