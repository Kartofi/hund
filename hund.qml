import QtQuick
import Quickshell
import Quickshell.Wayland

PanelWindow {
    implicitWidth: 500
    implicitHeight: 900

    anchors {
        left: true
    }

    margins {
        left: 16
    }

    WlrLayershell.layer: WlrLayer.Overlay
    exclusionMode: ExclusionMode.Ignore

    WlrLayershell.namespace: "hund"

    color: "transparent"

    Rectangle {
        anchors.fill: parent
        color: "#f0f0f8"
        radius: 12

        Column {
            anchors.centerIn: parent
            spacing: 8

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Hello, World!"
                font.pixelSize: 32
                font.bold: true
                color: "#1a56db"
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Welcome to QML"
                font.pixelSize: 14
                color: "#888888"
            }
        }
    }
}
