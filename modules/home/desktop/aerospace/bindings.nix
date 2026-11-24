
# Commands: https://nikitabobko.github.io/AeroSpace/commands

{ lib }:

let
  workspaces = map toString (lib.range 0 9);

  # Workspaces
  workspaceBinds = lib.listToAttrs (
    lib.concatMap (i: [
      (lib.nameValuePair "alt-cmd-${i}" "workspace ${i}")
      (lib.nameValuePair "alt-shift-${i}" "move-node-to-workspace ${i}")
    ]) workspaces
  );
in

{
  mode.main.binding = workspaceBinds // {

    # Apps
    alt-cmd-q = "exec-and-forget open -na Alacritty";
    alt-cmd-b = "exec-and-forget open -na 'Brave Browser' --args --new-window";

    # Window management
    alt-cmd-w = "close";
    alt-cmd-f = "fullscreen";
    alt-cmd-t = "layout floating tiling";
    alt-cmd-ctrl-left = "move left";
    alt-cmd-ctrl-right = "move right";
    alt-cmd-ctrl-up = "move up";
    alt-cmd-ctrl-down = "move down";

    # Groups (accordion layout)
    alt-cmd-g = "layout accordion tiles";
    alt-cmd-left = "focus left";
    alt-cmd-right = "focus right";
  };
}
