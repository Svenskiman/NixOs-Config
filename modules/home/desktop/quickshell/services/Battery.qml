pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    // Percentage, 0-100
    property int capacity: 0
    property bool charging: false

    readonly property string glyph: {
        if (root.charging) {
            if (root.capacity > 66)
                return "󱊦";
            if (root.capacity > 33)
                return "󱊥";
            return "󱊤";
        }

        if (root.capacity > 66)
            return "󱊣";
        if (root.capacity > 33)
            return "󱊢";
        return "󱊡";
    }

    // Polling only runs while the widget is enabled
    property bool monitoring: false

    Timer {
        interval: 30000
        repeat: true
        triggeredOnStart: true

        running: root.monitoring

        onTriggered: if (!query.running)
            query.running = true
    }

    Process {
        id: query

        command: [
            "sh",
            "-c",
            `
                bat_path=""
                for bat in /sys/class/power_supply/BAT*; do
                    [ -d "$bat" ] && bat_path="$bat" && break
                done

                if [ -z "$bat_path" ]; then
                    echo '{"capacity": 0, "charging": false}'
                    exit 0
                fi

                capacity=$(cat "$bat_path/capacity")
                status=$(cat "$bat_path/status")

                if [ "$status" = "Charging" ]; then
                    charging=true
                else
                    charging=false
                fi

                printf '{"capacity": %s, "charging": %s}\\n' "$capacity" "$charging"
            `
        ]

        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    const battery = JSON.parse(text);
                    root.capacity = battery.capacity ?? 0;
                    root.charging = battery.charging === true;
                } catch (e) {
                    root.capacity = 0;
                    root.charging = false;
                }
            }
        }
    }

    reloadableId: "battery"
}
