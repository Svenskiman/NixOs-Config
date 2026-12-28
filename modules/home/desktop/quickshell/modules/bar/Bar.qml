import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.services
import qs.components
import qs.modules.bar.components

PanelWindow {
    anchors.top: true
    anchors.left: true
    anchors.right: true

    implicitHeight: 40
    color: Theme.colors.background

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 8
        anchors.rightMargin: 8
        spacing: 8

        // Left group
        RowLayout {
            spacing: 8

            Pill {
                Workspaces {}
            }
        }

        Item {
            Layout.fillWidth: true
        }

        Pill {
            Mullvad {}
            Dropbox {}
            Docker {}
            Discord {}
        }

        // Right group
        RowLayout {
            spacing: 8

            Pill {
                Tailscale {}
                Wifi {}
                Bluetooth {}
                Audio {}
            }

            Pill {
                visible: Settings.batteryEnabled
                Battery {}
            }
        }
    }

    // Centre group, anchored to the bar rather than the layout
    Pill {
        anchors.centerIn: parent

        Clock {}
    }
}
