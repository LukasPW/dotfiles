import Quickshell
import Quickshell.Wayland
import QtQuick
import "../"

Text {
  id: root
  text: "| " + SysInfo.kernel + " | "
  color: Theme.secondary
  font {
    family: Theme.fontFamily
    pixelSize: Theme.fontSizeSmall
  }
}
