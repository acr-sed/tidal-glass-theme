pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls.Basic

AbstractButton {
    id: lens

    // Omarchy injects these properties when the widget joins a bar.
    property var bar: null
    property var registeredBar: null
    property string moduleName: "io.github.acr-sed.tidal-glass"
    property var settings: ({})
    property int heldButtons: Qt.NoButton
    readonly property int barSize: bar ? bar.barSize : 34
    readonly property bool vertical: bar ? bar.vertical : false
    readonly property real unit: Math.max(0.5, barSize / 34)

    text: qsTr("Choose a theme")
    Accessible.name: text
    hoverEnabled: true
    focusPolicy: Qt.StrongFocus
    implicitWidth: vertical ? barSize : Math.round(46 * unit)
    implicitHeight: vertical ? Math.round(46 * unit) : barSize
    padding: 0
    onClicked: triggerPress(Qt.LeftButton)
    onBarChanged: syncClickTarget()
    Component.onCompleted: syncClickTarget()
    Component.onDestruction: if (registeredBar) registeredBar.unregisterClickTarget(lens)

    function syncClickTarget() {
        if (registeredBar === bar) return
        if (registeredBar) registeredBar.unregisterClickTarget(lens)
        registeredBar = bar
        if (registeredBar) registeredBar.registerClickTarget(lens)
    }

    // Omarchy's bar forwards clicks here after ruling out a drag.
    function triggerPress(button) {
        if (!bar || button !== Qt.LeftButton) return
        bar.run('theme=$(omarchy theme switcher) && [ -n "$theme" ] && omarchy theme set "$theme"')
    }

    background: Item {
        Rectangle {
            anchors.centerIn: parent
            width: Math.min(parent.width - 4, (lens.vertical ? 23 : 39) * lens.unit)
            height: Math.min(parent.height - 4, (lens.vertical ? 39 : 23) * lens.unit)
            radius: Math.min(width, height) / 2
            border.width: lens.visualFocus ? 2 : 1
            border.color: lens.visualFocus || lens.hovered ? "#dbf8ff" : "#9abcca"
            scale: lens.down || (lens.heldButtons & Qt.LeftButton) ? 0.93 : 1
            gradient: Gradient {
                GradientStop { position: 0; color: "#a87cabc0" }
                GradientStop { position: 0.36; color: "#b32b4c63" }
                GradientStop { position: 0.72; color: "#c41b3851" }
                GradientStop { position: 1; color: "#ad547a94" }
            }
            Behavior on scale { NumberAnimation { duration: 90 } }
        }
    }

    // Three overlapping lenses form the palette glyph in either orientation.
    contentItem: Item {
        Row {
            anchors.centerIn: parent
            spacing: -2 * lens.unit
            Repeater {
                model: ["#B8ABF6", "#7CD9E9", "#E5F9FF"]
                Rectangle {
                    required property string modelData
                    width: Math.round(7 * lens.unit)
                    height: width
                    radius: width / 2
                    color: modelData
                    border.width: 1
                    border.color: "#244055"
                }
            }
        }
    }
}
