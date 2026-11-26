{
  lib,
  config,
  pkgs,
  ...
}:

let
  makeKiroJSON =
    theme:
    builtins.toJSON {
      name = theme.vscode.name;
      extension = theme.vscode.extension;
      settings = theme.vscode.settings;
    };

  themeFiles = lib.listToAttrs (
    lib.concatMap (
      theme:
      lib.optional (theme.vscode != null) {
        name = "themes/${theme.name}/kiro.json";
        value.text = makeKiroJSON theme;
      }
    ) config.myModules.themes.definitions
  );

  apply-theme-kiro = pkgs.writeShellApplication {
    name = "apply-theme-kiro";
    runtimeInputs = [
      pkgs.jq
      pkgs.coreutils
      pkgs.gnugrep
    ];
    text = ''
      THEME_DIR=$2
      KIRO_JSON="$THEME_DIR/kiro.json"
      SETTINGS="$HOME/Library/Application Support/Kiro/User/settings.json"

      KIRO=/opt/homebrew/bin/kiro

      # Theme has no mapping, or Kiro has never been opened
      if [ ! -f "$KIRO_JSON" ] || [ ! -f "$SETTINGS" ]; then
          exit 0
      fi

      THEME_NAME=$(jq -r '.name' "$KIRO_JSON")
      EXTENSION=$(jq -r '.extension' "$KIRO_JSON")
      EXTRA=$(jq '.settings' "$KIRO_JSON")

      if [ -x "$KIRO" ] && ! "$KIRO" --list-extensions 2>/dev/null | grep -qix "$EXTENSION"; then
          "$KIRO" --install-extension "$EXTENSION" >/dev/null 2>&1 || echo "kiro: could not install $EXTENSION"
      fi

      # jq can't parse JSONC, so leave the file untouched on failure
      TMP=$(mktemp)
      if jq --arg theme "$THEME_NAME" --argjson extra "$EXTRA" \
          '. + {"workbench.colorTheme": $theme} + $extra' "$SETTINGS" > "$TMP" 2>/dev/null; then
          cat "$TMP" > "$SETTINGS"
      else
          echo "kiro: settings.json isn't plain JSON (comments or trailing commas?), skipped"
      fi
      rm -f "$TMP"
    '';
  };
in

{
  config = {
    xdg.configFile = themeFiles;

    myModules.themes.hooks = [
      {
        name = "apply-theme-kiro";
        package = apply-theme-kiro;
      }
    ];
  };
}
