import QtQuick
import qs.services

Text {
    id: root

    Binding {
        target: Battery
        property: "monitoring"
        value: Settings.batteryEnabled
    }

    text: `${Battery.capacity}% ${Battery.glyph}`

    color: {
        if (Battery.capacity <= 20)
            return Theme.colors.color1;
        if (Battery.capacity <= 49)
            return Theme.colors.color3;
        return Theme.colors.color2;
    }

    font.family: "JetBrainsMono Nerd Font"
    font.pixelSize: 16
}
