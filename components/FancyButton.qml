import QtQuick
import QtQuick.Controls

import ".."

Button {
    id: root

    text: "+"

    font.pixelSize: 40
    font.family: "DepartureMono Nerd Font Mono"

    padding: 0
    width: 50
    height: 50

    property bool isInverted: root.hovered && !root.down

    contentItem: Text {
        text: root.text
        font: root.font
        color: root.isInverted ? Theme.bg_color : Theme.accent_color
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    background: Rectangle {
        color: root.isInverted ? Theme.accent_color : Theme.bg_color
        radius: 8
        border.width: 2
        border.color: root.isInverted ? Theme.bg_color : Theme.accent_color
    }
}
