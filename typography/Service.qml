import QtQuick
import qs.Commons

Binding {
    // The shell shares Style.fontFamily across its text controls. Its normal
    // monospace binding is restored when another theme replaces the tokens.
    readonly property string requested: OmColor.shellValues["tidal-glass.ui-family"] || ""
    readonly property var families: Qt.fontFamilies()
    target: Style
    property: "fontFamily"
    when: requested.length > 0
    value: families.includes(requested) ? requested : (families.includes("Inter") ? "Inter" : "sans-serif")
    restoreMode: Binding.RestoreBindingOrValue
}
