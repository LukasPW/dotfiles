import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import "../../"

Text {
  id: root
  color: rootMouse.containsMouse ? Theme.primary : Theme.secondary
  font {
    family: Theme.fontFamily
    pixelSize: Theme.fontSizeLarge
  }
  text: "\u23fb"
  
  MouseArea {
    id: rootMouse
    anchors.fill: parent
    acceptedButtons: Qt.LeftButton
    cursorShape: Qt.PointingHandCursor
    onClicked: menu.visible = !menu.visible
  }
  PopupWindow {
    id: menu
    visible: false
    color: "transparent"

    anchor.item: root
    anchor.rect.x: root.width
    anchor.rect.y: root.parent.height - root.y + 5

    implicitHeight: 80
    implicitWidth: 100
    Rectangle {
      anchors.fill: parent
      radius: Theme.radius
      color: Theme.background
      ColumnLayout {
        id: column
        width: parent.width
        spacing: 4
        anchors.fill: parent
        // power off button
        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 24
            color: mousePoweroff.containsMouse ? Qt.alpha(Theme.secondary, 0.2) : "transparent"
            Text {
                anchors { left: parent.left; leftMargin: 10; verticalCenter: parent.verticalCenter }
                text: "Poweroff"; color: Theme.secondary
                font { family: Theme.fontFamily; pixelSize: Theme.fontSizeSmall }
            }
            MouseArea { id: mousePoweroff; anchors.fill: parent; hoverEnabled: true; onClicked: power.run("poweroff") }
        }
        // Reboot button
        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 24
            color: mouseReboot.containsMouse ? Qt.alpha(Theme.secondary, 0.2) : "transparent"
            Text {
                anchors { left: parent.left; leftMargin: 10; verticalCenter: parent.verticalCenter }
                text: "Reboot"; color: Theme.secondary
                font { family: Theme.fontFamily; pixelSize: Theme.fontSizeSmall }
            }
            MouseArea { id: mouseReboot; anchors.fill: parent; hoverEnabled: true; onClicked: power.run("reboot") }
        }

        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 24
            color: mouseSuspend.containsMouse ? Qt.alpha(Theme.secondary, 0.2) : "transparent"
            Text {
                anchors { left: parent.left; leftMargin: 10; verticalCenter: parent.verticalCenter }
                text: "Suspend"; color: Theme.secondary
                font { family: Theme.fontFamily; pixelSize: Theme.fontSizeSmall }
            }
            MouseArea { id: mouseSuspend; anchors.fill: parent; hoverEnabled: true; onClicked: power.run("suspend") }
        }
        Item {Layout.fillHeight: true}
      }
    }

    Process {
        id: power
        function run(action) {
            exec(["sh", "-c", "if [ -d /run/systemd/system ]; then c=systemctl; else c=loginctl; fi; exec $c \"$1\"", "sh", action])
        }
        onExited: (code, status) => {
            if (code !== 0) {
                console.warn("power action failed:", code)
                Quickshell.execDetached(["notify-send", "-u", "critical", "Power action failed", "Exit code " + code])
            }
        }
    }
  }
}
