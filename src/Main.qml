
import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 400
    height: 300

    maximumHeight: height
    maximumWidth: width

    minimumHeight: height
    minimumWidth: width

    title: "C++ / QML Test"

    Column {
        anchors.centerIn: parent
        spacing: 20

        Text {
            id: message
            text: "Waiting..."
            font.pixelSize: 20
        }

        Button {
            text: "Call C++"

            onClicked: {
                backend.buttonPressed()
            }
        }
    }

    Connections {
        target: backend

        function onMessageChanged(newMessage) {
            message.text = newMessage
        }
    }
}
