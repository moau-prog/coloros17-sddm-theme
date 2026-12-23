// Copyright (C) 2026 moau-prog (https://github.com/moau-prog)
// Attribution must be preserved: see ADDITIONAL-TERMS.md

import QtQuick 2.15
import QtQuick.Effects

// Frosted glass: a lightly blurred copy of the wallpaper, lined up with the real one
Item {
    id: frost
    property real radius: config.RoundCorners || height / 2
    property point spot: Qt.point(0, 0)
    property real frostBlur: 0.38
    property int frostBlurMax: 22
    property color tint: "#61000000"
    property color rim: "#b3ffffff"

    Item {
        id: behind
        anchors.fill: parent
        clip: true
        visible: false
        layer.enabled: true
        Image {
            x: -frost.spot.x
            y: -frost.spot.y
            width: root.width
            height: root.height
            source: "../" + config.Background
            fillMode: Image.PreserveAspectCrop
        }
    }

    Rectangle {
        id: shape
        anchors.fill: parent
        radius: Math.min(frost.radius, height / 2)
        visible: false
        layer.enabled: true
    }

    RectangularShadow {
        anchors.fill: parent
        radius: shape.radius
        blur: 14
        offset.y: 3
        color: "#33000000"
    }

    MultiEffect {
        anchors.fill: parent
        source: behind
        autoPaddingEnabled: false
        blurEnabled: true
        blur: frost.frostBlur
        blurMax: frost.frostBlurMax
        saturation: 0.3
        maskEnabled: true
        maskSource: shape
        maskThresholdMin: 0.5
        maskSpreadAtMin: 1.0
    }

    // subtle top sheen
    Rectangle {
        anchors.fill: parent
        radius: shape.radius
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#38ffffff" }
            GradientStop { position: 0.45; color: "#08ffffff" }
            GradientStop { position: 1.0; color: "#14ffffff" }
        }
    }

    Rectangle {
        anchors.fill: parent
        radius: shape.radius
        color: frost.tint
        border.color: frost.rim
        border.width: 1
    }

    // Follows the box while it bounces in
    Timer {
        interval: 50
        repeat: true
        running: true
        onTriggered: frost.spot = frost.mapToItem(root, 0, 0)
    }
}
