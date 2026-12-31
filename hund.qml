import QtQuick
import Quickshell
import Quickshell.Wayland

import "components"

PanelWindow {
    id: root
    implicitWidth: 500

    property bool editorOpen: false
    property bool quitting: false

    function goBack() {
        NotesManager.saveNote(NotesManager.editingNote, noteEditor.text);
        root.editorOpen = false;
        NotesManager.loadNotes();
    }

    function quitApp() {
        if (renamePopup.visible || deleteConfirm.visible) {
            renamePopup.visible = false;
            deleteConfirm.visible = false;
            return;
        }
        if (root.editorOpen) {
            root.goBack();
        } else if (NotesManager.saving) {
            root.quitting = true;
        } else {
            Qt.quit();
        }
    }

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

    WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand
    WlrLayershell.namespace: "hund"

    Keybinds {
        onEscapePressed: root.quitApp()
    }

    color: "transparent"

    Rectangle {
        anchors.fill: parent
        color: Theme.bg_color

        border.width: 2
        border.color: Theme.accent_color

        radius: 24

        NotesList {
            anchors.fill: parent
            visible: !root.editorOpen

            onEditRequested: function(name) {
                NotesManager.readNote(name);
            }
            onDeleteRequested: function(name) {
                deleteConfirm.noteName = name;
                deleteConfirm.visible = true;
            }
            onRenameRequested: function(name) {
                renamePopup.noteName = name;
                renamePopup.visible = true;
            }
        }

        NoteEditor {
            id: noteEditor
            anchors.fill: parent
            visible: root.editorOpen

            onBackRequested: root.goBack()
        }

        DeleteConfirmPopup {
            id: deleteConfirm
        }

        RenamePopup {
            id: renamePopup
        }

        Connections {
            target: NotesManager
            function onNoteLoaded(content) {
                noteEditor.text = content;
                root.editorOpen = true;
                noteEditor.focusEditor();
            }
            function onSaved() {
                if (root.quitting)
                    Qt.quit();
            }
        }
    }
}
