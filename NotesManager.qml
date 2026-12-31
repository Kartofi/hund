pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property alias cardModel: cardModel
    property string editingNote: ""
    property var pendingSave: null
    property string previewHtml: ""
    signal noteLoaded(string content)
    signal saved()

    ListModel {
        id: cardModel
        ListElement {
            name: "OPA"
        }
    }

    function loadNotes() {
        load_notes.running = true;
    }

    function readNote(note) {
        editingNote = note;
        read_note.command = ["python", Quickshell.shellPath("scripts/notes.py"), "1", note];
        read_note.running = true;
    }

    function saveNote(note, content) {
        if (saving) {
            pendingSave = [note, content];
            return;
        }
        saving = true;
        save_note.command = ["python", Quickshell.shellPath("scripts/notes.py"), "3", note, content];
        save_note.running = true;
    }

    function createNote() {
        create_note.running = true;
    }

    function renderMarkdown(content) {
        previewHtml = "";
        render_note.command = ["python", Quickshell.shellPath("scripts/notes.py"), "6", content];
        render_note.running = true;
    }

    function deleteNote(note) {
        delete_note.command = ["python", Quickshell.shellPath("scripts/notes.py"), "4", note];
        delete_note.running = true;
    }

    function renameNote(note, newName) {
        rename_note.command = ["python", Quickshell.shellPath("scripts/notes.py"), "5", note, newName];
        rename_note.running = true;
    }

    Process {
        id: read_note
        stdout: StdioCollector {
            waitForEnd: true
            onStreamFinished: root.noteLoaded(text)
        }
    }

    Process {
        id: save_note
        onRunningChanged: {
            if (running) return;
            root.saving = false;
            if (root.pendingSave) {
                const save = root.pendingSave;
                root.pendingSave = null;
                root.saveNote(save[0], save[1]);
            } else {
                root.saved();
            }
        }
    }

    property bool saving: false

    Process {
        id: render_note
        stdout: StdioCollector {
            waitForEnd: true
            onStreamFinished: root.previewHtml = text
        }
    }

    Process {
        id: create_note
        command: ["python", Quickshell.shellPath("scripts/notes.py"), "2"]
        stdout: StdioCollector {
            waitForEnd: true
            onStreamFinished: {
                const name = text.trim();
                root.loadNotes();
                root.readNote(name);
            }
        }
    }

    Process {
        id: delete_note
        onRunningChanged: if (!running) root.loadNotes()
    }

    Process {
        id: rename_note
        onRunningChanged: if (!running) root.loadNotes()
    }

    Process {
        id: load_notes
        command: ["python", Quickshell.shellPath("scripts/notes.py"), "0"]
        running: true

        stdout: StdioCollector {
            waitForEnd: true
            onStreamFinished: {
                cardModel.clear();
                const notes_json = JSON.parse(text);

                for (const note of notes_json) {
                    cardModel.append({
                        name: note
                    });
                }

                console.log("Loaded " + notes_json.length + " Notes!");
            }
        }
    }
}
