{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./../../modules/system/default.nix
    ./../../modules/system/secrets.nix
    ./sops.nix
  ];

  networking.hostName = "hyperion";
  programs.zsh.enable = true;
  time.timeZone = "Europe/London";

  boot.loader = {
    grub = {
      enable = true;
      efiSupport = true;
      efiInstallAsRemovable = true;
      device = "nodev";
    };
    efi.canTouchEfiVariables = false;
  };

  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  myModules = {
    networking.enable = true;
    tailscale.enable = true;
    docker.enable = true;
    secrets.enable = true;

    nixGc = {
      enable = true;
      keepGenerations = 3;
      schedule = "Mon 03:15";
    };

    # Dockerized servers
    servers = {
      games = {
        minecraft = {
          friends.enable = true;
          fahare.enable = true;
        };
        valheim.enable = true;
        palworld.enable = true;
        cli.enable = true;
      };
    };
  };

  system.stateVersion = "26.05";
}
