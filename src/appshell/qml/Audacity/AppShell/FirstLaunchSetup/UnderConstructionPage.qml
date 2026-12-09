/*
 * Audacity: A Digital Audio Editor
 */
import QtQuick 2.15
import QtQuick.Window 2.15

import Muse.Ui 1.0
import Muse.UiComponents
import Audacity.AppShell

Page {
    title: qsTrc("appshell/gettingstarted", "Beta")
    explanation: qsTrc("appshell/gettingstarted", "InTheMix is in beta: new features and fixes come out regularly. Found a bug or have an idea? Tell us with Help > Report a bug, or the BETA button at the bottom.")

    titleContentSpacing: 12

    Image {
        id: image
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        source: "resources/UnderConstruction.png"
        sourceSize: Qt.size(width * Screen.devicePixelRatio, height * Screen.devicePixelRatio)
    }
}
