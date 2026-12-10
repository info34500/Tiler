# Tiler

A KDE Plasma 6 wallpaper plugin that **fixes the resolution bug of Plasma's
Tiled wallpaper** (*En mosaïque* in French).

## The bug

With display scaling enabled (125 %, 150 %, 200 %…), Plasma's Tiled wallpaper
enlarges every tile by the scaling factor: at 150 %, a 1920×1080 tile is shown
2880×1620 pixels on screen, blurry and too big. Display scaling should make the
interface bigger, not resample your wallpaper.

## What Tiler does

- **Tiles shown pixel for pixel**: 1 image pixel = 1 physical screen pixel,
  whatever the resolution and the scaling.
- **Fit to screen height**: the image is resized to the screen height (aspect
  ratio kept), then tiled with one tile centered. Useful for portrait phone
  wallpapers.

Layouts: **Tiled**, **Centered tiles**, **Centered tiles, fit to screen height**.

The scaling is detected automatically for each screen; a manual override is
available. The interface is translated into English, French, German, Spanish,
Italian and Brazilian Portuguese.

## Install

Download `tiler-1.0.0.tar.gz` from the
[Releases page](https://github.com/info34500/Tiler/releases), then:

```bash
kpackagetool6 -t Plasma/Wallpaper -i tiler-1.0.0.tar.gz
```

Then: right-click the desktop → *Configure Desktop and Wallpaper…* →
Wallpaper type: **Tiler**.

Update: `kpackagetool6 -t Plasma/Wallpaper -u tiler-1.0.0.tar.gz`, then restart
Plasma (`systemctl --user restart plasma-plasmashell`), otherwise the old
version stays loaded.

Uninstall: `kpackagetool6 -t Plasma/Wallpaper -r io.github.info34500.tiler`

## Translations

Sources are in `po/`. To add a language, copy the `.pot` template to
`po/<lang>.po`, translate it, then run `po/build_translations.sh`.

## Requirements

Plasma 6 (tested on Plasma 6.8, Wayland, Fedora).

## License

GPL-2.0-or-later — see [LICENSE](LICENSE).

---

# Tiler (français)

Plugin de fond d'écran pour KDE Plasma 6 qui **corrige le bug de résolution du
fond d'écran « En mosaïque »** : avec une mise à l'échelle (125 %, 150 %…), les
motifs sont agrandis. Tiler les affiche pixel pour pixel, et ajoute une mosaïque
ajustée à la hauteur de l'écran, pratique pour les fonds d'écran de téléphone.

```bash
kpackagetool6 -t Plasma/Wallpaper -i tiler-1.0.0.tar.gz
```

Puis clic droit sur le bureau → *Configurer le bureau et le fond d'écran…* →
Type de fond d'écran : **Tiler**.
