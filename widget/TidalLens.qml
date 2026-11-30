import QtQuick
import QtQuick.Controls.Basic

AbstractButton {
    id: lens

    // Omarchy injects these properties when the widget joins a bar.
    property QtObject bar: null
    property string moduleName: "io.github.acr-sed.tidal-glass"
    property var settings: ({})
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
    onClicked: if (bar) bar.run("omarchy theme switcher")
    ToolTip.text: text
    ToolTip.visible: hovered && !pressed
    ToolTip.delay: 650

    background: Item {
        Rectangle {
            anchors.centerIn: parent
            width: Math.min(parent.width - 4, (lens.vertical ? 23 : 39) * lens.unit)
            height: Math.min(parent.height - 4, (lens.vertical ? 39 : 23) * lens.unit)
            radius: Math.min(width, height) / 2
            border.width: lens.visualFocus ? 2 : 1
            border.color: lens.visualFocus || lens.hovered ? "#dbf8ff" : "#9abcca"
            scale: lens.down ? 0.93 : 1
            gradient: Gradient {
                GradientStop { position: 0; color: "#d57cabc0" }
                GradientStop { position: 0.36; color: "#e12b4c63" }
                GradientStop { position: 0.72; color: "#ef1b3851" }
                GradientStop { position: 1; color: "#da547a94" }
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
