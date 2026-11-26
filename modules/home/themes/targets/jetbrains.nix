{
  lib,
  config,
  pkgs,
  ...
}:

# Applies on next IDE start. Theme plugins must be installed in each IDE.

let
  makeLafXML = theme: ''
    <application>
      <component name="LafManager">
        <laf themeId="${theme.jetbrains.themeId}" />
      </component>
    </application>
  '';

  makeSchemeXML = theme: ''
    <application>
      <component name="EditorColorsManagerImpl">
        <global_color_scheme name="${theme.jetbrains.scheme}" />
      </component>
    </application>
  '';

  themeFiles = lib.listToAttrs (
    lib.concatMap (
      theme:
      lib.optionals (theme.jetbrains != null) [
        {
          name = "themes/${theme.name}/jetbrains/laf.xml";
          value.text = makeLafXML theme;
        }
        {
          name = "themes/${theme.name}/jetbrains/colors.scheme.xml";
          value.text = makeSchemeXML theme;
        }
      ]
    ) config.myModules.themes.definitions
  );

  apply-theme-jetbrains = pkgs.writeShellApplication {
    name = "apply-theme-jetbrains";
    runtimeInputs = [ pkgs.coreutils ];
    text = ''
      SRC="$2/jetbrains"
      JB_DIR="$HOME/Library/Application Support/JetBrains"

      if [ ! -d "$SRC" ] || [ ! -d "$JB_DIR" ]; then
          exit 0
      fi

      # Every IDE/version folder with an options/ dir (skips Toolbox)
      for OPTIONS in "$JB_DIR"/*/options; do
          [ -d "$OPTIONS" ] || continue
          cat "$SRC/laf.xml" > "$OPTIONS/laf.xml"
          cat "$SRC/colors.scheme.xml" > "$OPTIONS/colors.scheme.xml"
          echo "jetbrains: $(basename "$(dirname "$OPTIONS")")"
      done
    '';
  };
in

{
  config = {
    xdg.configFile = themeFiles;

    myModules.themes.hooks = [
      {
        name = "apply-theme-jetbrains";
        package = apply-theme-jetbrains;
      }
    ];
  };
}
