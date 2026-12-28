{ config, lib, ... }:
let
  cfg = config.modules.vencloud;
in
{
  options.modules.vencloud = with lib; {
    enable = mkEnableOption { description = "Enable Vencloud"; };
    hostname = mkOption { type = types.str; };
    port = mkOption { type = types.port; };
  };

  config = lib.mkIf cfg.enable {
    modules.podman = {
      enable = true;
      containers = {
        vencloud = {
          podman.user = "vencloud";
          image = "ghcr.io/vencord/vencloud";
          dependsOn = [ "vencloud_redis" ];
          networks = [ "container:vencloud_redis" ];
          environment = {
            PORT = "8080";
            ROOT_REDIRECT = "https://violet.sh";
            DISCORD_REDIRECT_URI = "https://vencloud.violet.sh/v1/oauth/callback";
            ALLOWED_USERS = "381255136284246029";
            SIZE_LIMIT = "33554432";
            PROMETHEUS = "true";
          };
          environmentFiles = [ config.age.secrets.vencloud_env.path ];
        };

        vencloud_redis = {
          podman.user = "vencloud";
          image = "redis:alpine";
          volumes = [ "vencloud_redis:/data" ];
          ports = [ "127.0.0.1:${toString cfg.port}:8080" ];
        };
      };
    };

    modules.caddy.services.vencloud = {
      hostname = cfg.hostname;
      port = cfg.port;
    };

    users.users.vencloud = {
      group = "vencloud";
      isSystemUser = true;
      linger = true;
      home = "/var/lib/vencloud";
      createHome = true;
      autoSubUidGidRange = true;
    };

    users.groups.vencloud = { };

    age.secrets = {
      vencloud_env = {
        file = ../../secrets/vencloud_env.age;
        owner = "vencloud";
        group = "vencloud";
      };
    };
  };
}
