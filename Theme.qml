pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property color bg_color: "#1e1e2e"
    property color bg2_color: "#cdd6f4"
    property color accent_color: "#89b4fa"
    property color font_color: "#313244"

    Process {
        id: load_colors
        command: ["python", Quickshell.shellPath("scripts/get_css_colors.py")]
        running: true

        stdout: StdioCollector {
            waitForEnd: true
            onStreamFinished: {
              const json_colors = JSON.parse(text)

              root.bg_color = json_colors.bg_color
              root.bg2_color = json_colors.bg2_color
              root.accent_color = json_colors.accent_color
              root.font_color = json_colors.font_color

              console.log("Loaded colors!")
            }
        }
    }
}
