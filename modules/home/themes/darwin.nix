# macOS theme switching --
# The Linux default.nix pulls in Wayland-only targets, so Darwin hosts import this instead.

{ lib, config, ... }:

{
  imports = [
    ./schema.nix
    ./theme-switcher.nix
    ./targets/wallpaper.nix
  ];

  config = {
    # nix-theme-set needs ~/.config/themes/<name> to exist.
    # On Linux the app targets create it; here a marker file does, until more targets are added.
    xdg.configFile = lib.listToAttrs (
      map (theme: {
        name = "themes/${theme.name}/name";
        value.text = theme.name;
      }) config.myModules.themes.definitions
    );
  };
}
