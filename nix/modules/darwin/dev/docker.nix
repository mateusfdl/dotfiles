{ lib, pkgs, ... }:
{
  nixpkgs.overlays = [
    (_: prev: {
      gfxstream = prev.gfxstream.overrideAttrs (old: {
        postPatch =
          old.postPatch
          + lib.optionalString (old.version == "0.1.2") ''
            substituteInPlace host/gl/glestranslator/EGL/MacNative.m \
              --replace-fail 'IOSurfaceRef* surface = (IOSurfaceRef*)iosurface;' 'IOSurfaceRef surface = iosurface;'
          '';
      });
    })
  ];

  environment.systemPackages = with pkgs; [
    colima
    docker
  ];
}
