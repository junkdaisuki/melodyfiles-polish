#!/usr/bin/env python3
"""Regenerate launcher icons from ic_launcher_master.png (run 109).

Measured proportions (HSV pixel measurement, cross-checked via folder and badge):
- Reference icon (user photo, F badge): folder width = 0.734 of plate width,
  badge width = 0.441 of plate; margins L=0.126 R=0.140 T=0.143 B=0.212 (of plate w).
- Master artwork: folder width = 0.757 of canvas, badge = 0.453 of canvas.
- v102 render on the user's launcher: folder = 0.840 of the visible plate
  (adaptive foreground was 78% of the 108dp canvas; the launcher effectively
  shows the central ~70.3% of the canvas).

Targets:
- Legacy PNGs: white plate canvas (rounded rect, r=23.5%) with the master
  composited at 96.96% centered -> folder = 0.757*0.9696 = 0.734 of plate.
- Adaptive foreground: master at 68.2% of the canvas centered
  (= 78% * 0.734/0.840) -> folder renders at 0.734 of the visible plate
  on the user's launcher, and stays inside the safe zone under circle masks.
"""
from PIL import Image, ImageDraw
import os

HERE = os.path.dirname(os.path.abspath(__file__))
MASTER = Image.open(os.path.join(HERE, 'ic_launcher_master.png')).convert('RGBA')
RES = os.path.join(HERE, '..', 'decoded', 'res')

LEGACY_SCALE = 0.9696   # master fraction of legacy canvas
FG_SCALE = 0.682        # master fraction of adaptive foreground canvas
RADIUS_FRAC = 0.235     # plate corner radius, as in run 108's master mask

def paste_center(base, art, scale):
    S = base.size[0]
    n = max(1, round(S * scale))
    a = art.resize((n, n), Image.LANCZOS)
    off = (S - n) // 2
    base.alpha_composite(a, (off, off))
    return base

def legacy(size):
    plate = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    d = ImageDraw.Draw(plate)
    r = RADIUS_FRAC * size
    d.rounded_rectangle([0, 0, size - 1, size - 1], radius=r, fill=(255, 255, 255, 255))
    return paste_center(plate, MASTER, LEGACY_SCALE)

def foreground(size):
    canvas = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    return paste_center(canvas, MASTER, FG_SCALE)

DENS = [('mdpi', 48, 108), ('hdpi', 72, 162), ('xhdpi', 96, 216),
        ('xxhdpi', 144, 324), ('xxxhdpi', 192, 432)]
for name, leg, fg in DENS:
    legacy(leg).save(os.path.join(RES, f'mipmap-{name}', 'ic_launcher.png'))
    foreground(fg).save(os.path.join(RES, f'mipmap-{name}', 'ic_launcher_foreground.png'))
    print(f'{name}: legacy {leg}px (art {LEGACY_SCALE:.4f}), foreground {fg}px (art {FG_SCALE:.3f})')
print('done')
