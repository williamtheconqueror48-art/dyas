#!/usr/bin/env python3
"""DYAS featured/OG image: the real Goldbach comet as chalk on a deep
ink-blue blackboard, 1200x630. Points computed here by sieve to 80,000 —
the art is the data. Gold = multiples of 3 (upper band), sky = the rest.
A prime pair (47 + 53 = 100) is circled in chalk."""
from PIL import Image, ImageDraw, ImageFont
import math, os

SERIF = "/usr/share/fonts/truetype/dejavu/DejaVuSerif.ttf"
SERIF_B = "/usr/share/fonts/truetype/dejavu/DejaVuSerif-Bold.ttf"
MONO = "/usr/share/fonts/truetype/noto/NotoMono-Regular.ttf"
BOARD = (11, 18, 38)
CHALK = (242, 234, 216)
DIM = (170, 176, 196)
GOLD = (232, 197, 71)
SKY = (125, 211, 252)

def comet(limit=80000):
    is_p = bytearray(b"\x01") * (limit + 1)
    is_p[0:2] = b"\x00\x00"
    for p in range(2, int(limit ** .5) + 1):
        if is_p[p]:
            is_p[p*p::p] = b"\x00" * len(is_p[p*p::p])
    primes = [i for i in range(2, limit + 1) if is_p[i]]
    r = [0] * (limit + 1)
    for i, p in enumerate(primes):
        for q in primes[i:]:
            if p + q > limit: break
            r[p + q] += 1
    return [(n, r[n]) for n in range(4, limit + 1, 2)], max(r)

def tracked(d, xy, text, font, fill, tracking):
    x, y = xy
    for ch in text:
        d.text((x, y), ch, font=font, fill=fill)
        x += d.textlength(ch, font=font) + tracking
    return x - tracking

def make(path, w=1200, h=630):
    img = Image.new("RGB", (w, h), BOARD)
    d = ImageDraw.Draw(img, "RGBA")
    # faint blackboard grid
    for gx in range(0, w, 60):
        d.line([(gx, 0), (gx, h)], fill=(242, 234, 216, 12), width=1)
    for gy in range(0, h, 60):
        d.line([(0, gy), (w, gy)], fill=(242, 234, 216, 12), width=1)
    # comet, lower-right field
    pts, rmax = comet()
    x0, x1, y0, y1 = 470, 1150, 150, 560   # plot box
    nmax = pts[-1][0]
    for n, rn in pts:
        x = x0 + (n / nmax) * (x1 - x0)
        y = y1 - (rn / (rmax * 1.05)) * (y1 - y0)
        col = GOLD if n % 3 == 0 else SKY
        d.ellipse([x - 1.6, y - 1.6, x + 1.6, y + 1.6], fill=col + (190,))
    # axes
    d.line([(x0, y1), (x1, y1)], fill=CHALK + (120,), width=1)
    d.line([(x0, y0), (x0, y1)], fill=CHALK + (120,), width=1)
    small_mono = ImageFont.truetype(MONO, 19)
    d.text((x1 - 250, y1 + 12), "n up to 80,000", font=small_mono, fill=DIM)
    d.text((x0 - 8, y0 - 34), "r(n)", font=small_mono, fill=DIM)
    # wordmark block, left
    greek = ImageFont.truetype(SERIF, 52)
    title = ImageFont.truetype(SERIF_B, 128)
    sub = ImageFont.truetype(MONO, 27)
    d.text((64, 78), "δυάς", font=greek, fill=GOLD)
    tracked(d, (60, 148), "DYAS", title, CHALK, 18)
    d.line([(66, 312), (246, 312)], fill=GOLD, width=3)
    d.text((64, 338), "EVERY EVEN NUMBER", font=sub, fill=CHALK)
    d.text((64, 378), "A PAIR OF PRIMES", font=sub, fill=CHALK)
    d.text((64, 436), "GOLDBACH, MADE CHECKABLE", font=ImageFont.truetype(MONO, 21), fill=DIM)
    # circled prime pair, chalk
    cx, cy, rad = 150, 540, 44
    for i, (num, dx) in enumerate([("47", -86), ("53", 86)]):
        d.ellipse([cx + dx - rad, cy - rad, cx + dx + rad, cy + rad], outline=CHALK + (230,), width=3)
        f = ImageFont.truetype(SERIF_B, 40)
        d.text((cx + dx - d.textlength(num, font=f) / 2, cy - 26), num, font=f, fill=CHALK)
    d.line([(cx - 86 + rad, cy), (cx + 86 - rad, cy)], fill=GOLD, width=3)
    d.text((cx - 10, cy - 58), "+", font=ImageFont.truetype(SERIF_B, 36), fill=GOLD)
    d.text((cx + 140, cy - 16), "= 100", font=ImageFont.truetype(SERIF, 34), fill=DIM)
    # hairline frame
    d.rectangle([22, 22, w - 23, h - 23], outline=(242, 234, 216, 70), width=1)
    img.save(path)
    print("wrote", path, img.size)

if __name__ == "__main__":
    root = os.path.join(os.path.dirname(__file__), "..")
    make(os.path.join(root, "public", "og.png"))
    make(os.path.join(root, "featured.png"))
