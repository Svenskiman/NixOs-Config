{ pkgs, config, ... }:

{
  imports = [
    ../../modules/home/config/zsh.nix
    ../../modules/home/apps/btop.nix
    ../../modules/home/apps/alacritty.nix
    ../../modules/home/dev/neovim/neovim.nix
    ../../modules/home/dev/opencode
    ../../modules/home/dev/tmux.nix
    ../../modules/home/desktop/aerospace/aerospace.nix
    ../../modules/home/services/wallpaper.nix
    ../../modules/home/themes/darwin.nix
  ];

  home = {
    username = "benmiller";
    homeDirectory = "/Users/benmiller";
    stateVersion = "24.11";
  };

  myModules = {
    zsh.enable = true;
    btop.enable = true;
    alacritty.enable = true;
    aerospace.enable = true;
    wallpaper.enable = true;
    # Theme switching: only Nord and Gruvbox on Oryx for now
    themes.definitions = [
      (import ../../modules/home/themes/definitions/nord.nix)
      (import ../../modules/home/themes/definitions/gruvbox.nix)
    ];
    neovim.enable = true;
    tmux = {
      enable = true;
      privateScripts.enable = true;
    };
    # opencode = {
    #   enable = true;
    #   # Create acp.json
    #   jetbrains.enable = true;
    # };
  };

  # Alacritty font size
  programs.alacritty.settings.font.size = 16;

  # CLI packages
  home.packages = with pkgs; [
    wget
    git
    fastfetch
    eza
    lazydocker
    pyenv
    postgresql
    nodejs_24
    uv
  ];

  home.file.".npmrc".text = ''prefix=${config.home.homeDirectory}/.npm-global'';
  home.sessionPath = [ "$HOME/.npm-global/bin" "$HOME/.local/bin" ];

  # pyenv init (work requirement)
  programs.zsh.initExtra = ''
    export PYENV_ROOT="$HOME/.pyenv"
    [[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
    eval "$(pyenv init -)"
  '';
}
