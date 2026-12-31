import QtQuick
import Quickshell
import Quickshell.Wayland
import QtQuick.Controls

PanelWindow {
    implicitWidth: 500

    anchors {
        left: true
        top: true
        bottom: true
    }

    margins {
        left: 16
        top: 16
        bottom: 16
    }

    WlrLayershell.layer: WlrLayer.Overlay
    exclusionMode: ExclusionMode.Ignore

    WlrLayershell.namespace: "hund"

    color: "transparent"

    Rectangle {
        anchors.fill: parent
        color: Theme.bg_color

        border.width: 2
        border.color: Theme.accent_color

        radius: 24

        Column {
            anchors.fill: parent

            spacing: 8

            Text {
                anchors.horizontalCenter: parent.horizontalCenter

                anchors.top: parent.top
                anchors.topMargin: 30

                text: "Hund 🐕"
                font.pixelSize: 28
                font.bold: true
                font.family: "DepartureMono Nerd Font Mono"
                color: Theme.font_color
            }
            Button {
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.topMargin: 25
                anchors.rightMargin: 25

                text: "+"
                font.pixelSize: 40
                padding: 0

                width: 50
                height: 50

                contentItem: Text {
                    text: parent.text
                    font: parent.font
                    color: parent.down ? Theme.accent_color : parent.hovered ? Theme.bg_color : Theme.accent_color
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }

                background: Rectangle {
                    color: parent.down ? Theme.bg_color : parent.hovered ? Theme.accent_color : Theme.bg_color
                    radius: 8
                    border.width: 2
                    border.color: parent.down ? Theme.accent_color : parent.hovered ? Theme.bg_color : Theme.accent_color
                }
                onClicked: {
                    console.log(123);
                }
            }
        }
    }
}
