// Copyright (C) 2026 moau-prog (https://github.com/moau-prog)
// Attribution must be preserved: see ADDITIONAL-TERMS.md

import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Effects

Column {
    id: clock
    width: parent.width / 2
    spacing: 8

    property string hh: "00"
    property string mm: "00"

    opacity: 0
    transform: Translate { id: slide; y: 40 }
    SequentialAnimation {
        id: intro
        PauseAnimation { duration: 300 }
        ParallelAnimation {
            NumberAnimation { target: clock; property: "opacity"; to: 1; duration: 700; easing.type: Easing.OutCubic }
            NumberAnimation { target: slide; property: "y"; to: 0; duration: 800; easing.type: Easing.OutBack; easing.overshoot: 2.5 }
        }
    }

    Image {
        anchors.horizontalCenter: parent.horizontalCenter
        source: config.Logo ? "../" + config.Logo : ""
        visible: source != ""
        fillMode: Image.PreserveAspectFit
        width: Math.min(parent.width * 0.55, 280)
    }

    Item {
        anchors.horizontalCenter: parent.horizontalCenter
        width: dateLabel.implicitWidth + 36
        height: dateLabel.implicitHeight + 12

        Frost { anchors.fill: parent; radius: height / 2 }

        Label {
            id: dateLabel
            anchors.centerIn: parent
            color: "#FFFFFF"
            font.family: "Noto Sans"
            font.pointSize: root.font.pointSize * 1.3
            font.weight: Font.Medium
        }
    }

    Item {
        id: glass
        anchors.horizontalCenter: parent.horizontalCenter
        height: root.height * 0.2
        // four digits of 100 units, three small gaps and the colon
        width: height / 312 * 532

        property point spot: Qt.point(0, 0)
        property real strokeW: 28
        property real pad: 24

        // A copy of the wallpaper, lined up with the one behind the screen
        Item {
            id: behind
            anchors.fill: parent
            anchors.margins: -glass.pad
            clip: true
            visible: false
            layer.enabled: true
            Image {
                x: -(glass.spot.x - glass.pad)
                y: -(glass.spot.y - glass.pad)
                width: root.width
                height: root.height
                source: "../" + config.Background
                fillMode: Image.PreserveAspectCrop
                onStatusChanged: clock.repaint()
            }
        }

        // The digit shapes, used to cut the blurred wallpaper
        Canvas {
            id: cut
            anchors.fill: parent
            anchors.margins: -glass.pad
            visible: false
            layer.enabled: true
            onPaint: glass.render(getContext("2d"), "cut")
        }

        // drop shadow
        MultiEffect {
            anchors.fill: parent
            anchors.leftMargin: -glass.pad
            anchors.rightMargin: -glass.pad
            anchors.topMargin: -glass.pad + 5
            anchors.bottomMargin: -glass.pad - 5
            source: cut
            autoPaddingEnabled: false
            blurEnabled: true
            blur: 0.65
            blurMax: 28
            brightness: -1.0
            opacity: 0.26
        }

        MultiEffect {
            anchors.fill: parent
            anchors.margins: -glass.pad
            source: behind
            autoPaddingEnabled: false
            blurEnabled: true
            blur: 0.65
            blurMax: 32
            brightness: -0.06
            saturation: 0.4
            maskEnabled: true
            maskSource: cut
            maskThresholdMin: 0.5
            maskSpreadAtMin: 1.0
        }

        // glass shading on top of the blur
        Canvas {
            id: face
            anchors.fill: parent
            anchors.margins: -glass.pad
            onPaint: glass.render(getContext("2d"), "body")
        }

        // outer edge and inner rim highlight
        Canvas {
            id: rim
            anchors.fill: parent
            anchors.margins: -glass.pad
            onPaint: glass.render(getContext("2d"), "rim")
        }

        function capsule(c, l, r, top, bottom) {
            var rad = (r - l) / 2
            c.moveTo(l, top + rad)
            c.arc(l + rad, top + rad, rad, Math.PI, 2 * Math.PI, false)
            c.lineTo(r, bottom - rad)
            c.arc(l + rad, bottom - rad, rad, 0, Math.PI, false)
            c.closePath()
        }

        // Every digit is drawn in a 100 x 300 box, so no font is needed
        function path(c, d) {
            switch (d) {
            case "0": capsule(c, 13, 87, 13, 287); break
            case "1":
                c.moveTo(16, 13); c.lineTo(68, 13)
                c.moveTo(55, 13); c.lineTo(55, 287)
                c.moveTo(14, 287); c.lineTo(96, 287)
                break
            case "2":
                c.moveTo(13, 122); c.lineTo(13, 50)
                c.arc(50, 50, 37, Math.PI, 2 * Math.PI, false)
                c.lineTo(87, 92); c.lineTo(22, 287)
                c.moveTo(10, 287); c.lineTo(94, 287)
                break
            case "3":
                c.moveTo(13, 85); c.lineTo(13, 50)
                c.arc(50, 50, 37, Math.PI, 2 * Math.PI, false)
                c.lineTo(87, 105)
                c.quadraticCurveTo(87, 146, 42, 146)
                c.quadraticCurveTo(87, 146, 87, 188)
                c.lineTo(87, 250)
                c.arc(50, 250, 37, 0, Math.PI, false)
                c.lineTo(13, 215)
                break
            case "4":
                c.moveTo(68, 0); c.lineTo(68, 300)
                c.moveTo(68, 14); c.lineTo(13, 215); c.lineTo(98, 215)
                break
            case "5":
                c.moveTo(90, 13); c.lineTo(13, 13); c.lineTo(13, 165)
                c.arc(50, 165, 37, Math.PI, 2 * Math.PI, false)
                c.lineTo(87, 250)
                c.arc(50, 250, 37, 0, Math.PI, false)
                c.lineTo(13, 215)
                break
            case "6":
                c.moveTo(87, 85); c.lineTo(87, 50)
                c.arc(50, 50, 37, 0, Math.PI, true)
                c.lineTo(13, 250)
                c.arc(50, 250, 37, Math.PI, 0, true)
                c.lineTo(87, 170)
                c.arc(50, 170, 37, 0, Math.PI, true)
                break
            case "7":
                c.moveTo(6, 13); c.lineTo(87, 13); c.lineTo(36, 300)
                break
            case "8":
                capsule(c, 16, 84, 13, 146)
                capsule(c, 13, 87, 146, 287)
                break
            case "9":
                c.translate(100, 300); c.rotate(Math.PI)
                path(c, "6")
                break
            }
        }

        function stroke(c, d, width, style) {
            c.lineWidth = width
            c.strokeStyle = style
            c.beginPath(); path(c, d); c.stroke()
        }

        function bodyGrad(c, h) {
            var g = c.createLinearGradient(0, 0, 0, h)
            g.addColorStop(0.0, "rgba(255,255,255,0.72)")
            g.addColorStop(0.28, "rgba(235,240,248,0.24)")
            g.addColorStop(0.58, "rgba(110,122,142,0.24)")
            g.addColorStop(0.85, "rgba(175,184,200,0.28)")
            g.addColorStop(1.0, "rgba(255,255,255,0.52)")
            return g
        }

        function digit(c, d, x, mode) {
            var s = glass.height / 312
            c.save()
            c.translate(x, 0)
            c.scale(s, s)
            c.lineCap = "butt"
            c.lineJoin = "round"
            if (mode === "cut") {
                stroke(c, d, glass.strokeW, "#ffffff")
            } else if (mode === "body") {
                stroke(c, d, glass.strokeW, bodyGrad(c, 300))
            } else {
                // outer dark edge
                stroke(c, d, glass.strokeW, "rgba(25,32,46,0.28)")
                c.globalCompositeOperation = "destination-out"
                stroke(c, d, glass.strokeW - 2.6, "#000000")
                c.globalCompositeOperation = "source-over"

                // inner bright rim
                var r = c.createLinearGradient(0, 0, 0, 300)
                r.addColorStop(0.0, "rgba(255,255,255,0.98)")
                r.addColorStop(0.45, "rgba(255,255,255,0.52)")
                r.addColorStop(1.0, "rgba(255,255,255,0.88)")
                stroke(c, d, glass.strokeW - 2.6, r)
                c.globalCompositeOperation = "destination-out"
                stroke(c, d, glass.strokeW - 8.0, "#000000")
                c.globalCompositeOperation = "source-over"
            }
            c.restore()
        }

        function render(c, mode) {
            c.reset()
            c.translate(glass.pad, glass.pad)
            var s = glass.height / 312
            digit(c, clock.hh.charAt(0), 0, mode)
            digit(c, clock.hh.charAt(1), 118 * s, mode)
            digit(c, clock.mm.charAt(0), 298 * s, mode)
            digit(c, clock.mm.charAt(1), 416 * s, mode)
            var dots = [110, 200]
            for (var i = 0; i < 2; i++) {
                if (mode === "rim") {
                    c.beginPath()
                    c.arc(258 * s, dots[i] * s, 13.35 * s, 0, 2 * Math.PI, false)
                    c.lineWidth = 1.3 * s
                    c.strokeStyle = "rgba(25,32,46,0.28)"
                    c.stroke()
                    c.beginPath()
                    c.arc(258 * s, dots[i] * s, 11.5 * s, 0, 2 * Math.PI, false)
                    c.lineWidth = 2.4 * s
                    c.strokeStyle = "rgba(255,255,255,0.92)"
                    c.stroke()
                } else {
                    c.beginPath()
                    c.arc(258 * s, dots[i] * s, 14 * s, 0, 2 * Math.PI, false)
                    c.fillStyle = mode === "body" ? bodyGrad(c, 300 * s) : "#ffffff"
                    c.fill()
                }
            }
        }
        onWidthChanged: clock.repaint()
    }

    function repaint() {
        cut.requestPaint()
        face.requestPaint()
        rim.requestPaint()
    }

    // Keep the blurred copy aligned once the slide-in has finished
    Timer {
        interval: 1150
        running: true
        onTriggered: clock.update()
    }

    function update() {
        var now = new Date()
        hh = Qt.formatTime(now, "HH")
        mm = Qt.formatTime(now, "mm")
        dateLabel.text = now.toLocaleDateString(Qt.locale(config.Locale), "dddd, d MMMM")
        glass.spot = glass.mapToItem(root, 0, 0)
        repaint()
    }

    Timer {
        interval: 1000
        repeat: true
        running: true
        onTriggered: clock.update()
    }

    Component.onCompleted: {
        clock.update()
        intro.start()
    }
}
