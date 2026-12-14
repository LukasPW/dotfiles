pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root
  property string kernel: ""
  Process {
    command: ["uname", "-r"]
    running: true
    stdout: StdioCollector {
      onStreamFinished: root.kernel = this.text.trim()
    }
  }
}

