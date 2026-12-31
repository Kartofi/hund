import QtQuick
import ".."

Item {
    id: root

    signal editRequested(string name)
    signal renameRequested(string name)
    signal deleteRequested(string name)

    FancyButton {
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.topMargin: 25
        anchors.rightMargin: 25

        text: "+"
        onClicked: NotesManager.createNote()
    }

    FancyButton {
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.topMargin: 25
        anchors.leftMargin: 25

        width: 100
        height: 50
        font.pixelSize: 16

        text: "Reload"
        onClicked: {
            console.log("Reloading Notes!");
            NotesManager.loadNotes();
        }
    }

    Column {
        anchors.top: parent.top
        anchors.topMargin: 100
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 10

        Repeater {
            model: NotesManager.cardModel

            delegate: Rectangle {
                width: 450
                height: 48
                radius: 6
                color: Theme.bg2_color
                border.color: Theme.accent_color
                border.width: 1

                Text {
                    width: parent.width - 175

                    anchors.left: parent.left
                    anchors.leftMargin: 10
                    anchors.verticalCenter: parent.verticalCenter

                    elide: Text.ElideMiddle

                    color: Theme.font_color
                    font.pixelSize: 20
                    font.family: "DepartureMono Nerd Font Mono"

                    text: model.name
                }

                FancyButton {
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.topMargin: 5
                    anchors.rightMargin: 105

                    width: 65
                    height: 40

                    text: "Rename"
                    font.pixelSize: 14
                    onClicked: root.renameRequested(model.name)
                }

                FancyButton {
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.topMargin: 5
                    anchors.rightMargin: 60

                    width: 40
                    height: 40

                    text: "✏️"
                    font.pixelSize: 25
                    onClicked: root.editRequested(model.name)
                }

                FancyButton {
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.topMargin: 5
                    anchors.rightMargin: 5

                    width: 50
                    height: 40

                    text: "🗑️"
                    font.pixelSize: 25
                    onClicked: root.deleteRequested(model.name)
                }
            }
        }
    }
}
