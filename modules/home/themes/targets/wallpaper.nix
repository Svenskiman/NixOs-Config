{
  lib,
  pkgs,
  config,
  ...
}:

let
  cfg = config.myModules.wallpaper;

  # Command that sets "$FIRST_WALLPAPER" for the chosen backend
  setWallpaper =
    {
      awww = ''
        awww img "$FIRST_WALLPAPER" --transition-type fade
      '';

      # macOS: System Events sets the picture on every display (current Space only).
      # First run asks to let your terminal control System Events.
      macos = ''
        /usr/bin/osascript - "$FIRST_WALLPAPER" <<'EOF'
        on run argv
          tell application "System Events" to tell every desktop to set picture to (item 1 of argv)
        end run
        EOF
      '';
    }
    .${cfg.backend};

  apply-theme-wallpaper = pkgs.writeShellApplication {
    name = "apply-theme-wallpaper";
    runtimeInputs = [
      pkgs.findutils
      pkgs.coreutils
    ];
    text = ''
      THEME=$1

      WALLPAPER_DIR="$HOME/.config/nixconf/assets/wallpapers/$THEME"
      FIRST_WALLPAPER=$(find "$WALLPAPER_DIR" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.gif" \) | sort | head -1)

      if [ -n "$FIRST_WALLPAPER" ]; then
          ${setWallpaper}
      fi
    '';
  };
in

{
  config = lib.mkIf cfg.enable {
    myModules.themes.hooks = [
      {
        name = "apply-theme-wallpaper";
        package = apply-theme-wallpaper;
        priority = 10;
      }
    ];
  };
}
