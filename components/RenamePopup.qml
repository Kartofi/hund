import QtQuick
import QtQuick.Controls
import ".."

Rectangle {
    id: root

    property string noteName: ""

    anchors.fill: parent
    z: 100
    visible: false
    radius: 24
    color: Theme.bg_color

    onVisibleChanged: if (visible) {
        renameInput.text = root.noteName;
        renameInput.forceActiveFocus();
    }

    function confirm() {
        const name = renameInput.text.trim();
        if (name && name !== root.noteName)
            NotesManager.renameNote(root.noteName, name);
        visible = false;
    }

    Rectangle {
        anchors.centerIn: parent
        width: 380
        height: 210
        radius: 12
        color: Theme.bg_color
        border.color: Theme.accent_color
        border.width: 2

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 20

            text: "Rename note"
            color: Theme.font_color
            font.pixelSize: 20
            font.family: "DepartureMono Nerd Font Mono"
        }

        TextField {
            id: renameInput
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 62
            width: parent.width - 50
            height: 42
            selectByMouse: true
            color: Theme.font_color
            font.pixelSize: 18
            font.family: "DepartureMono Nerd Font Mono"
            background: Rectangle {
                color: Theme.bg2_color
                radius: 6
            }
            onAccepted: root.confirm()
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 20
            spacing: 20

            FancyButton {
                width: 110
                height: 48
                text: "Cancel"
                font.pixelSize: 18
                onClicked: root.visible = false
            }

            FancyButton {
                width: 110
                height: 48
                text: "Rename"
                font.pixelSize: 18
                onClicked: root.confirm()
            }
        }
    }
}
