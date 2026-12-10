/*
    SPDX-License-Identifier: GPL-2.0-or-later

    Tiler — a fixed "Tiled" wallpaper for KDE Plasma 6.

    Plasma's own Tiled wallpaper treats one image pixel as one LOGICAL pixel, so
    with display scaling (125 %, 150 %…) every tile is enlarged. Tiler shows
    tiles pixel for pixel (1 image pixel = 1 physical screen pixel), whatever
    the resolution and the scaling, and adds a fit-to-screen-height mode for
    portrait phone wallpapers.

    How it works: tiles are laid out in a container sized in PHYSICAL pixels
    (logical size × scale), which is then shrunk by 1/scale. The compositor
    scales it back up by ×scale, so both factors cancel out.
*/

import QtQuick
import QtQuick.Window
import org.kde.plasma.plasmoid

WallpaperItem {
    id: root

    // Real (fractional) scale of the window showing this wallpaper. Each screen
    // has its own wallpaper window, so multi-screen setups with different
    // scales work. Screen.devicePixelRatio is NOT usable: on Wayland it is
    // rounded up to an integer (2 instead of 1.5).
    // root.width/height are read so the value is re-evaluated whenever the
    // screen geometry or scale changes.
    readonly property real windowScale: {
        void root.width; void root.height;
        const w = root.Window.window;
        return (w && w.devicePixelRatio > 0) ? w.devicePixelRatio : 1;
    }
    readonly property real dpr: root.configuration.ScaleOverride > 0
                                ? root.configuration.ScaleOverride : windowScale

    // 0 = tiled, 1 = centered tiles, 2 = centered tiles fit to screen height
    readonly property int mode: root.configuration.Mode
    readonly property bool centered: mode === 1 || mode === 2
    // Fit-height mode resamples the image (smoothly) so its height matches the
    // physical screen height, keeping its aspect ratio: handy for portrait
    // phone wallpapers. The other modes stay strictly 1:1.
    readonly property bool fitHeight: mode === 2
    readonly property bool isGif: String(root.configuration.Image).toLowerCase().endsWith(".gif")

    onOpenUrlRequested: (url) => {
        root.configuration.Image = url;
        root.configuration.writeConfig();
    }

    Rectangle {
        anchors.fill: parent
        color: "black"
    }

    // Container measured in physical pixels
    Item {
        id: physical
        width: Math.round(root.width * root.dpr)
        height: Math.round(root.height * root.dpr)
        scale: 1 / root.dpr
        transformOrigin: Item.TopLeft
        clip: true

        // Native image size, in pixels
        readonly property int nativeW: img.sourceW
        readonly property int nativeH: img.sourceH

        // Fit-height zoom factor (1 = native pixels)
        readonly property real zoom: root.fitHeight && nativeH > 0 ? height / nativeH : 1

        // Layout area in image-pixel units (= physical pixels when zoom is 1)
        Item {
            id: area
            width: physical.width / physical.zoom
            height: physical.height / physical.zoom
            scale: physical.zoom
            transformOrigin: Item.TopLeft

            // Offset of the first tile so that one tile is centered.
            // Integer when zoom is 1 → no half-pixel blur in 1:1 modes.
            function tileOffset(size, tile) {
                if (!root.centered || tile <= 0) return 0;
                const c = root.fitHeight ? (size - tile) / 2 : Math.floor((size - tile) / 2);
                return -(tile - ((c % tile) + tile) % tile);
            }
            readonly property real offX: tileOffset(width, physical.nativeW)
            readonly property real offY: tileOffset(height, physical.nativeH)

            Loader {
                id: img
                readonly property int sourceW: item ? item.implicitWidth : 0
                readonly property int sourceH: item ? item.implicitHeight : 0

                x: area.offX
                y: area.offY
                width: area.width - area.offX
                height: area.height - area.offY

                active: String(root.configuration.Image) !== ""
                sourceComponent: root.isGif ? animatedComp : staticComp
            }
        }

        Component {
            id: staticComp
            Image {
                source: root.configuration.Image
                fillMode: Image.Tile
                horizontalAlignment: Image.AlignLeft
                verticalAlignment: Image.AlignTop
                // 1:1 modes: nearest-neighbour sampling, crisp. Fit height: smooth resampling.
                smooth: root.fitHeight
                mipmap: root.fitHeight
                autoTransform: true
                asynchronous: true
                cache: false
            }
        }
        Component {
            id: animatedComp
            AnimatedImage {
                source: root.configuration.Image
                fillMode: Image.Tile
                horizontalAlignment: Image.AlignLeft
                verticalAlignment: Image.AlignTop
                smooth: root.fitHeight
                mipmap: root.fitHeight
                cache: false
            }
        }
    }
}
