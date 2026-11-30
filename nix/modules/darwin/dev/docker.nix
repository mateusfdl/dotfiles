{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    colima
    docker
  ];

  launchd.user.agents.colima.serviceConfig = {
    ProgramArguments = [
      "${pkgs.colima}/bin/colima"
      "start"
      "--foreground"
    ];
    RunAtLoad = true;
    KeepAlive = true;
    StandardOutPath = "/tmp/colima.log";
    StandardErrorPath = "/tmp/colima.log";
  };
}
