# macOS theme switching --

{ lib, config, ... }:

{
  imports = [
    ./schema.nix
    ./theme-switcher.nix
    ./targets/wallpaper.nix
    ./targets/alacritty.nix
    ./targets/btop.nix
    ./targets/kiro.nix
    ./targets/jetbrains.nix
  ];

  config = {
    # Seed colors.toml / current.theme from the active theme if missing
    home.activation.seedThemeFiles = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
      THEME=$(cat "$HOME/.local/state/theme/active-theme" 2>/dev/null || echo "${(builtins.head config.myModules.themes.definitions).name}")
      THEME_DIR="$HOME/.config/themes/$THEME"

      seed() {
        if [ ! -e "$2" ] && [ -f "$1" ]; then
          run mkdir -p "$(dirname "$2")"
          run cp "$1" "$2"
          run chmod 644 "$2"
        fi
      }

      ${lib.optionalString config.myModules.alacritty.enable ''
        seed "$THEME_DIR/alacritty.toml" "$HOME/.config/alacritty/colors.toml"
      ''}
      ${lib.optionalString config.myModules.btop.enable ''
        seed "$THEME_DIR/btop.theme" "$HOME/.config/btop/themes/current.theme"
      ''}
    '';
  };
}
