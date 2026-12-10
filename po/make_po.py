#!/usr/bin/env python3
"""Generate the .po translation files from the table below, then compile them
with ./build_translations.sh. Translators can also edit the .po files directly."""
import os

INFO = ("Tiles are shown pixel for pixel (1 image pixel = 1 screen pixel), whatever the display scaling. "
        "“Fit to screen height” resizes the image to the screen height, for phone wallpapers. "
        "Keep “Automatic” unless the tiles look wrongly sized.")

# (context, source) -> {lang: translation}
T = {
    ("@label:listbox", "Layout:"): dict(
        fr="Disposition :", de="Anordnung:", es="Disposición:", it="Disposizione:", pt_BR="Disposição:"),
    ("@item:inlistbox wallpaper layout", "Tiled"): dict(
        fr="Mosaïque", de="Gekachelt", es="En mosaico", it="Affiancato", pt_BR="Mosaico"),
    ("@item:inlistbox wallpaper layout", "Centered tiles"): dict(
        fr="Mosaïque centrée", de="Zentriert gekachelt", es="Mosaico centrado",
        it="Affiancato centrato", pt_BR="Mosaico centralizado"),
    ("@item:inlistbox wallpaper layout", "Centered tiles, fit to screen height"): dict(
        fr="Mosaïque centrée, ajustée à la hauteur", de="Zentriert gekachelt, an Bildschirmhöhe angepasst",
        es="Mosaico centrado, ajustado a la altura", it="Affiancato centrato, adattato all'altezza",
        pt_BR="Mosaico centralizado, ajustado à altura"),
    ("@label:listbox", "Display scale:"): dict(
        fr="Échelle de l'écran :", de="Bildschirmskalierung:", es="Escala de pantalla:",
        it="Scala dello schermo:", pt_BR="Escala da tela:"),
    ("@item:inlistbox display scale", "Automatic"): dict(
        fr="Automatique", de="Automatisch", es="Automático", it="Automatica", pt_BR="Automática"),
    ("@item:inlistbox percentage", "%1%"): dict(
        fr="%1 %", de="%1 %", es="%1 %", it="%1%", pt_BR="%1%"),
    ("@label", "Image:"): dict(
        fr="Image :", de="Bild:", es="Imagen:", it="Immagine:", pt_BR="Imagem:"),
    ("@action:button", "Select Image…"): dict(
        fr="Choisir une image…", de="Bild auswählen …", es="Seleccionar imagen…",
        it="Seleziona immagine…", pt_BR="Selecionar imagem…"),
    ("@info", INFO): dict(
        fr="Les motifs sont affichés pixel pour pixel (1 pixel de l'image = 1 pixel de l'écran), quelle que soit la mise à l'échelle. "
           "« Ajustée à la hauteur » redimensionne l'image à la hauteur de l'écran, pour les fonds d'écran de téléphone. "
           "Laissez « Automatique » sauf si la taille des motifs semble incorrecte.",
        de="Kacheln werden Pixel für Pixel angezeigt (1 Bildpixel = 1 Bildschirmpixel), unabhängig von der Skalierung. "
           "„An Bildschirmhöhe angepasst“ passt das Bild an die Bildschirmhöhe an, für Handy-Hintergründe. "
           "Belassen Sie „Automatisch“, außer die Kacheln wirken falsch skaliert.",
        es="Las teselas se muestran píxel a píxel (1 píxel de imagen = 1 píxel de pantalla), sea cual sea el escalado. "
           "«Ajustado a la altura» adapta la imagen a la altura de la pantalla, para fondos de móvil. "
           "Deje «Automático» salvo que el tamaño de las teselas parezca incorrecto.",
        it="Le tessere sono mostrate pixel per pixel (1 pixel dell'immagine = 1 pixel dello schermo), qualunque sia il ridimensionamento. "
           "«Adattato all'altezza» ridimensiona l'immagine all'altezza dello schermo, per gli sfondi del telefono. "
           "Lascia «Automatica» a meno che la dimensione delle tessere non sembri errata.",
        pt_BR="Os blocos são exibidos pixel a pixel (1 pixel da imagem = 1 pixel da tela), qualquer que seja a escala. "
              "“Ajustado à altura” redimensiona a imagem para a altura da tela, para papéis de parede de celular. "
              "Deixe “Automática” a menos que o tamanho dos blocos pareça incorreto."),
    ("@item:inlistbox file filter", "Images (%1)"): dict(
        fr="Images (%1)", de="Bilder (%1)", es="Imágenes (%1)", it="Immagini (%1)", pt_BR="Imagens (%1)"),
    ("@title:window", "Open Image"): dict(
        fr="Ouvrir une image", de="Bild öffnen", es="Abrir imagen", it="Apri immagine", pt_BR="Abrir imagem"),
}

def q(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'

here = os.path.dirname(os.path.abspath(__file__))
for lang in ["fr", "de", "es", "it", "pt_BR"]:
    out = [
        'msgid ""', 'msgstr ""',
        q("Project-Id-Version: tiler 1.0.0\\n").replace("\\\\n", "\\n"),
        q(f"Language: {lang}\\n").replace("\\\\n", "\\n"),
        q("MIME-Version: 1.0\\n").replace("\\\\n", "\\n"),
        q("Content-Type: text/plain; charset=UTF-8\\n").replace("\\\\n", "\\n"),
        q("Content-Transfer-Encoding: 8bit\\n").replace("\\\\n", "\\n"),
        "",
    ]
    for (ctx, src), tr in T.items():
        out += [f"msgctxt {q(ctx)}", f"msgid {q(src)}", f"msgstr {q(tr[lang])}", ""]
    with open(os.path.join(here, f"{lang}.po"), "w", encoding="utf-8") as f:
        f.write("\n".join(out))
    print("wrote", lang + ".po")
