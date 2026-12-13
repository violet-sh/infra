{ config, ... }:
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

  # age.secrets = {
  #   hestia_wg0_key.file = ../../secrets/hestia_wg0_key.age;
  # };

  networking = {
    hostName = "hestia";
    hostId = "deadbeef"; # will change
    useNetworkd = true;
    interfaces.enp1s0 = {
      ipv4.addresses = [
        {
          address = "10.42.0.2";
          prefixLength = 24;
        }
      ];
    };

    defaultGateway = {
      address = "10.42.0.1";
      interface = "enp4s0";
    };
  };

  modules = {
    zfs.enable = true;

    # wireguard = {
    #   enable = true;
    #   ips = [
    #     "10.8.0.5/16"
    #     "fd47:4161:82f9::5/64"
    #   ];
    #   privateKeyFile = config.age.secrets.hestia_wg0_key.path;
    # };
  };

  # ======================== DO NOT CHANGE THIS ========================
  system.stateVersion = "26.11";
  # ======================== DO NOT CHANGE THIS ========================
}
