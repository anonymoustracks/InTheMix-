/*
 * GlideMix: Home > Learn -- where to start, what's new, and where to get help.
 */
import QtQuick 2.15
import QtQuick.Layouts 1.15

import Muse.Ui 1.0
import Muse.UiComponents

import Audacity.AppShell 1.0

Rectangle {
    id: root

    color: ui.theme.backgroundSecondaryColor

    HomeLearnModel {
        id: learnModel
    }

    // InTheMix: every card leads to InTheMix's own guide, site and bug reports
    // (they led to glidemix.com, GlideMix's changelog, Discord and Reddit).
    readonly property string siteUrl: "https://anonymoustracks.com/inthemix/"

    readonly property var cards: [
        { icon: IconCode.LEARN, title: qsTrc("appshell", "Getting started"),
          text: qsTrc("appshell", "What InTheMix does and how a mix comes together, with pictures."),
          button: qsTrc("appshell", "Open the guide"), action: "glidemix-manual" },
        { icon: IconCode.LEARN, title: qsTrc("appshell", "Using rekordbox or Lexicon?"),
          text: qsTrc("appshell", "Fastest start: analyse your library there first, then open it here. Those songs keep their grids, keys and cues and need no analysis."),
          button: qsTrc("appshell", "Open the guide"), action: "glidemix-manual" },
        { icon: IconCode.STAR, title: qsTrc("appshell", "What's new"),
          text: qsTrc("appshell", "What changed in this version of InTheMix."),
          button: qsTrc("appshell", "See what's new"), action: "show-whats-new" },
        { icon: IconCode.SHORTCUTS, title: qsTrc("appshell", "Keyboard shortcuts"),
          text: qsTrc("appshell", "Every shortcut in one list, searchable, and yours to change."),
          button: qsTrc("appshell", "Show shortcuts"), action: "show-shortcuts" },
        { icon: IconCode.GLOBE, title: qsTrc("appshell", "anonymoustracks.com"),
          text: qsTrc("appshell", "The InTheMix page: the latest version for Windows and Mac."),
          button: qsTrc("appshell", "Open the website"), url: root.siteUrl },
        { icon: IconCode.STAR, title: qsTrc("appshell", "Free tools for producers"),
          text: qsTrc("appshell", "Song key and BPM finder, copyright and AI music checkers and more, free on anonymoustracks.com."),
          button: qsTrc("appshell", "See the free tools"), url: "https://anonymoustracks.com/free-tools/?utm_source=inthemix&utm_medium=app&utm_campaign=learn" },
        { icon: IconCode.STAR, title: qsTrc("appshell", "Free VST plugins"),
          text: qsTrc("appshell", "Free plugins from Anonymous Tracks for your DAW, like the Bassline Generator."),
          button: qsTrc("appshell", "See the plugins"), url: "https://anonymoustracks.com/free-vst-plugins/?utm_source=inthemix&utm_medium=app&utm_campaign=learn" },
        { icon: IconCode.QUESTION_MARK, title: qsTrc("appshell", "Help and support"),
          text: qsTrc("appshell", "Something not working? Tell us what happened and we will look into it."),
          button: qsTrc("appshell", "Report a bug"), action: "report-bug" }
        // InTheMix is free: no Licence card (GlideMix's sold keys).
    ]

    StyledFlickable {
        anchors.fill: parent
        contentHeight: content.height + 96

        Column {
            id: content

            x: 48
            y: 48
            width: parent.width - 96
            spacing: 24

            StyledTextLabel {
                text: qsTrc("appshell", "Learn")
                font: ui.theme.titleBoldFont
                horizontalAlignment: Text.AlignLeft
            }

            Flow {
                width: parent.width
                spacing: 16

                Repeater {
                    model: root.cards

                    delegate: Rectangle {
                        required property var modelData

                        width: 300
                        height: 172
                        radius: 6
                        color: ui.theme.backgroundPrimaryColor
                        border.color: ui.theme.strokeColor
                        border.width: 1

                        Column {
                            anchors.fill: parent
                            anchors.margins: 16
                            spacing: 10

                            Row {
                                spacing: 10

                                StyledIconLabel {
                                    iconCode: modelData.icon
                                    font.pixelSize: 20
                                }

                                StyledTextLabel {
                                    text: modelData.title
                                    font: ui.theme.bodyBoldFont
                                }
                            }

                            StyledTextLabel {
                                width: parent.width
                                height: 48
                                text: modelData.text
                                wrapMode: Text.WordWrap
                                maximumLineCount: 3
                                horizontalAlignment: Text.AlignLeft
                                verticalAlignment: Text.AlignTop
                            }

                            FlatButton {
                                text: modelData.button
                                accentButton: true
                                onClicked: {
                                    if (modelData.action) {
                                        learnModel.dispatch(modelData.action)
                                    } else {
                                        Qt.openUrlExternally(modelData.url)
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
