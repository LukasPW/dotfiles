import Quickshell
import QtQuick
import QtQuick.Shapes
import "../"

Text {
    id: root
    //color: Theme.secondary
    color: mouse.containsMouse ? Theme.secondary : Theme.primary
    Behavior on color {
      ColorAnimation { duration: 150}
    }
    text: Qt.formatDateTime(clock.date, "HH:mm")
    //text: Qt.formatDateTime(clock.date, "ddd-dd/MM-HH:mm")
    font {
        family: Theme.fontFamily
        letterSpacing: -1
        pixelSize: Theme.fontSizeLarge
        weight: 400
    }
    MouseArea {
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onClicked: popup.visible = !popup.visible
    }

    SystemClock {
        id: clock
        precision: popup.visible ? SystemClock.Seconds : SystemClock.Minutes
    }

  PopupWindow {
    id: popup
    visible: false
    color: "transparent"
    readonly property int r: 10
    readonly property int w: 300 + 2 * r
    readonly property int h: 100
    implicitWidth: w
    implicitHeight: h
    
    anchor.item: root
    anchor.rect.x: root.width / 2 - popup.implicitWidth / 2
    anchor.rect.y: root.parent.height - root.y
    
   Shape {
    id: frame
    anchors.fill: parent
    ShapePath {
    fillColor: Theme.background
    strokeWidth: -1

    startX: 0; startY: 0
    PathArc { x: popup.r; y: popup.r; radiusX: popup.r; radiusY: popup.r }
    PathLine { x: popup.r; y: popup.h }
    PathLine { x: popup.w - popup.r; y: popup.h }
    PathLine { x: popup.w - popup.r; y: popup.r }
    PathArc { x: popup.w; y: 0; radiusX: popup.r; radiusY: popup.r }
    }
    Text {
       anchors.centerIn: parent
       text: Qt.formatDateTime(clock.date, "ddd - dd/MM - HH:mm:ss")
       color: Theme.secondary
       font {
         family: Theme.fontFamily
         pixelSize: Theme.fontSizeLarge
         weight: 400
      }
    }
   }
  }
}
