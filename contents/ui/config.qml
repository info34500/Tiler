/*
    SPDX-License-Identifier: GPL-2.0-or-later
*/

import QtCore
import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

Kirigami.FormLayout {
    id: root
    twinFormLayouts: parentLayout

    property string cfg_Image
    property int cfg_Mode
    property real cfg_ScaleOverride

    ComboBox {
        Kirigami.FormData.label: i18ndc("plasma_wallpaper_io.github.info34500.tiler", "@label:listbox", "Layout:")
        model: [
            i18ndc("plasma_wallpaper_io.github.info34500.tiler", "@item:inlistbox wallpaper layout", "Tiled"),
            i18ndc("plasma_wallpaper_io.github.info34500.tiler", "@item:inlistbox wallpaper layout", "Centered tiles"),
            i18ndc("plasma_wallpaper_io.github.info34500.tiler", "@item:inlistbox wallpaper layout", "Centered tiles, fit to screen height")
        ]
        currentIndex: root.cfg_Mode
        onActivated: (index) => root.cfg_Mode = index
    }

    ComboBox {
        Kirigami.FormData.label: i18ndc("plasma_wallpaper_io.github.info34500.tiler", "@label:listbox", "Display scale:")
        readonly property var values: [0, 1, 1.25, 1.5, 1.75, 2, 2.5, 3]
        model: values.map(v => v === 0
            ? i18ndc("plasma_wallpaper_io.github.info34500.tiler", "@item:inlistbox display scale", "Automatic")
            : i18ndc("plasma_wallpaper_io.github.info34500.tiler", "@item:inlistbox percentage", "%1%", Math.round(v * 100)))
        currentIndex: Math.max(0, values.indexOf(root.cfg_ScaleOverride))
        onActivated: (index) => root.cfg_ScaleOverride = values[index]
    }

    Button {
        Kirigami.FormData.label: i18ndc("plasma_wallpaper_io.github.info34500.tiler", "@label", "Image:")
        text: i18ndc("plasma_wallpaper_io.github.info34500.tiler", "@action:button", "Select Image…")
        visible: !root.cfg_Image
        onClicked: fileDialog.open()
    }

    Button {
        Kirigami.FormData.label: i18ndc("plasma_wallpaper_io.github.info34500.tiler", "@label", "Image:")
        Accessible.name: i18ndc("plasma_wallpaper_io.github.info34500.tiler", "@action:button", "Select Image…")
        visible: !!root.cfg_Image
        icon.source: root.cfg_Image
        icon.width: Kirigami.Units.gridUnit * 8
        icon.height: Kirigami.Units.gridUnit * 5
        ToolTip.text: root.cfg_Image
        ToolTip.visible: hovered
        ToolTip.delay: Kirigami.Units.toolTipDelay
        onClicked: fileDialog.open()
    }

    Label {
        Layout.maximumWidth: Kirigami.Units.gridUnit * 22
        wrapMode: Text.WordWrap
        opacity: 0.7
        text: i18ndc("plasma_wallpaper_io.github.info34500.tiler", "@info", "Tiles are shown pixel for pixel (1 image pixel = 1 screen pixel), whatever the display scaling. “Fit to screen height” resizes the image to the screen height, for phone wallpapers. Keep “Automatic” unless the tiles look wrongly sized.")
    }

    FileDialog {
        id: fileDialog
        currentFolder: StandardPaths.standardLocations(StandardPaths.PicturesLocation)[0]
        fileMode: FileDialog.OpenFile
        nameFilters: [i18ndc("plasma_wallpaper_io.github.info34500.tiler", "@item:inlistbox file filter", "Images (%1)",
                            "*.png *.jpg *.jpeg *.webp *.avif *.heif *.bmp *.tif *.tiff *.gif")]
        title: i18ndc("plasma_wallpaper_io.github.info34500.tiler", "@title:window", "Open Image")
        onAccepted: root.cfg_Image = selectedFile
    }
}
