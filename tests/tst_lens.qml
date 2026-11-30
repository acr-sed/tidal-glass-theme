import QtQuick
import QtTest
import "../widget"

Item {
    width: 160
    height: 96

    QtObject {
        id: host
        property int barSize: 34
        property bool vertical: false
        property string command: ""
        function run(value) { command = value }
    }

    TidalLens {
        id: lens
        anchors.centerIn: parent
        bar: host
    }

    TestCase {
        name: "TidalLens"
        when: windowShown

        function init() {
            host.vertical = false
            host.command = ""
        }
        function test_click() {
            mouseClick(lens)
            compare(host.command, "omarchy theme switcher")
        }
        function test_keyboard() {
            lens.forceActiveFocus()
            keyClick(Qt.Key_Space)
            compare(host.command, "omarchy theme switcher")
        }
        function test_vertical() {
            host.vertical = true
            compare(lens.implicitWidth, host.barSize)
            verify(lens.implicitHeight > lens.implicitWidth)
            mouseClick(lens)
            compare(host.command, "omarchy theme switcher")
        }
    }
}
