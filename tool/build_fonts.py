"""Builds the app's and the website's font files from the originals.

    python3 -m venv venv && venv/bin/pip install fonttools brotli
    venv/bin/python tool/build_fonts.py 'Fredoka[wdth,wght].ttf' \
        'DynaPuff[wdth,wght].ttf'

The originals are ofl/fredoka and ofl/dynapuff in github.com/google/fonts.
Fredoka is for all text: the app gets one file per weight, the website one file
holding every weight, both with only the Latin letters, digits and signs that
every app language uses. DynaPuff only writes the names "Coba Lagi" and "Koba",
so it keeps just their letters.
"""

import sys
from pathlib import Path

from fontTools import subset
from fontTools.ttLib import TTFont
from fontTools.varLib.instancer import instantiateVariableFont

ROOT = Path(__file__).resolve().parent.parent
LETTERS = [*range(0x20, 0x7F), *range(0xA0, 0x250)]
SIGNS = [ord(c) for c in "–—‘’‚“”„•…€™−"]
NAMES = [ord(c) for c in sorted(set("Coba Lagi Koba"))]


def build(source, axes, target, flavor=None, letters=LETTERS + SIGNS):
    font = instantiateVariableFont(TTFont(source), {"wdth": 100, **axes})
    if "wght" in axes:
        font["OS/2"].usWeightClass = axes["wght"]
    options = subset.Options()
    options.layout_features = ["*"]
    options.name_IDs = ["*"]
    subsetter = subset.Subsetter(options)
    subsetter.populate(unicodes=letters)
    subsetter.subset(font)
    font.flavor = flavor
    target.parent.mkdir(parents=True, exist_ok=True)
    font.save(target)
    print(target.relative_to(ROOT), target.stat().st_size // 1024, "KB")


if __name__ == "__main__":
    for weight in (400, 500, 600, 700):
        build(sys.argv[1], {"wght": weight}, ROOT / f"assets/fonts/Fredoka-{weight}.ttf")
    build(sys.argv[1], {}, ROOT / "website/fonts/fredoka.woff2", "woff2")
    bold = {"wght": 700}
    build(sys.argv[2], bold, ROOT / "assets/fonts/DynaPuff-names.ttf", letters=NAMES)
    build(sys.argv[2], bold, ROOT / "website/fonts/dynapuff-names.woff2", "woff2", NAMES)
