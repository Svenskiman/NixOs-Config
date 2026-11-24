{ lib, config }:

let
  workspaceMonitors = config.myModules.aerospace.workspaceMonitors;
in

lib.optionalAttrs (workspaceMonitors != [ ]) {
  workspace-to-monitor-force-assignment = lib.listToAttrs (
    map (w: lib.nameValuePair (toString w.id) w.monitor) workspaceMonitors
  );
}
