{
  config,
  inputs,
  lib,
  ...
}:
let
  cfg = config.modules.pelican-panel;
in
{
  options.modules.pelican-panel = with lib; {
    enable = mkEnableOption { description = "Enable Pelican Panel"; };
    hostname = mkOption { type = types.str; };
    port = mkOption { type = types.port; };
  };

  config = lib.mkIf cfg.enable {
    containers.pelican-panel = {
      autoStart = true;
      specialArgs = { inherit inputs; };
      bindMounts = {
        "/etc/ssh/ssh_host_ed25519_key".isReadOnly = true;
      };

      config = { config, inputs, ... }: {
        imports = [
          inputs.ragenix.nixosModules.default
        ];

        age.identityPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];

        services.pelican-panel = {
          enable = true;
          port = cfg.port;
          domain = "https://" + cfg.hostname;
          caddy.domain = ":${toString cfg.port}";
          database.type = "pgsql";
          secretEnvironmentFile = config.age.secrets.pelican_key.path;
        };

        services.caddy.globalConfig = ''
          servers {
            trusted_proxies static private_ranges
            trusted_proxies_strict
          }
        '';

        age.secrets = {
          pelican_key.file = ../../../secrets/pelican_key.age;
        };

        system.stateVersion = "26.11";
      };
    };

    modules.caddy.services.pelican-panel = {
      hostname = cfg.hostname;
      port = cfg.port;
    };
  };
}
