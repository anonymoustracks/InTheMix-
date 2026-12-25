/*
 * GlideMix: shown once, on the first start after an update
 * (StartupScenario::showStartupDialogsIfNeed). Rewrite the notes for every
 * release, from the same text as the GitHub release.
 */
import QtQuick
import QtQuick.Layouts

import Muse.Ui
import Muse.UiComponents

StyledDialogView {
    id: root

    title: qsTrc("appshell", "What's new in InTheMix")

    contentWidth: 560
    contentHeight: 460

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        StyledFlickable {
            Layout.fillWidth: true
            Layout.fillHeight: true

            contentHeight: notes.implicitHeight

            StyledTextLabel {
                id: notes

                width: parent.width
                horizontalAlignment: Text.AlignLeft
                wrapMode: Text.WordWrap
                textFormat: Text.MarkdownText
                text: "**InTheMix Beta v1.0.6**\n\n"
                      + "- **Own settings folder.** InTheMix now keeps its settings and library in an InTheMix folder, separate from GlideMix. "
                      + "Your library, analysis and settings are copied over automatically the first time you open this version.\n"
                      + "- **About box** now shows the InTheMix icon.\n"
                      + "- **More free tools:** Help > More free tools from Anonymous Tracks, and new cards on the Learn page, lead to free tools and plugins for DJs and producers.\n"
                      + "- **Mac: icons fixed** (since 1.0.5).\n"
                      + "- **Credits** (since 1.0.4): InTheMix is based on GlideMix by Cristian Hopota (glidemix.com), GPL v3. "
                      + "The About box and the Legal tab now say so, with the original copyright notices.\n"
                      + "- **Help > Open log folder** (since 1.0.3): one click to the log files, to attach to a bug report."
            }
        }

        FlatButton {
            Layout.alignment: Qt.AlignRight
            Layout.preferredWidth: 100
            text: qsTrc("global", "OK")
            accentButton: true
            onClicked: root.close()
        }
    }
}
