// Copyright (C) 2019-20 Arc676/Alessandro Vinciguerra <alesvinciguerra@gmail.com>

// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation (version 3)

// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU General Public License for more details.

// You should have received a copy of the GNU General Public License
// along with this program. If not, see <http://www.gnu.org/licenses/>.

import QtQuick 2.4
import Sailfish.Silica 1.0
import "compat"

Dialog {
    id: setupPage
    allowedOrientations: Orientation.All

    property bool areSFXEnabled: false

    property int margin: Theme.paddingSmall

    onAccepted: {
        gameConfig.setValue("p1amazons", p1amazons.sliderValue)
        gameConfig.setValue("p2amazons", p2amazons.sliderValue)
        gameConfig.setValue("boardwidth", boardWidth.sliderValue)
        gameConfig.setValue("boardheight", boardHeight.sliderValue)
        appConfig.setValue("sfx", enableSFX.checked)
        gameConfig.setValue("boardZoom", boardZoom.sliderValue)
        colorScheme = new Object(colorSchemes.get(colorSchemeIdx))
        appConfig.setValue("colorScheme", colorSchemeIdx)
        boardOverlay = new Object(boardOverlays.get(boardOverlayIdx))
        appConfig.setValue("boardOverlay", boardOverlayIdx)
    }

    function parseWithDefault(text, def) {
        var parsed = parseInt(text)
        if (isNaN(parsed) || parsed <= 0) {
            return def
        }
        return parsed
    }

    function getAmazons(player) {
        return parseWithDefault(player === 1 ? p1amazons.sliderValue : p2amazons.sliderValue, 4)
    }

    function getBoardSize(axis) {
        return parseWithDefault(axis === 1 ? boardHeight.sliderValue : boardWidth.sliderValue, 10)
    }
    property QtObject colorScheme: {}
    property int colorSchemeIdx: appConfig.value("colorScheme", 0) < colorSchemes.count
                                 ? Math.floor(appConfig.value("colorScheme", 0))
                                 : 0
    ListModel { id: colorSchemes
        ListElement {
            displayName: ""
            whiteSquare: "#FFFFFF"
            blackSquare: "#7F7F7F"
            greenSquare: ""
            redSquare:   ""
            blueSquare:   ""
        }
        ListElement {
            displayName: ""
            whiteSquare: "#edead9"
            blackSquare: "#2f0d02"
            greenSquare: ""
            redSquare:   ""
            blueSquare:   ""
        }
        ListElement {
            displayName: ""
            blackSquare: "#b96829"
            whiteSquare: "#171717"
            greenSquare: ""
            redSquare:   ""
            blueSquare:   ""
        }
        ListElement {
            displayName: ""
            whiteSquare: "#d1843a"
            blackSquare: "#191106"
            greenSquare: ""
            redSquare:   ""
            blueSquare:   ""
        }
        // work around ListElement: cannot use script for property value
        Component.onCompleted: {
            setProperty(0, "displayName", i18n.tr("Default"))
            setProperty(0, "greenSquare", Theme.rgba(Theme.highlightFromColor(Qt.rgba(0, 1, 0, 0.5), Theme.colorScheme), 0.5).toString())
            setProperty(0, "redSquare",   Theme.rgba(Theme.highlightFromColor("#FF0000", Theme.colorScheme), 0.5).toString())
            setProperty(0, "blueSquare", Theme.rgba(Theme.highlightFromColor(Qt.rgba(0, 0, 1,0.5), Theme.colorScheme), 0.5).toString())
            setProperty(1, "displayName", i18n.tr("White Ground"))
            setProperty(1, "greenSquare", Theme.rgba("#debf6f", 0.5).toString())
            setProperty(1, "redSquare",   Theme.rgba("#ab1e21", 0.5).toString())
            setProperty(1, "blueSquare", Theme.rgba(Theme.highlightFromColor(Qt.rgba(0, 0, 1,0.5), Theme.colorScheme), 0.5).toString())
            setProperty(2, "displayName", i18n.tr("Black Figure"))
            setProperty(2, "greenSquare", Theme.rgba("#b69560", 0.5).toString())
            setProperty(2, "redSquare",   Theme.rgba("#5b362c", 0.5).toString())
            setProperty(2, "blueSquare", Theme.rgba(Theme.highlightFromColor(Qt.rgba(0, 0, 1,0.5), Theme.colorScheme), 0.5).toString())
            setProperty(3, "displayName", i18n.tr("Red Figure"))
            setProperty(3, "greenSquare", Theme.rgba("#f6d6ad", 0.5).toString())
            setProperty(3, "redSquare",   Theme.rgba("#d41d3e", 0.5).toString())
            setProperty(3, "blueSquare", Theme.rgba(Theme.highlightFromColor(Qt.rgba(0, 0, 1,0.5), Theme.colorScheme), 0.5).toString())
            colorScheme = new Object(colorSchemes.get(colorSchemeIdx))
        }
    }

    property QtObject boardOverlay: {}
    property int boardOverlayIdx: appConfig.value("boardOverlay", 0) < boardOverlays.count
                                 ? Math.floor(appConfig.value("boardOverlay", 0))
                                 : 0
    ListModel { id: boardOverlays
        ListElement {
            displayName: ""
            image:   ""
        }
        ListElement {
            displayName: ""
            image:   "overlay_wood.jpg"
        }
        ListElement {
            displayName: ""
            image:   "overlay_marble.jpg"
        }
        ListElement {
            displayName: ""
            image:   "overlay_ceramic.jpg"
        }
        // work around ListElement: cannot use script for property value
        Component.onCompleted: {
            setProperty(0, "displayName", i18n.tr("None"))
            setProperty(1, "displayName", i18n.tr("Wood"))
            setProperty(2, "displayName", i18n.tr("Marble"))
            setProperty(3, "displayName", i18n.tr("Ceramic"))
            boardOverlay = new Object(boardOverlays.get(boardOverlayIdx))
        }
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: content.height
        Column { id: content
            width: parent.width
            spacing: Theme.paddingLarge

            DialogHeader { id: header; }//title: i18n.tr("Game Settings") }

            SectionHeader { text: i18n.tr("Custom Games"); font.pixelSize: Theme.fontSizeMedium }

            Slider { id: p1amazons
                width: parent.width
                label: i18n.tr("Player 1 Amazons")
                stepSize: 1
                minimumValue: 3
                maximumValue: 7
                value: gameConfig.value("p1amazons", 4)
                valueText: sliderValue
                handleVisible: true
            }

            Slider { id: p2amazons
                width: parent.width
                label: i18n.tr("Player 2 Amazons")
                stepSize: 1
                minimumValue: 3
                maximumValue: 7
                value: gameConfig.value("p2amazons", 4)
                valueText: sliderValue
                handleVisible: true
            }

            Slider { id: boardWidth
                width: parent.width
                label: i18n.tr("Board width")
                stepSize: 1
                minimumValue: 7
                maximumValue: 19
                value: gameConfig.value("boardwidth", 10)
                valueText: sliderValue
                handleVisible: true
            }

            Slider { id: boardHeight
                width: parent.width
                label: i18n.tr("Board height")
                stepSize: 1
                minimumValue: 7
                maximumValue: 19
                value: gameConfig.value("boardheight", 10)
                valueText: sliderValue
                handleVisible: true
            }

            SectionHeader { text: i18n.tr("Look and Feel"); font.pixelSize: Theme.fontSizeMedium }

            IconTextSwitch {
                id: enableSFX
                width: parent.width
                text: i18n.tr("Enable sound effects")
                icon.source: "image://theme/icon-m-file-audio"
                checked: areSFXEnabled
                onCheckedChanged: areSFXEnabled = checked
            }

            Slider { id: boardZoom
                width: parent.width
                label: i18n.tr("Board Zoom")
                stepSize: 1
                minimumValue: 7
                maximumValue: 19
                value: appConfig.value("boardZoom", 10)
                valueText: sliderValue + " " + i18n.tr("Squares")
                handleVisible: true
            }

            SectionHeader { text: i18n.tr("Color Scheme") }

            Grid { id: colorGrid
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: Theme.paddingLarge
                rows: 2; columns: 2
                Repeater { model: colorSchemes
                delegate: GridItem {
                        onClicked: { colorSchemeIdx = index }
                        width: units.gu(8); height:  units.gu(4) + label.height
                        Row { id: row
                            Rectangle { width: units.gu(4); height: width; color: whiteSquare }
                            Rectangle { width: units.gu(4); height: width; color: blackSquare }
                        }
                        Label { id: label
                            anchors.top: row.bottom
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: model.displayName
                            font.pixelSize: Theme.fontSizeTiny
                            color: colorSchemeIdx == index ? Theme.primaryColor : Theme.secondaryHighlightColor
                        }
                    }
                }
            }

            SectionHeader { text: i18n.tr("Board Texture") }

            Grid { id: boardOverlayGrid
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: Theme.paddingLarge
                rows: 1; columns: 4
                Repeater { model: boardOverlays
                delegate: GridItem {
                        onClicked: { boardOverlayIdx = index }
                        width: units.gu(6); height:  units.gu(6) + label.height
                        Image { id: img
                            width: units.gu(4); height: width
                            source: index > 0 ? Qt.resolvedUrl("boards/" + model.image) : ""
                            fillMode: Image.PreserveAspectCrop
                        }
                        Label { id: label
                            anchors.top: img.bottom
                            anchors.horizontalCenter: img.horizontalCenter
                            text: model.displayName
                            font.pixelSize: Theme.fontSizeTiny
                            color: boardOverlayIdx == index ? Theme.primaryColor : Theme.secondaryHighlightColor
                        }
                    }
                }
            }
        }
    }
}

// vim: set ft=4 sw=4 st=4 expandtab ft=javascript syntax=qml
