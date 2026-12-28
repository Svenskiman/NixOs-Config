{ ... }:

{
  imports = [
    ./../../modules/system/hardware/hyperion-mount.nix
  ];

  fileSystems = {
    "/mnt/2tb-ssd" = {
      device = "/dev/disk/by-uuid/2cc3d919-7a9a-4891-acd7-f7587cde6230";
      fsType = "ext4";
      options = [
        "defaults"
        "noatime"
        "nofail"
      ];
    };

    "/mnt/games" = {
      device = "/dev/disk/by-uuid/ed67dd4a-9c51-49b2-bcf2-f8ccbc658fb8";
      fsType = "ext4";
      options = [
        "defaults"
        "noatime"
      ];
    };
  };
}
