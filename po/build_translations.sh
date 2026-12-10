#!/usr/bin/env bash
# Compile every po/<lang>.po into contents/locale/<lang>/LC_MESSAGES/*.mo
# To add a language: copy plasma_wallpaper_io.github.info34500.tiler.pot to <lang>.po,
# translate it, then run this script.
set -euo pipefail
cd "$(dirname "$0")"
domain=plasma_wallpaper_io.github.info34500.tiler
for po in *.po; do
    lang=${po%.po}
    dir=../contents/locale/$lang/LC_MESSAGES
    mkdir -p "$dir"
    msgfmt --check -o "$dir/$domain.mo" "$po"
    echo "compiled $lang"
done
