#!/usr/bin/env python3
"""DYAS featured/OG image (1200x630): weighted Goldbach correlation
formula G_phi(N) = (1/N) sum_{n+m=N, (nm,N)=1} Lambda(n)Lambda(m)
phi(n/N)phi(m/N), white on pitch black (#000).
Source: docs/formula-source.jpg (supplied 13 Dec 2026). Tiny white
borders stripped, JPEG noise cleaned to pure black, formula scaled up
centred, aspect preserved. Writes public/og.png, public/featured.png,
featured.png (identical)."""
from PIL import Image, ImageFilter
import numpy as np, os
ROOT = os.path.join(os.path.dirname(__file__), "..")
SRC = os.path.join(ROOT, "docs", "formula-source.jpg")
def main():
    im = Image.open(SRC).convert("L")
    a = np.array(im)
    brow = np.where((a > 200).mean(axis=1) > 0.5)[0]
    bcol = np.where((a > 200).mean(axis=0) > 0.5)[0]
    top = brow.min()+1 if len(brow) else 0
    bot = brow.max() if len(brow) else a.shape[0]
    left = 0
    right = bcol.min() if len(bcol) else a.shape[1]
    im = im.crop((left, top, right, bot))
    arr = np.clip((np.array(im).astype(np.float32)-28)*(255.0/207), 0, 255)
    clean = Image.fromarray(arr.astype(np.uint8), "L")
    ys, xs = np.where(np.array(clean) > 40)
    clean = clean.crop((max(xs.min()-6,0), max(ys.min()-6,0),
                        min(xs.max()+7, clean.width), min(ys.max()+7, clean.height)))
    w = 1080; h = round(clean.height*w/clean.width)
    big = clean.resize((w,h), Image.LANCZOS).filter(
        ImageFilter.UnsharpMask(radius=2, percent=120, threshold=2))
    arr = np.array(big).astype(np.float32); arr = np.where(arr < 18, 0, arr)
    big = Image.fromarray(arr.astype(np.uint8), "L")
    canvas = Image.new("RGB", (1200,630), (0,0,0))
    canvas.paste(Image.merge("RGB",(big,big,big)), ((1200-w)//2,(630-h)//2))
    for rel in ("public/og.png","public/featured.png","featured.png"):
        canvas.save(os.path.join(ROOT,rel)); print("wrote",rel,canvas.size)
if __name__ == "__main__":
    main()
