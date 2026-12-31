import QtQuick
import QtQuick.Controls
import ".."

Item {
    id: root

    property alias text: editor.text
    property bool previewMode: false

    signal backRequested()

    function focusEditor() {
        editor.forceActiveFocus();
    }

    onVisibleChanged: if (!visible)
        previewMode = false

    Item {
        id: editorBar
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: 80

        FancyButton {
            id: backButton
            anchors.left: parent.left
            anchors.leftMargin: 16
            anchors.verticalCenter: parent.verticalCenter

            width: 80
            height: 48
            text: "Back"
            font.pixelSize: 18
            onClicked: root.backRequested()
        }

        Text {
            anchors.left: backButton.right
            anchors.leftMargin: 10
            anchors.right: previewButton.left
            anchors.rightMargin: 10
            anchors.verticalCenter: parent.verticalCenter

            elide: Text.ElideMiddle
            text: NotesManager.editingNote
            color: Theme.font_color
            font.pixelSize: 20
            font.family: "DepartureMono Nerd Font Mono"
        }

        FancyButton {
            id: previewButton
            anchors.right: saveButton.left
            anchors.rightMargin: 10
            anchors.verticalCenter: parent.verticalCenter

            width: 80
            height: 48
            text: root.previewMode ? "Edit" : "Preview"
            font.pixelSize: 16
            onClicked: {
                root.previewMode = !root.previewMode;
                if (root.previewMode)
                    NotesManager.renderMarkdown(editor.text);
            }
        }

        FancyButton {
            id: saveButton
            anchors.right: parent.right
            anchors.rightMargin: 16
            anchors.verticalCenter: parent.verticalCenter

            width: 80
            height: 48
            text: "Save"
            font.pixelSize: 18
            onClicked: NotesManager.saveNote(NotesManager.editingNote, editor.text)
        }
    }

    ScrollView {
        id: editorScroll
        anchors.top: editorBar.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.leftMargin: 16
        anchors.rightMargin: 16
        anchors.bottomMargin: 16
        clip: true
        visible: !root.previewMode

        TextArea {
            id: editor
            width: editorScroll.availableWidth
            wrapMode: TextEdit.WordWrap
            selectByMouse: true
            color: Theme.font_color
            font.pixelSize: 15
            font.family: "DepartureMono Nerd Font Mono"
            background: Rectangle {
                color: "transparent"
            }
        }
    }

    ScrollView {
        id: previewScroll
        anchors.top: editorBar.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.leftMargin: 16
        anchors.rightMargin: 16
        anchors.bottomMargin: 16
        clip: true
        visible: root.previewMode
        contentWidth: availableWidth
        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff

        Text {
            width: previewScroll.availableWidth
            text: NotesManager.previewHtml
            textFormat: Text.RichText
            wrapMode: Text.Wrap
            color: Theme.font_color
            font.pixelSize: 15
            font.family: "DepartureMono Nerd Font Mono"
        }
    }

    Timer {
        interval: 5000
        repeat: true
        running: root.visible
        onTriggered: NotesManager.saveNote(NotesManager.editingNote, editor.text)
    }
}
