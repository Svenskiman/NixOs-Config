{ config, lib, pkgs, ... }:

{
  options.myModules.nixGc = {
    enable = lib.mkEnableOption "Nix garbage collection keeping recent system generations";
    keepGenerations = lib.mkOption {
      type = lib.types.int;
      default = 3;
      description = "Number of NixOS system generations to keep";
    };
    schedule = lib.mkOption {
      type = lib.types.str;
      default = "Mon 03:15";
      description = "systemd OnCalendar schedule for weekly garbage collection";
    };
  };

  config = lib.mkMerge [
    {
      nixpkgs.config = {
        allowUnfree = true;
      };

      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];
    }

    (lib.mkIf config.myModules.nixGc.enable {
      systemd.services.nix-gc-keep = {
        description = "Delete old NixOS system generations and collect garbage";
        serviceConfig.Type = "oneshot";
        script = ''
          ${config.nix.package.out}/bin/nix-env --delete-generations +${toString config.myModules.nixGc.keepGenerations} -p /nix/var/nix/profiles/system
          # nix-collect-garbage honors gcroots, preserving shrike's Home Manager gcroot
          ${config.nix.package.out}/bin/nix-collect-garbage
        '';
      };

      systemd.timers.nix-gc-keep = {
        description = "Weekly Nix garbage collection keeping recent generations";
        timerConfig = {
          OnCalendar = config.myModules.nixGc.schedule;
          Persistent = true;
        };
        wantedBy = [ "timers.target" ];
      };
    })
  ];
}
