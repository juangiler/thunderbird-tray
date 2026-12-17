/*
 * SPDX-FileCopyrightText: 2026 Juan Giler <contact@example.org>
 * SPDX-License-Identifier: GPL-3.0-or-later
 */

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

/**
 * The only window of the application.
 *
 * The application itself lives in the system tray, therefore the window is
 * hidden by default and only shown on demand (tray menu, command line or
 * when the platform has no system tray at all).
 */
ApplicationWindow {
    id: root

    visible: false
    width: 680
    height: 780
    minimumWidth: 480
    minimumHeight: 480
    title: qsTr("Thunderbird Tray")
    color: sysPalette.window

    SystemPalette {
        id: sysPalette
    }

    onClosing: function (close) {
        // Closing the window only hides it; the tray icon keeps running.
        if (AppBackend.minimizeToTray) {
            close.accepted = false
            root.hide()
        }
    }

    readonly property int pageGutter: 28
    readonly property int pageMaxWidth: 760
    readonly property int pageVerticalPadding: 24

    ScrollView {
        id: scrollView
        anchors.fill: parent
        clip: true
        contentWidth: availableWidth

        // Declaring ScrollBar.vertical replaces the style's scrollbar, so its
        // placement must be set explicitly: pin it to the right window edge.
        ScrollBar.vertical: ScrollBar {
            objectName: "verticalScrollBar"
            parent: scrollView
            policy: ScrollBar.AlwaysOn
            width: implicitWidth
            x: scrollView.mirrored ? 0 : scrollView.width - width
            y: 0
            height: scrollView.height
            z: 1
        }

        ColumnLayout {
            x: Math.max(root.pageGutter, (scrollView.availableWidth - width) / 2)
            width: Math.min(scrollView.availableWidth - 2 * root.pageGutter, root.pageMaxWidth)
            spacing: 12

            Item {
                Layout.preferredHeight: root.pageVerticalPadding
            }

            Rectangle {
                Layout.fillWidth: true
                visible: !AppBackend.profileFound
                implicitHeight: profileMessage.implicitHeight + 20
                radius: 6
                color: Qt.rgba(0.30, 0.58, 0.92, 0.18)
                border.width: 1
                border.color: Qt.rgba(0.30, 0.58, 0.92, 0.55)

                Label {
                    id: profileMessage
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.leftMargin: 12
                    anchors.rightMargin: 12
                    text: qsTr("No Thunderbird profile was found. Start Thunderbird once, then use “Rescan”.")
                    wrapMode: Text.Wrap
                    color: sysPalette.windowText
                }
            }

            Rectangle {
                Layout.fillWidth: true
                visible: AppBackend.newMail
                implicitHeight: statusMessage.implicitHeight + 20
                radius: 6
                color: Qt.rgba(0.95, 0.72, 0.20, 0.25)
                border.width: 1
                border.color: Qt.rgba(0.85, 0.62, 0.10, 0.75)

                Label {
                    id: statusMessage
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.leftMargin: 12
                    anchors.rightMargin: 12
                    text: AppBackend.statusText
                    wrapMode: Text.Wrap
                    color: sysPalette.windowText
                }
            }

            SettingsCard {
                Layout.fillWidth: true
            }

            Item {
                Layout.preferredHeight: root.pageVerticalPadding
            }
        }
    }
}
