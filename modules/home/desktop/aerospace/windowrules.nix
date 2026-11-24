# Window Rules --
# Find an app's ID with `aerospace list-apps`.
{ lib }:

let
  rules = [
    {
      "if".app-id = "com.brave.Browser";
      run = "move-node-to-workspace 1";
    }
    {
      "if".app-id = "com.microsoft.teams2";
      run = "move-node-to-workspace 0";
    }
    {
      "if".app-id = "com.microsoft.Outlook";
      run = "move-node-to-workspace 0";
    }
  ];
in

lib.optionalAttrs (rules != [ ]) {
  on-window-detected = rules;
}
