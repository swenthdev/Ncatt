#!/usr/bin/env python3
"""Generate Ncatt's logo SVGs (a Neovim-style gem with cat ears, an N carved
through it). Same visual language as weckt's logo: plain filled paths, round
corners, a Catppuccin gradient and a rounded-stroke lowercase wordmark.

Dev-only tool, needs shapely:  python3 -m venv v && v/bin/pip install shapely
Usage: gen-logo.py <out-dir>
Writes ncatt-icon.svg, ncatt-icon-color.svg, ncatt-logo.svg, ncatt-logo-color.svg.
Monochrome files are pure #000000 so they can be tinted; everything is plain
filled paths (SVG Tiny safe: no masks, filters or CSS).
"""
import math
import sys

from shapely import affinity
from shapely.geometry import LineString, Polygon
from shapely.ops import unary_union

GRAD = ("#a6e3a1", "#89b4fa")  # Catppuccin green -> blue (Neovim's colours)
WORD = "#89b4fa"


def rounded(poly, r):
    """Round the convex corners of a polygon."""
    return poly.buffer(-r, quad_segs=32).buffer(r, quad_segs=32)


def mark():
    # Neovim-like gem: a hexagon with vertical sides.
    gem = rounded(Polygon([(20, 42), (50, 28), (80, 42), (80, 77), (50, 93), (20, 77)]), 7)

    # Cat ears as separate petals, split from the gem by a thin gap (like the
    # side petals of weckt's lotus).
    ear_l = rounded(Polygon([(17, 50), (21, 8), (47, 33)]), 4)
    ear_r = affinity.scale(ear_l, -1, 1, origin=(50, 0))
    ears = unary_union([ear_l, ear_r]).difference(gem.buffer(3.2, quad_segs=32))

    # The N, carved through the gem like weckt's wave: its first stroke runs
    # past the bottom edge, so the cut opens the shape.
    n = LineString([(36, 98), (36, 58), (64, 82), (64, 52)])
    cut = n.buffer(5.0, quad_segs=24, cap_style="round", join_style="round")

    # Two cat-slit eyes above the N.
    eye = rounded(Polygon([(0, -5.5), (2.8, 0), (0, 5.5), (-2.8, 0)]), 0.7)
    eyes = unary_union([affinity.translate(eye, 41, 43), affinity.translate(eye, 59, 43)])

    return unary_union([gem.difference(cut).difference(eyes), ears]).buffer(0)


def arc(cx, cy, r, a0, a1, k=64):
    return [(cx + r * math.cos(math.radians(a0 + (a1 - a0) * i / k)),
             cy + r * math.sin(math.radians(a0 + (a1 - a0) * i / k))) for i in range(k + 1)]


def wordmark(width=2.5):
    strokes = [
        [(0, 110), (0, 92)], [(0, 99)] + arc(7, 99, 7, 180, 360) + [(14, 110)],   # n
        arc(32, 101, 9.5, -45, -315),                                              # c
        arc(56, 101, 9, 0, 360), [(65, 92), (65, 110)],                            # a
        [(78, 82), (78, 104)] + arc(84, 104, 6, 180, 90) + [(86, 110)],            # t
        [(73, 92), (85, 92)],
        [(96, 82), (96, 104)] + arc(102, 104, 6, 180, 90) + [(104, 110)],          # t
        [(91, 92), (103, 92)],
    ]
    return unary_union([LineString(s).buffer(width, quad_segs=24, join_style="round") for s in strokes])


def fit(g, size, cx, cy):
    x0, y0, x1, y1 = g.bounds
    k = size / max(x1 - x0, y1 - y0)
    g = affinity.scale(g, k, k, origin=(x0, y0))
    x0, y0, x1, y1 = g.bounds
    return affinity.translate(g, cx - (x0 + x1) / 2, cy - (y0 + y1) / 2)


def d(geom):
    out = []
    for g in getattr(geom, "geoms", [geom]):
        g = g.simplify(0.03, preserve_topology=True)
        for ring in [g.exterior, *g.interiors]:
            c = list(ring.coords)[:-1]
            out.append("M" + "L".join(f"{x:.2f} {y:.2f}" for x, y in c) + "Z")
    return "".join(out)


def svg(vb, body, defs=""):
    x, y, w, h = vb
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="{x:g} {y:g} {w:g} {h:g}" '
            f'width="{w:g}" height="{h:g}">{defs}{body}</svg>\n')


def grad(y0, y1):
    return (f'<defs><linearGradient id="g" x1="0" y1="{y0:.1f}" x2="0" y2="{y1:.1f}" gradientUnits="userSpaceOnUse">'
            f'<stop offset="0" stop-color="{GRAD[0]}"/><stop offset="1" stop-color="{GRAD[1]}"/></linearGradient></defs>')


def main(out):
    icon = fit(mark(), 88, 50, 50)
    ib = icon.bounds
    path = lambda g, fill: f'<path fill="{fill}" fill-rule="evenodd" d="{d(g)}"/>'

    open(f"{out}/ncatt-icon.svg", "w").write(svg((0, 0, 100, 100), path(icon, "#000000")))
    open(f"{out}/ncatt-icon-color.svg", "w").write(svg((0, 0, 100, 100), path(icon, "url(#g)"), grad(ib[1], ib[3])))

    lm = fit(mark(), 64, 60, 36)
    wm = wordmark()
    wx0, wy0, wx1, wy1 = wm.bounds
    wm = affinity.translate(wm, 60 - (wx0 + wx1) / 2, lm.bounds[3] + 12 - wy0)
    x0, y0, x1, y1 = unary_union([lm, wm]).bounds
    vb = (round(x0 - 4, 1), round(y0 - 4, 1), round(x1 - x0 + 8, 1), round(y1 - y0 + 8, 1))
    lb = lm.bounds
    open(f"{out}/ncatt-logo.svg", "w").write(svg(vb, path(lm, "#000000") + path(wm, "#000000")))
    open(f"{out}/ncatt-logo-color.svg", "w").write(svg(vb, path(lm, "url(#g)") + path(wm, WORD), grad(lb[1], lb[3])))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else ".")
