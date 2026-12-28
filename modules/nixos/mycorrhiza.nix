{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.modules.mycorrhiza;
in
{
  options.modules.mycorrhiza = with lib; {
    enable = mkEnableOption { description = "Enable Mycorrhiza Wiki"; };
    hostname = mkOption { type = types.str; };
    port = mkOption { type = types.port; };
    stateDir = mkOption {
      type = types.str;
      default = "/var/lib/mycorrhiza";
    };
  };

  config = lib.mkIf cfg.enable {
    systemd.services.mycorrhiza = {
      description = "Mycorrhiza - filesystem and git-based wiki engine";
      after = [ "network.target" ];
      wantedBy = [ "multi-user.target" ];
      path = [ pkgs.git ];

      # TODO: systemd unit hardening
      serviceConfig = {
        Type = "simple";
        User = "mycorrhiza";
        Group = "mycorrhiza";
        StateDirectory = "mycorrhiza";
        WorkingDirectory = cfg.stateDir;
        ExecStart = "${pkgs.mycorrhiza}/bin/mycorrhiza ${cfg.stateDir}";
        Restart = "on-failure";
      };
    };

    users = {
      users.mycorrhiza = {
        home = cfg.stateDir;
        useDefaultShell = true;
        group = "mycorrhiza";
        isSystemUser = true;
      };
      groups.mycorrhiza = { };
    };

    modules.caddy.services.mycorrhiza = {
      hostname = cfg.hostname;
      port = cfg.port;
    };
  };
}
