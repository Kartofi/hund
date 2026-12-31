pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root
    function loadNotes() {
        load_notes.running = true;
    }

    Process {
        id: load_notes
        command: ["python", Quickshell.shellPath("scripts/notes.py"), "0"]
        running: true

        stdout: StdioCollector {
            waitForEnd: true
            onStreamFinished: {
                console.log(text);
            }
        }
    }
}
