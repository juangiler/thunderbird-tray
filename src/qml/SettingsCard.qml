/*
 * SPDX-FileCopyrightText: 2026 Juan Giler <contact@example.org>
 * SPDX-License-Identifier: GPL-3.0-or-later
 */

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs

/**
 * All settings of the application, grouped into cards.
 */
ColumnLayout {
    id: root

    spacing: 12

    SystemPalette {
        id: sysPalette
    }

    // ----------------------------------------------------------------- general
    Label {
        Layout.fillWidth: true
        Layout.topMargin: 8
        text: qsTr("General")
        font.bold: true
        color: sysPalette.windowText
    }

    Rectangle {
        Layout.fillWidth: true
        implicitHeight: generalCard.implicitHeight + 24
        radius: 8
        color: sysPalette.base
        border.width: 1
        border.color: sysPalette.mid

        ColumnLayout {
            id: generalCard
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 12
            spacing: 10

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Start automatically at login")
                        wrapMode: Text.Wrap
                        color: sysPalette.windowText
                    }

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Launches Thunderbird Tray when you log in.")
                        wrapMode: Text.Wrap
                        opacity: 0.75
                        color: sysPalette.windowText
                    }
                }

                Switch {
                    checked: AppBackend.launchAtBoot
                    onToggled: {
                        if (checked !== AppBackend.launchAtBoot)
                            AppBackend.launchAtBoot = checked
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Launch Thunderbird when Thunderbird Tray starts")
                        wrapMode: Text.Wrap
                        color: sysPalette.windowText
                    }

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Starts Thunderbird together with this tray companion.")
                        wrapMode: Text.Wrap
                        opacity: 0.75
                        color: sysPalette.windowText
                    }
                }

                Switch {
                    checked: AppBackend.launchThunderbirdOnStart
                    onToggled: {
                        if (checked !== AppBackend.launchThunderbirdOnStart)
                            AppBackend.launchThunderbirdOnStart = checked
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Minimize to tray instead of closing")
                        wrapMode: Text.Wrap
                        color: sysPalette.windowText
                    }

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Closing this window keeps Thunderbird Tray running in the background.")
                        wrapMode: Text.Wrap
                        opacity: 0.75
                        color: sysPalette.windowText
                    }
                }

                Switch {
                    checked: AppBackend.minimizeToTray
                    onToggled: {
                        if (checked !== AppBackend.minimizeToTray)
                            AppBackend.minimizeToTray = checked
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 1
                color: sysPalette.mid
                opacity: 0.5
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4

                Button {
                    Layout.fillWidth: true
                    text: qsTr("Open Thunderbird")
                    onClicked: AppBackend.openThunderbird()
                }

                Label {
                    Layout.fillWidth: true
                    text: AppBackend.thunderbirdRunning ? qsTr("Thunderbird is running.") : qsTr("Thunderbird is not running.")
                    wrapMode: Text.Wrap
                    opacity: 0.75
                    color: sysPalette.windowText
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4

                Button {
                    Layout.fillWidth: true
                    text: AppBackend.windowHidden ? qsTr("Show Thunderbird window") : qsTr("Hide Thunderbird window")
                    enabled: AppBackend.canHideWindow && AppBackend.thunderbirdRunning
                    onClicked: {
                        if (AppBackend.windowHidden)
                            AppBackend.showThunderbirdWindow()
                        else
                            AppBackend.hideThunderbirdWindow()
                    }
                }

                Label {
                    Layout.fillWidth: true
                    text: AppBackend.canHideWindow
                          ? qsTr("Minimizes the Thunderbird window, or brings it back.")
                          : qsTr("This needs the KWin window manager.")
                    wrapMode: Text.Wrap
                    opacity: 0.75
                    color: sysPalette.windowText
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4

                Button {
                    Layout.fillWidth: true
                    text: qsTr("Snooze notifications")
                    onClicked: AppBackend.snooze(30)
                }

                Label {
                    Layout.fillWidth: true
                    text: AppBackend.snoozed
                          ? qsTr("Snoozed for %n more minute(s).", "", AppBackend.snoozeRemainingMinutes)
                          : qsTr("The icon stays still and no new mail is announced.")
                    wrapMode: Text.Wrap
                    opacity: 0.75
                    color: sysPalette.windowText
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4
                visible: AppBackend.snoozed

                Button {
                    Layout.fillWidth: true
                    text: qsTr("Cancel snooze")
                    onClicked: AppBackend.snooze(0)
                }

                Label {
                    Layout.fillWidth: true
                    text: qsTr("Ends the snooze right away.")
                    wrapMode: Text.Wrap
                    opacity: 0.75
                    color: sysPalette.windowText
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4

                Button {
                    Layout.fillWidth: true
                    text: qsTr("Check Mail Now")
                    onClicked: AppBackend.checkMailNow()
                }

                Label {
                    Layout.fillWidth: true
                    text: qsTr("Refreshes the unread counters immediately.")
                    wrapMode: Text.Wrap
                    opacity: 0.75
                    color: sysPalette.windowText
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4

                Button {
                    Layout.fillWidth: true
                    text: qsTr("Rescan profiles")
                    onClicked: AppBackend.rescan()
                }

                Label {
                    Layout.fillWidth: true
                    text: qsTr("Looks for Thunderbird profiles again.")
                    wrapMode: Text.Wrap
                    opacity: 0.75
                    color: sysPalette.windowText
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 2

                Label {
                    Layout.fillWidth: true
                    text: qsTr("Profile")
                    color: sysPalette.windowText
                }

                Label {
                    Layout.fillWidth: true
                    text: AppBackend.profileFound ? AppBackend.profilePath : qsTr("Not found")
                    wrapMode: Text.WrapAnywhere
                    opacity: 0.75
                    color: sysPalette.windowText
                }
            }
        }
    }

    // --------------------------------------------------------------- animation
    Label {
        Layout.fillWidth: true
        Layout.topMargin: 8
        text: qsTr("Animation")
        font.bold: true
        color: sysPalette.windowText
    }

    Rectangle {
        Layout.fillWidth: true
        implicitHeight: animationCard.implicitHeight + 24
        radius: 8
        color: sysPalette.base
        border.width: 1
        border.color: sysPalette.mid

        ColumnLayout {
            id: animationCard
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 12
            spacing: 10

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Animate the tray icon")
                        wrapMode: Text.Wrap
                        color: sysPalette.windowText
                    }

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Flashes the tray icon while unread messages are present.")
                        wrapMode: Text.Wrap
                        opacity: 0.75
                        color: sysPalette.windowText
                    }
                }

                Switch {
                    checked: AppBackend.animateIcon
                    onToggled: {
                        if (checked !== AppBackend.animateIcon)
                            AppBackend.animateIcon = checked
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Blink interval")
                        wrapMode: Text.Wrap
                        color: sysPalette.windowText
                    }

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Milliseconds it takes the badge to fade in or out.")
                        wrapMode: Text.Wrap
                        opacity: 0.75
                        color: sysPalette.windowText
                    }
                }

                SpinBox {
                    from: 100
                    to: 5000
                    stepSize: 50
                    value: AppBackend.animationInterval
                    onValueChanged: {
                        if (value !== AppBackend.animationInterval)
                            AppBackend.animationInterval = value
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Poll interval")
                        wrapMode: Text.Wrap
                        color: sysPalette.windowText
                    }

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Seconds between two scans of the Thunderbird profile.")
                        wrapMode: Text.Wrap
                        opacity: 0.75
                        color: sysPalette.windowText
                    }
                }

                SpinBox {
                    from: 2
                    to: 300
                    stepSize: 1
                    value: AppBackend.pollInterval
                    onValueChanged: {
                        if (value !== AppBackend.pollInterval)
                            AppBackend.pollInterval = value
                    }
                }
            }
        }
    }

    // -------------------------------------------------------------- appearance
    Label {
        Layout.fillWidth: true
        Layout.topMargin: 8
        text: qsTr("Appearance")
        font.bold: true
        color: sysPalette.windowText
    }

    Rectangle {
        Layout.fillWidth: true
        implicitHeight: appearanceCard.implicitHeight + 24
        radius: 8
        color: sysPalette.base
        border.width: 1
        border.color: sysPalette.mid

        ColumnLayout {
            id: appearanceCard
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 12
            spacing: 10

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Follow the system accent color")
                        wrapMode: Text.Wrap
                        color: sysPalette.windowText
                    }

                    Label {
                        objectName: "followAccentDescription"
                        Layout.fillWidth: true
                        text: AppBackend.badgeAccount !== ""
                              ? qsTr("A custom account color (%1) currently overrides this setting. Press Use global color under Account colors to fall back to the global badge color.")
                                .arg(AppBackend.badgeAccount)
                              : (AppBackend.badgeColorFollowsAccent
                                 ? qsTr("The badge uses the accent color of the desktop theme (%1).")
                                   .arg(AppBackend.themeAccentColor)
                                 : qsTr("The badge uses the custom color below."))
                        wrapMode: Text.Wrap
                        opacity: 0.75
                        color: sysPalette.windowText
                    }
                }

                Switch {
                    checked: AppBackend.badgeColorFollowsAccent
                    onToggled: {
                        if (checked !== AppBackend.badgeColorFollowsAccent)
                            AppBackend.badgeColorFollowsAccent = checked
                    }
                }
            }

            RowLayout {
                id: badgeColorRow
                Layout.fillWidth: true
                spacing: 12

                readonly property string effectiveColor: AppBackend.badgeColorFollowsAccent
                                                        || AppBackend.badgeColor === ""
                                                        ? AppBackend.themeAccentColor
                                                        : AppBackend.badgeColor

                Label {
                    Layout.fillWidth: true
                    text: qsTr("Badge color")
                    wrapMode: Text.Wrap
                    opacity: badgeColorButton.enabled ? 1 : 0.5
                    color: sysPalette.windowText
                }

                Button {
                    id: badgeColorButton
                    text: badgeColorRow.effectiveColor
                    enabled: !AppBackend.badgeColorFollowsAccent
                    implicitWidth: 96
                    background: Rectangle {
                        radius: 4
                        color: badgeColorButton.enabled ? badgeColorRow.effectiveColor : sysPalette.mid
                        border.width: 1
                        border.color: sysPalette.mid
                    }
                    onClicked: badgeColorDialog.open()
                }

                ColorDialog {
                    id: badgeColorDialog
                    title: qsTr("Badge color")
                    selectedColor: badgeColorRow.effectiveColor
                    onAccepted: AppBackend.badgeColor = selectedColor.toString()
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Automatic counter color")
                        wrapMode: Text.Wrap
                        color: sysPalette.windowText
                    }

                    Label {
                        Layout.fillWidth: true
                        text: AppBackend.darkTheme
                              ? qsTr("The counter is white, because the theme is dark.")
                              : qsTr("The counter is black, because the theme is light.")
                        wrapMode: Text.Wrap
                        opacity: 0.75
                        color: sysPalette.windowText
                    }
                }

                Switch {
                    checked: AppBackend.badgeTextColor === ""
                    onToggled: {
                        if (checked !== (AppBackend.badgeTextColor === ""))
                            AppBackend.badgeTextColor = checked ? "" : counterColorRow.effectiveColor
                    }
                }
            }

            RowLayout {
                id: counterColorRow
                Layout.fillWidth: true
                spacing: 12

                readonly property string effectiveColor: AppBackend.badgeTextColor === ""
                                                        ? (AppBackend.darkTheme ? "#ffffff" : "#000000")
                                                        : AppBackend.badgeTextColor

                Label {
                    Layout.fillWidth: true
                    text: qsTr("Counter color")
                    wrapMode: Text.Wrap
                    opacity: counterColorButton.enabled ? 1 : 0.5
                    color: sysPalette.windowText
                }

                Button {
                    id: counterColorButton
                    text: counterColorRow.effectiveColor
                    enabled: AppBackend.badgeTextColor !== ""
                    implicitWidth: 96
                    background: Rectangle {
                        radius: 4
                        color: counterColorButton.enabled ? counterColorRow.effectiveColor : sysPalette.mid
                        border.width: 1
                        border.color: sysPalette.mid
                    }
                    onClicked: counterColorDialog.open()
                }

                ColorDialog {
                    id: counterColorDialog
                    title: qsTr("Counter color")
                    selectedColor: counterColorRow.effectiveColor
                    onAccepted: AppBackend.badgeTextColor = selectedColor.toString()
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Counter font")
                        wrapMode: Text.Wrap
                        color: sysPalette.windowText
                    }

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("The font family of the number on the badge. Leave empty for the system font.")
                        wrapMode: Text.Wrap
                        opacity: 0.75
                        color: sysPalette.windowText
                    }
                }

                TextField {
                    text: AppBackend.badgeFontFamily
                    placeholderText: qsTr("System font")
                    implicitWidth: 160
                    onTextChanged: {
                        if (text !== AppBackend.badgeFontFamily)
                            AppBackend.badgeFontFamily = text
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("Counter font size")
                        wrapMode: Text.Wrap
                        color: sysPalette.windowText
                    }

                    Label {
                        Layout.fillWidth: true
                        text: qsTr("The size of the number on the badge in pixels. 0 scales it with the icon.")
                        wrapMode: Text.Wrap
                        opacity: 0.75
                        color: sysPalette.windowText
                    }
                }

                SpinBox {
                    from: 0
                    to: 60
                    stepSize: 1
                    value: AppBackend.badgeFontSize
                    onValueChanged: {
                        if (value !== AppBackend.badgeFontSize)
                            AppBackend.badgeFontSize = value
                    }
                }
            }
        }
    }

    // --------------------------------------------------------- account colors
    Label {
        Layout.fillWidth: true
        Layout.topMargin: 8
        text: qsTr("Account colors")
        font.bold: true
        color: sysPalette.windowText
    }

    Rectangle {
        Layout.fillWidth: true
        implicitHeight: accountColorsCard.implicitHeight + 24
        radius: 8
        color: sysPalette.base
        border.width: 1
        border.color: sysPalette.mid

        ColumnLayout {
            id: accountColorsCard
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 12
            spacing: 10

            Label {
                Layout.fillWidth: true
                visible: AppBackend.accounts.length > 0
                text: qsTr("There is only one badge, so the account with the most unread messages decides its color. Press Choose color… to give an account its own color, or Use global color to fall back to the global badge color.")
                wrapMode: Text.Wrap
                opacity: 0.75
                color: sysPalette.windowText
            }

            Repeater {
                model: AppBackend.accounts

                delegate: ColumnLayout {
                    id: accountRow

                    required property var modelData

                    readonly property string accountName: modelData.name
                    readonly property bool hasCustomColor: modelData.color !== ""
                    readonly property string globalColor: AppBackend.badgeColorFollowsAccent
                                                          || AppBackend.badgeColor === ""
                                                          ? AppBackend.themeAccentColor
                                                          : AppBackend.badgeColor
                    readonly property string effectiveColor: hasCustomColor
                                                            ? modelData.color
                                                            : globalColor

                    Layout.fillWidth: true
                    spacing: 6

                    Label {
                        Layout.fillWidth: true
                        text: accountRow.accountName + " · " + qsTr("%1 unread").arg(accountRow.modelData.unread)
                              + (accountRow.accountName === AppBackend.badgeAccount
                                 ? " · " + qsTr("decides the badge color")
                                 : "")
                        wrapMode: Text.Wrap
                        color: sysPalette.windowText
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        Rectangle {
                            Layout.preferredWidth: 24
                            Layout.preferredHeight: 24
                            radius: 4
                            color: accountRow.effectiveColor
                            border.width: 1
                            border.color: sysPalette.mid
                        }

                        Button {
                            objectName: "accountColorButton"
                            text: qsTr("Choose color…")
                            onClicked: accountColorDialog.open()
                        }

                        Button {
                            objectName: "accountColorResetButton"
                            text: qsTr("Use global color")
                            enabled: accountRow.hasCustomColor
                            onClicked: AppBackend.setAccountColor(accountRow.accountName, "")
                        }

                        Label {
                            Layout.fillWidth: true
                            text: accountRow.hasCustomColor
                                  ? accountRow.effectiveColor
                                  : qsTr("Using global color")
                            elide: Text.ElideRight
                            opacity: 0.75
                            color: sysPalette.windowText
                        }
                    }

                    ColorDialog {
                        id: accountColorDialog
                        objectName: "accountColorDialog"
                        title: qsTr("Account color")
                        selectedColor: accountRow.effectiveColor
                        onAccepted: AppBackend.setAccountColor(accountRow.accountName, selectedColor.toString())
                    }
                }
            }
        }
    }

    // ---------------------------------------------------------------- accounts
    Label {
        Layout.fillWidth: true
        Layout.topMargin: 8
        text: qsTr("Monitored folders")
        font.bold: true
        color: sysPalette.windowText
    }

    Rectangle {
        Layout.fillWidth: true
        implicitHeight: foldersCard.implicitHeight + 24
        radius: 8
        color: sysPalette.base
        border.width: 1
        border.color: sysPalette.mid

        ColumnLayout {
            id: foldersCard
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 12
            spacing: 10

            Label {
                Layout.fillWidth: true
                text: AppBackend.folders.folderCount > 0
                      ? qsTr("%1 folders in %2 accounts. Uncheck a folder to stop counting it.")
                        .arg(AppBackend.folders.folderCount)
                        .arg(AppBackend.folders.accountCount)
                      : qsTr("No folders were detected yet.")
                wrapMode: Text.Wrap
                opacity: 0.75
                color: sysPalette.windowText
            }

            Repeater {
                model: AppBackend.folders

                delegate: RowLayout {
                    required property string account
                    required property string folder
                    required property int unread
                    required property int total
                    required property string folderId
                    required property bool monitored

                    Layout.fillWidth: true
                    spacing: 12

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 2

                        Label {
                            Layout.fillWidth: true
                            text: folder
                            wrapMode: Text.Wrap
                            color: sysPalette.windowText
                        }

                        Label {
                            Layout.fillWidth: true
                            text: account + " · " + qsTr("%1 unread of %2").arg(unread).arg(total)
                            wrapMode: Text.Wrap
                            opacity: 0.75
                            color: sysPalette.windowText
                        }
                    }

                    CheckBox {
                        checked: monitored
                        onToggled: AppBackend.setFolderEnabled(folderId, checked)
                    }
                }
            }
        }
    }
}
