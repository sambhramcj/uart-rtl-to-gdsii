#!/usr/bin/env python3
"""Render a GDS layout to PNG (headless) using the klayout Python package.

Usage: render_layout.py LAYOUT.gds OUT.png [--size 1600] [--only met1 met2 ...]
Install once:  pip install klayout
"""
import argparse
import klayout.db as db
import klayout.lay as lay

# SKY130 layer/datatype -> (name, RGB colour, fill pattern index)
LAYERS = [
    ((64, 20), "nwell",   0x8E6BBF, 1),
    ((65, 20), "diff",    0x2E8B57, 3),
    ((66, 20), "poly",    0xD62728, 3),
    ((67, 20), "li1",     0xFF9F1C, 3),
    ((68, 20), "met1",    0x3B8EDB, 3),
    ((69, 20), "met2",    0xF2E04D, 3),
    ((70, 20), "met3",    0x17BECF, 3),
    ((71, 20), "met4",    0xE377C2, 3),
    ((72, 20), "met5",    0x9CCC65, 3),
    ((235, 4), "outline", 0xFFFFFF, 1),
]

ap = argparse.ArgumentParser()
ap.add_argument("gds")
ap.add_argument("png")
ap.add_argument("--size", type=int, default=1600)
ap.add_argument("--only", nargs="*", help="draw only these layer names, e.g. --only met1 met2")
a = ap.parse_args()

ly = db.Layout()
ly.read(a.gds)
top = ly.top_cell()
bbox = top.dbbox()
aspect = bbox.height() / bbox.width()

view = lay.LayoutView()
view.load_layout(a.gds, True)
view.max_hier()
view.set_config("background-color", "#101418")
view.set_config("grid-visible", "false")
view.set_config("text-visible", "false")

# replace the automatic layer list with a curated one
view.clear_layers()
want = set(a.only) if a.only else None
for (l, d), name, rgb, pat in LAYERS:
    if want is not None and name not in want:
        continue
    n = view.insert_layer(view.end_layers())
    n.source = f"{l}/{d}@1"
    n.name = name
    n.fill_color = rgb
    n.frame_color = rgb
    n.dither_pattern = pat
    n.width = 1
    n.visible = True
view.zoom_fit()
view.save_image(a.png, a.size, max(200, int(a.size * aspect)))
print(f"wrote {a.png}  ({a.size} px wide, die {bbox.width():.1f} x {bbox.height():.1f} um)")
