{ pkgs, ... }:

{
  networking.hostName = "oryx";

  users.users.benmiller = {
    home = "/Users/benmiller";
    shell = pkgs.zsh;
    uid = 502;
  };
  users.knownUsers = [ "benmiller" ];

  programs.zsh.enable = true;

  fonts.packages = with pkgs; [ nerd-fonts.jetbrains-mono ];

  # Darwin modules
  myModules = {
    nix.enable = true;
    macSettings.enable = true;
    homebrew = {
      enable = true;
      brews = [ "ddev/ddev/ddev" "uv" ];
      casks = [
        "alacritty"
        "discord"
        "docker-desktop"
        "jetbrains-toolbox"
        "keepassxc"
        "kiro"
        "spotify"
        "sublime-text"
        "tailscale-app"
        "blankie"
        "obsidian"
      ];
    };
  };

  system.primaryUser = "benmiller";
  nixpkgs.hostPlatform = "aarch64-darwin";
  ids.gids.nixbld = 350;
  system.stateVersion = 4;
}
