{ lib, ... }:
{
  options.myModules.aerospace = {

    workspaceMonitors = lib.mkOption {
      type = lib.types.listOf (
        lib.types.submodule {
          options = {
            id = lib.mkOption { type = lib.types.int; };
            monitor = lib.mkOption {
              type = lib.types.str;
              description = "main, secondary, built-in, or a monitor name pattern";
            };
          };
        }
      );
      default = [ ];
      description = "Pins a workspace ID to always open on a specific monitor";
    };

  };
}
