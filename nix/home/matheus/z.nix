{ pkgs, ... }:
let
  z = pkgs.fetchFromGitHub {
    owner = "rupa";
    repo = "z";
    rev = "v1.12";
    hash = "sha256-HpZBhYgaLnF3SNhsx26U0uoXEOkgmw67q6oG1QbHX4E=";
  };
in
{
  home.file."z/z.sh".source = "${z}/z.sh";
}
