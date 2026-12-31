import QtQuick
import Quickshell
import Quickshell.Wayland
import QtQuick.Controls
import Quickshell.Io

import "components"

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
            FancyButton {
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.topMargin: 25
                anchors.rightMargin: 25

                text: "+"
                onClicked: {
                    console.log("clicked");
                    cardModel.append({
                        label: "Item " + (cardModel.count + 1)
                    });
                }
            }

            ListModel {
                id: cardModel
                ListElement {
                    path: "Item 1"
                }
            }
            Column {
                anchors.top: parent.top
                anchors.topMargin: 80
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 10

                Repeater {
                    model: cardModel

                    delegate: FancyButton {
                        width: 200
                        text: model.label

                                               onClicked: {
                            NotesManager.loadNotes() 
                            cardModel.setProperty(index, "label", "Edited " + (index + 1));
                        }
                    }
                }
            }
        }
    }
}
