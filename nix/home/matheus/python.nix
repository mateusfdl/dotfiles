{ pkgs, ... }:
let
  pythonEnv = pkgs.python3.withPackages (
    ps: with ps; [
      pip
      virtualenv
      requests
    ]
  );
in
{
  home.packages = [ pythonEnv ];
}
