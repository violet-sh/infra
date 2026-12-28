{ config, lib, ... }:
let
  cfg = config.modules.podman;
in
{
  options.modules.podman = with lib; {
    enable = mkEnableOption { description = "Enable Podman"; };
    autoPrune = mkOption {
      type = types.bool;
      description = "Automatically prune unused resources?";
      default = true;
    };
    containers = mkOption {
      type =
        with types;
        attrsOf (submodule {
          options = {
            image = mkOption {
              type = str;
              description = "The image of your container";
            };
            ports = mkOption {
              type = listOf str;
              description = "The ports your container has bound";
              default = [ ];
            };
            volumes = mkOption {
              type = listOf str;
              description = "The volumes your container has bound";
              default = [ ];
            };
            networks = mkOption {
              type = listOf str;
              description = "Networks to attach the container to";
              default = [ ];
            };
            environment = mkOption {
              type = attrsOf str;
              description = "Environment variables to set for this container";
              default = { };
            };
            environmentFiles = mkOption {
              type = listOf path;
              description = "Environment variables to set for this container";
              default = [ ];
            };
            dependsOn = mkOption {
              type = listOf str;
              description = "Containers this container depends on to start";
              default = [ ];
            };
            user = mkOption {
              type = nullOr str;
              default = null;
              description = ''
                Override the username or UID (and optionally groupname or GID) used
                in the container.
              '';
              example = "alice:users";
            };
            extraOptions = mkOption {
              type = with types; listOf str;
              default = [ ];
            };
            podman = mkOption {
              type = submodule {
                options = {
                  user = mkOption {
                    type = str;
                    default = "root";
                  };
                };
              };
              default = { };
            };
          };
        });
      description = "Container configurations";
      default = { };
    };
  };

  config = lib.mkIf cfg.enable {
    virtualisation = {
      containers = {
        enable = true;
        registries.settings.unqualified-search-registries = [ "docker.io" ];
      };

      podman = {
        enable = true;
        dockerCompat = true;
        defaultNetwork.settings.dns_enabled = true;

        autoPrune.enable = cfg.autoPrune;
      };

      oci-containers.containers = cfg.containers;
    };

    users.users.violet.extraGroups = [
      "podman"
    ];
  };
}
