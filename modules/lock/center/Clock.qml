pragma ComponentBehavior: Bound

import QtQuick
import Caelestia.Config
import Caelestia.I18n
import Caelestia.Scheme
import qs.components
import qs.services

Item {
    id: root

    required property real centerScale

    // one font for hours, colon and minutes; raise width() to make the digits wider
    readonly property font digitFont: Tokens.font.headline.builders.large.scale(7 * root.centerScale).width(30).build()
    readonly property real gap: Tokens.spacing.small

    // x of the colon's visible left edge, so the colon sits dead centre
    readonly property real colonLeft: (implicitWidth - colonMetrics.tightBoundingRect.width) / 2
    readonly property real colonRight: colonLeft + colonMetrics.tightBoundingRect.width

    function calcTopOff(metrics: TextMetrics): real {
        return metrics.tightBoundingRect.y - metrics.boundingRect.y;
    }

    // the two digit slots are sized from "00", so the colon never moves when digits change
    implicitWidth: slotMetrics.tightBoundingRect.width * 2 + colonMetrics.tightBoundingRect.width + gap * 2
    implicitHeight: slotMetrics.tightBoundingRect.height

    TextMetrics {
        id: slotMetrics

        text: "00"
        font: root.digitFont
    }

    TextMetrics {
        id: colonMetrics

        text: ":"
        font: root.digitFont
    }

    StyledText {
        id: hours

        // right edge of the hour digits sits `gap` left of the colon
        x: root.colonLeft - root.gap - hourMetrics.tightBoundingRect.x - hourMetrics.tightBoundingRect.width
        y: -root.calcTopOff(slotMetrics)
        text: Time.hourStr
        color: Colours.palette.primary
        font: root.digitFont

        TextMetrics {
            id: hourMetrics

            text: hours.text
            font: hours.font
        }
    }

    StyledText {
        id: colon

        x: root.colonLeft - colonMetrics.tightBoundingRect.x
        y: (root.implicitHeight - colonMetrics.tightBoundingRect.height) / 2 - root.calcTopOff(colonMetrics)
        text: ":"
        color: Colours.palette.onSurface
        font: root.digitFont
    }

    StyledText {
        id: minutes

        // left edge of the minute digits sits `gap` right of the colon
        x: root.colonRight + root.gap - minuteMetrics.tightBoundingRect.x
        y: -root.calcTopOff(slotMetrics)
        text: Time.minuteStr
        color: Colours.palette.secondary
        font: root.digitFont

        TextMetrics {
            id: minuteMetrics

            text: minutes.text
            font: minutes.font
        }
    }

    // AM/PM hangs off the right edge and is not part of implicitWidth
    // Loader {
    //     anchors.left: parent.right
    //     anchors.leftMargin: Tokens.spacing.medium
    //     y: root.implicitHeight - implicitHeight
    //
    //     active: Units.twelveHourClock
    //     asynchronous: true
    //
    //     sourceComponent: StyledRect {
    //         color: Colours.tPalette.surfaceContainerHigh
    //         radius: Tokens.rounding.small
    //
    //         implicitWidth: amPmMetrics.tightBoundingRect.width + Tokens.padding.large * 2
    //         implicitHeight: amPmMetrics.tightBoundingRect.height + Tokens.padding.large * 2
    //
    //         StyledText {
    //             id: amPm
    //
    //             anchors.centerIn: parent
    //             width: amPmMetrics.tightBoundingRect.width
    //             height: amPmMetrics.tightBoundingRect.height
    //             transform: Translate {
    //                 x: -amPmMetrics.tightBoundingRect.x
    //                 y: -root.calcTopOff(amPmMetrics)
    //             }
    //
    //             text: Time.amPmStr
    //             color: Colours.palette.onSurface
    //             font: Tokens.font.headline.builders.small.scale(2 * root.centerScale).width(30).build()
    //
    //             TextMetrics {
    //                 id: amPmMetrics
    //
    //                 text: amPm.text
    //                 font: amPm.font
    //             }
    //         }
    //     }
    // }
}
