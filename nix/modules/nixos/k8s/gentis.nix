{ pkgs, ... }:
let
  nonroot = "65532:65532";

  image =
    {
      name,
      package,
      entrypoint,
    }:
    pkgs.dockerTools.buildLayeredImage {
      inherit name;
      tag = package.shortRev;
      contents = [ pkgs.cacert ];
      config = {
        Entrypoint = [ "${package}/bin/${entrypoint}" ];
        User = nonroot;
        Env = [ "SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt" ];
      };
    };
in
{
  services.k3s.images = [
    (image {
      name = "gentis";
      package = pkgs.gentis;
      entrypoint = "gentis";
    })
    (image {
      name = "gentis-connector";
      package = pkgs.gentis-connector;
      entrypoint = "connector";
    })
  ];
}
