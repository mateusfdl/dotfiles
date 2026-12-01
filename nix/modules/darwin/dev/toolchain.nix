{ pkgs, lib, ... }:
let
  libs = with pkgs; [
    boost
    freetype
    glew
    glm
    libpng
    libpq
    libyaml
    pcre2
    protobuf
    SDL2_image
    sdl2-compat
    snappy
  ];

  sw = "/run/current-system/sw";
in
{
  environment.pathsToLink = [
    "/include"
    "/lib"
    "/share/pkgconfig"
  ];

  environment.variables = {
    CPATH = "${sw}/include";
    LIBRARY_PATH = "${sw}/lib";
    PKG_CONFIG_PATH = "${sw}/lib/pkgconfig:${sw}/share/pkgconfig";
  };

  environment.systemPackages = [
    pkgs.pkg-config
  ]
  ++ map lib.getBin libs
  ++ map lib.getDev libs
  ++ map lib.getLib libs;
}
