{ pkgs, ... }:
let
  fhsArgs = {
    targetPkgs =
      pkgs: with pkgs; [
        alsa-lib
        at-spi2-atk
        atk
        cairo
        cups
        dbus
        expat
        fontconfig
        freetype
        gdk-pixbuf
        glib
        gtk3
        icu
        krb5
        libdrm
        libgbm
        libGL
        libglvnd
        libpulseaudio
        libuuid
        libx11
        libxcb
        libxcomposite
        libxcursor
        libxdamage
        libxext
        libxfixes
        libxi
        libxinerama
        libxkbcommon
        libxrandr
        libxrender
        libxscrnsaver
        libxshmfence
        libxtst
        nspr
        nss
        openssl
        pango
        udev
        vulkan-loader
        wayland
        xdg-user-dirs
        xdg-utils
        zlib
      ];

    profile = ''
      export UE_ROOT="$HOME/UnrealEngine"
      export SDL_VIDEODRIVER=x11
      unset WAYLAND_DISPLAY
    '';
  };

  unrealEditor = pkgs.buildFHSEnv (
    fhsArgs
    // {
      name = "unreal-editor";
      runScript = pkgs.writeShellScript "unreal-editor" ''
        exec "$UE_ROOT/Engine/Binaries/Linux/UnrealEditor" "$@"
      '';
    }
  );

  unrealShell = pkgs.buildFHSEnv (
    fhsArgs
    // {
      name = "unreal-shell";
      runScript = "${pkgs.zsh}/bin/zsh";
    }
  );

  desktopItem = pkgs.makeDesktopItem {
    name = "unreal-editor";
    desktopName = "Unreal Editor";
    genericName = "Game Engine";
    exec = "unreal-editor %f";
    categories = [
      "Development"
      "IDE"
    ];
    startupWMClass = "UnrealEditor";
  };
in
{
  environment.systemPackages = [
    unrealEditor
    unrealShell
    desktopItem
  ];
}
