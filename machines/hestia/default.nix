{ config, pkgs, ... }:
{
  # Module imports
  imports = [
    ./hardware-configuration.nix

    ../../presets/nixos/server.nix
  ];

  boot = {
    loader.grub = {
      enable = true;
      efiSupport = true;
      efiInstallAsRemovable = true;
      mirroredBoots = [
        {
          devices = [ "nodev" ];
          path = "/boot";
        }
      ];
    };
  };

  age.secrets = {
    hestia_wg0_key.file = ../../secrets/hestia_wg0_key.age;
  };

  networking = {
    hostName = "hestia";
    hostId = "a3109fe5";
    useNetworkd = true;
    useDHCP = true;
    dhcpcd.enable = true;
  };

  modules = {
    zfs.enable = true;

    wireguard = {
      enable = true;
      ips = [
        "10.8.0.5/16"
        "fd47:4161:82f9::5/64"
      ];
      privateKeyFile = config.age.secrets.hestia_wg0_key.path;
    };

    pelican-wings = {
      enable = true;
      hostname = "wings.violet.sh";
      port = 2000;
      panelHost = "panel.violet.sh";
    };
  };

  # ======================== DO NOT CHANGE THIS ========================
  system.stateVersion = "26.11";
  # ======================== DO NOT CHANGE THIS ========================
}
