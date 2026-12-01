import QtQuick
import QtTest
import "../widget"

Item {
    id: scene
    width: 160
    height: 96
    readonly property string themeCommand: 'theme=$(omarchy theme switcher) && [ -n "$theme" ] && omarchy theme set "$theme"'

    QtObject {
        id: host
        property int barSize: 34
        property bool vertical: false
        property var commands: []
        property string tooltip: ""
        function run(value) { commands = commands.concat(value) }
        function showTooltip(target, value) { if (target === lens) tooltip = value }
        function hideTooltip(target) { if (target === lens) tooltip = "" }
    }

    TidalLens {
        id: lens
        anchors.centerIn: parent
        bar: host
    }

    // The real bar uses an overlay to distinguish clicks from reorder gestures.
    MouseArea {
        id: barPointer
        anchors.fill: lens
        enabled: false
        onClicked: mouse => lens.triggerPress(mouse.button)
    }

    TestCase {
        name: "TidalLens"
        when: windowShown

        function init() {
            host.vertical = false
            host.commands = []
            barPointer.enabled = false
            mouseMove(scene, 0, 0)
        }
        function test_barClick() {
            barPointer.enabled = true
            mouseClick(lens)
            compare(host.commands, [scene.themeCommand])
        }
        function test_click() {
            mouseClick(lens)
            compare(host.commands, [scene.themeCommand])
        }
        function test_keyboard() {
            lens.forceActiveFocus()
            keyClick(Qt.Key_Space)
            compare(host.commands, [scene.themeCommand])
        }
        function test_tooltip() {
            barPointer.enabled = true
            mouseMove(lens)
            compare(host.tooltip, lens.text)
            mouseClick(lens)
            compare(host.tooltip, "")
            mouseMove(scene, 0, 0)
            mouseMove(lens)
            compare(host.tooltip, lens.text)
            mouseMove(scene, 0, 0)
            compare(host.tooltip, "")
        }
        function test_vertical() {
            host.vertical = true
            compare(lens.implicitWidth, host.barSize)
            verify(lens.implicitHeight > lens.implicitWidth)
            mouseClick(lens)
            compare(host.commands, [scene.themeCommand])
        }
    }
}
