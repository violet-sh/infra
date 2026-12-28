{ config, lib, ... }:
let
  cfg = config.modules.pelican-wings;
in
{
  options.modules.pelican-wings = with lib; {
    enable = mkEnableOption { description = "Enable Pelican Wings"; };
    hostname = mkOption { type = types.str; };
    port = mkOption { type = types.port; };
    panelHost = mkOption { type = types.str; };
  };

  config = lib.mkIf cfg.enable {
    modules.podman.enable = true;

    systemd.sockets.podman.socketConfig.Symlinks = [ "/var/run/docker.sock" ];

    services.pelican-wings = {
      enable = true;
      apiPort = cfg.port;
      domain = "https://" + cfg.hostname;
      containerBackend = "podman";
      configuration.remote = "https://" + cfg.panelHost;
      secretConfigurationFile = config.age.secrets.wings_secret.path;
    };

    age.secrets = {
      wings_secret.file = ../../../secrets/wings_secret.age;
    };
  };
}
