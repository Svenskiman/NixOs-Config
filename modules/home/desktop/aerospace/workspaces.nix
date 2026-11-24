{ lib, config }:

let
  workspaceMonitors = config.myModules.aerospace.workspaceMonitors;
in

{
  # Workspaces that always exist
  persistent-workspaces = map toString (lib.range 0 9);

  # Start on workspace 2
  after-startup-command = [ "workspace 2" ];
}
// lib.optionalAttrs (workspaceMonitors != [ ]) {
  workspace-to-monitor-force-assignment = lib.listToAttrs (
    map (w: lib.nameValuePair (toString w.id) w.monitor) workspaceMonitors
  );
}
