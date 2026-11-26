{
  lib,
  pkgs,
  config,
  ...
}:

let
  isDarwin = pkgs.stdenv.isDarwin;
in
{
  options = {
    myModules.alacritty.enable = lib.mkEnableOption "Alacritty terminal config";
  };

  config = lib.mkIf config.myModules.alacritty.enable {

    programs.alacritty = {
      enable = true;
      package = lib.mkIf isDarwin (lib.mkForce null); # Darwin: use Homebrew cask, not Nix package
      settings = {
        general.import = [
          "${config.home.homeDirectory}/.config/alacritty/colors.toml"
        ];

        window = {
          padding = {
            x = 16;
            y = 8;
          };
          decorations = if isDarwin then "full" else "none";
        };

        font = {
          normal = {
            family = "JetBrainsMono Nerd Font";
            style = "Regular";
          };
        };
      };
    };
  };
}
