// ~/.config/quickshell/widgets/Clock.qml

import Quickshell
import Quickshell.Wayland
import QtQuick

Scope { // The root Qt object of the clock widget.
  id: root

  readonly property string time: Qt.formatDateTime(clock.date, "hh:mm") // computed as clock.date updates
  readonly property string namespace: "widget:clock" // namespace for wayland compositors to recognize
  readonly property color background: "black" // background color of the widget
  readonly property color foreground: "white" // color of the text for the widget
  readonly property string fontFamily: "AnnotationM Nerd Font Mono" // font for the text

  Variants { // dynamic instances are created as "model" updates
    model: Quickshell.screens // all the available display outputs

    PanelWindow { // A window attached to screen edges by anchors.
      id: widget

      required property var modelData // screens from the list will be injected into "modelData"
      screen: modelData // set it to the output

      // window dimensions according to "base"
      implicitWidth: base.width
      implicitHeight: base.height

      anchors.top: true // anchored to the top
      margins.top: 2 // offset from the top of the window.
      color: "transparent" // color set to transparent so the Rectangle takes care of the color.

      // Wayland specific configurations
      WlrLayershell.namespace: root.namespace

      // Rectangle is wrapped around Text to get rounded pill shaped look.
      Rectangle {
        id: base

        readonly property real baseWidth: clockText.implicitWidth + 36
        readonly property real baseHeight: clockText.implicitHeight + 12

        // decide the dimensions of the object with its child.
        implicitWidth: baseWidth
        implicitHeight: baseHeight

        anchors.centerIn: parent // center it with respect to PanelWindow.
        radius: baseHeight / 2 // pill shaped look
        color: root.background

        // text displayed from clock
        Text {
          id: clockText

          anchors.centerIn: parent // center with respect to Rectangle
          text: root.time // get text from clock

          // styling and fonts
          color: root.foreground
          font {
            family: root.fontFamily
            pixelSize: 14
            bold: true
          }
        }
      }
    }
  }

  // SystemClock reads directly from the system clock with precision in minutes.
  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }
}
