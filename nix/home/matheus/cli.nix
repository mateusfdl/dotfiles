{ lib, pkgs, ... }:
{
  home.packages = with pkgs; [
    eza
    fd
    ffmpeg
    fzf
    gnupg
    ripgrep
    tmux
  ];

  home.sessionVariables = lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
    TMUX_TMPDIR = ''''${XDG_RUNTIME_DIR:-"/run/user/$(id -u)"}'';
  };
}
