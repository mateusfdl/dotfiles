{
  inputs,
  pkgs,
  username,
  ...
}:
let
  rex = inputs.rex.packages.${pkgs.stdenv.hostPlatform.system}.rex;
in
{
  users.users.${username}.linger = true;

  programs.ssh.extraConfig = ''
    Include ${rex}/share/rex/ssh_config.d/50-rex.conf
  '';

  home-manager.users.${username} = {
    imports = [ inputs.rex.homeManagerModules.default ];
    programs.rex.sshGuard = false;
    services.rex.enable = true;
  };
}
