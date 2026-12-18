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
                text: "**InTheMix Beta v1.0.5**\n\n"
                      + "- **Mac: icons fixed.** The buttons showed horizontal lines instead of icons on macOS. Thanks for the report!\n"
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
