import QtQuick

Item {
    signal escapePressed()

    Shortcut {
        sequence: "Esc"
        onActivated: escapePressed()
    }
}
