import QtQuick
import ".."

Rectangle {
    id: root

    property string noteName: ""

    anchors.fill: parent
    z: 100
    visible: false
    radius: 24
    color: Theme.bg_color

    Rectangle {
        anchors.centerIn: parent
        width: 380
        height: 180
        radius: 12
        color: Theme.bg_color
        border.color: Theme.accent_color
        border.width: 2

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 24

            width: parent.width - 40

            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideMiddle

            text: "Delete \"" + root.noteName + "\"?"

            color: Theme.font_color

            font.pixelSize: 20
            font.family: "DepartureMono Nerd Font Mono"
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 24
            spacing: 20

            FancyButton {
                width: 120
                height: 48
                text: "Cancel"
                font.pixelSize: 20
                onClicked: root.visible = false
            }

            FancyButton {
                width: 120
                height: 48
                text: "Delete"
                font.pixelSize: 20
                onClicked: {
                    NotesManager.deleteNote(root.noteName);
                    root.visible = false;
                }
            }
        }
    }
}
