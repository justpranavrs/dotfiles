// ~/.config/quickshell/components/Capsule.qml

import Quickshell
import QtQuick

PanelWindow { // A capsule shaped window used for widgets
  id: root

  // the child items placed inside "Capsule" become children of "Item".
  // NOTE: children should never have "anchors.fill: parent" to avoid cyclic dependency on dimensions.
  default property alias itemData: item.data

  // padding around the children item
  property real leftPadding: 18
  property real topPadding: 6
  property real rightPadding: 18
  property real bottomPadding: 6

  property color backgroundColor: "black" // background color of widget

  // decide the dimensions of the object with its child.
  implicitWidth: item.implicitWidth + leftPadding + rightPadding
  implicitHeight: item.implicitHeight + topPadding + bottomPadding

  color: "transparent" // color set to transparent so the Rectangle takes care of the color.

  // Rectangle is wrapped around Text to get rounded capsule shaped look.
  Rectangle {
    anchors.fill: parent // same geometry as PanelWindow.
    radius: height / 2 // capsule shaped look
    color: root.backgroundColor
  }

  Item { // the item inside the capsule
    id: item

    // position the item with respect to padding
    x: root.leftPadding
    y: root.topPadding

    // dimensions of item
    implicitWidth: childrenRect.width
    implicitHeight: childrenRect.height
  }
}
