import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: root
    width: 1100
    height: 700
    minimumWidth: 760
    minimumHeight: 520
    visible: true
    title: "HogarOS — HF Shell"
    color: "#17191f"

    property color surface: "#242833"
    property color accent: "#f28c45"
    property color primaryText: "#f3f4f6"
    property color secondaryText: "#aeb5c2"

    Rectangle {
        anchors.fill: parent
        color: root.color

        Rectangle {
            anchors.top: parent.top
            width: parent.width
            height: 42
            color: "#20232b"
            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 18
                anchors.rightMargin: 18
                spacing: 14
                Label { text: "⌂  HogarOS"; color: root.primaryText; font.pixelSize: 14; font.bold: true }
                Label { text: "HF Shell · Preview 0.1.0"; color: root.secondaryText; font.pixelSize: 12 }
                Item { Layout.fillWidth: true }
                Label { text: Qt.formatDateTime(new Date(), "ddd, d MMM · hh:mm"); color: root.primaryText; font.pixelSize: 12 }
            }
        }

        ColumnLayout {
            anchors.centerIn: parent
            width: Math.min(parent.width - 64, 620)
            spacing: 14
            Label { text: "Bienvenido a HogarOS"; color: root.primaryText; font.pixelSize: 34; font.weight: Font.DemiBold; Layout.alignment: Qt.AlignHCenter }
            Label { text: "Una base nueva para un escritorio propio."; color: root.secondaryText; font.pixelSize: 15; Layout.alignment: Qt.AlignHCenter }
            Rectangle {
                Layout.fillWidth: true
                Layout.topMargin: 18
                radius: 18
                color: root.surface
                border.color: "#343b49"
                implicitHeight: 154
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 22
                    spacing: 8
                    Label { text: "HF Shell está arrancando"; color: root.primaryText; font.pixelSize: 18; font.bold: true }
                    Label { text: "El núcleo gráfico inicial está activo. El panel, el gestor de módulos y el lanzador llegarán en las siguientes etapas."; color: root.secondaryText; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                    Label { text: "HogarOS Foundation  •  Qt 6 / QML"; color: root.accent; font.pixelSize: 12 }
                }
            }
        }

        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 18
            width: 230
            height: 58
            radius: 18
            color: "#292e39"
            border.color: "#414958"
            Row {
                anchors.centerIn: parent
                spacing: 22
                Repeater {
                    model: ["⌂", "▦", "⚙"]
                    delegate: Label { required property string modelData; text: modelData; color: root.primaryText; font.pixelSize: 25 }
                }
            }
        }
    }
}
