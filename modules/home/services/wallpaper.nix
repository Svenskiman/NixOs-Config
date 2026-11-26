{
  lib,
  pkgs,
  config,
  ...
}:

let
  cfg = config.myModules.wallpaper;
in

{
  options = {
    myModules.wallpaper = {
      enable = lib.mkEnableOption "Wallpaper switching with the theme";

      backend = lib.mkOption {
        type = lib.types.enum [
          "awww"
          "macos"
        ];
        default = if pkgs.stdenv.isDarwin then "macos" else "awww";
        defaultText = lib.literalExpression ''if pkgs.stdenv.isDarwin then "macos" else "awww"'';
        description = ''
          How the wallpaper is set.
          awww: Wayland daemon (Linux).
          macos: osascript via System Events (Darwin).
        '';
      };
    };
  };

  config = lib.mkIf (cfg.enable && cfg.backend == "awww") {
    services.awww.enable = true;
  };
}
