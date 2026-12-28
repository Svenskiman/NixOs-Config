pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    readonly property string settingsPath: `${Quickshell.env("HOME")}/.config/quickshell/nixshell-settings.json`

    readonly property bool batteryEnabled: {
        try {
            return JSON.parse(settingsFile.text()).batteryEnabled === true;
        } catch (e) {
            return false;
        }
    }

    FileView {
        id: settingsFile

        path: root.settingsPath
        blockLoading: true
        watchChanges: true

        onFileChanged: reload()
    }
}
