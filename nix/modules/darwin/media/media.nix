{ pkgs, lib, ... }:
let
  codecs = with pkgs; [
    lame
    libass
    libogg
    libopus
    libtheora
    libvorbis
    libvpx
    svt-av1
    x264
    x265
  ];
in
{
  environment.systemPackages =
    with pkgs;
    [
      exiftool
      yt-dlp
    ]
    ++ map lib.getBin codecs
    ++ map lib.getDev codecs
    ++ map lib.getLib codecs;
}
