# Window Rules --
# Find an app's ID with `aerospace list-apps`.
#
# Example:
#   {
#     "if".app-id = "com.apple.calculator";
#     run = "layout floating";
#   }

{ lib }:

let
  rules = [ ];
in

lib.optionalAttrs (rules != [ ]) {
  on-window-detected = rules;
}
