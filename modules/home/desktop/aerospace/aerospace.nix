{ lib, config, ... }:
{
  imports = [
    ./options.nix
  ];

  options = {
    myModules.aerospace.enable = lib.mkEnableOption "Enable AeroSpace";
  };

  config = lib.mkIf config.myModules.aerospace.enable {
    programs.aerospace = {
      enable = true;

      # Start at login, restart on crash, reload config on rebuild
      launchd.enable = true;

      settings = lib.mkMerge [
        { config-version = 2; }
        (import ./looknfeel.nix)
        (import ./bindings.nix { inherit lib; })
        (import ./windowrules.nix { inherit lib; })
        (import ./workspaces.nix { inherit lib config; })
      ];
    };
  };
}
