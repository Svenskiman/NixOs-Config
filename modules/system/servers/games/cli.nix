{ lib, config, pkgs, ... }:

let
  cfg = config.myModules.servers.games.cli;

  hyperionGames = pkgs.writeShellScriptBin "hyperion-games" ''
    set -euo pipefail

    usage() {
      echo "Usage: hyperion-games <command> [args]"
      echo "Commands:"
      echo "  list"
      echo "  status <name>"
      echo "  start <name>"
      echo "  stop <name>"
      echo "  logs <name> [journalctl args...]"
      echo "Servers: friends, fahare, valheim, palworld"
    }

    resolve_unit() {
      case "$1" in
        friends) echo "docker-mc-friends.service" ;;
        fahare) echo "docker-mc-fahare.service" ;;
        valheim) echo "docker-valheim.service" ;;
        palworld) echo "docker-palworld-da-bois.service" ;;
        *) return 1 ;;
      esac
    }

    require_name() {
      if [[ $# -ne 1 ]]; then
        usage >&2
        exit 2
      fi
      local name="$1"
      if ! unit="$(resolve_unit "$name")"; then
        echo "Unknown server: $name" >&2
        usage >&2
        exit 2
      fi
    }

    if [[ $# -eq 0 ]]; then
      usage >&2
      exit 2
    fi

    command="$1"
    shift

    case "$command" in
      list)
        for name in friends fahare valheim palworld; do
          unit="$(resolve_unit "$name")"
          if systemctl is-active --quiet "$unit"; then
            echo "$name active"
          else
            echo "$name inactive"
          fi
        done
        ;;
      status)
        require_name "$@"
        systemctl status --no-pager "$unit"
        ;;
      start)
        require_name "$@"
        sudo systemctl start "$unit"
        ;;
      stop)
        require_name "$@"
        sudo systemctl stop "$unit"
        ;;
      logs)
        if [[ $# -lt 1 ]]; then
          usage >&2
          exit 2
        fi
        name="$1"
        shift
        if ! unit="$(resolve_unit "$name")"; then
          echo "Unknown server: $name" >&2
          usage >&2
          exit 2
        fi
        sudo journalctl -u "$unit" -e "$@"
        ;;
      *)
        usage >&2
        exit 2
        ;;
    esac
  '';
in
{
  options.myModules.servers.games.cli.enable =
    lib.mkEnableOption "Hyperion game server CLI";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ hyperionGames ];
  };
}
